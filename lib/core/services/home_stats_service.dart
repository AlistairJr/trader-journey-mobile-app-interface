import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:async';
import 'package:intl/intl.dart';

class HomeStatsService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Récupère l'ID du compte principal
  Future<String?> _getPrincipalAccountId() async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return null;

    final snapshot = await _firestore
        .collection('users')
        .doc(userId)
        .collection('mt5Accounts')
        .where('isPrincipal', isEqualTo: true)
        .limit(1)
        .get();

    if (snapshot.docs.isEmpty) {
      // Si pas de compte principal, prendre le premier
      final allAccounts = await _firestore
          .collection('users')
          .doc(userId)
          .collection('mt5Accounts')
          .limit(1)
          .get();
      
      return allAccounts.docs.isEmpty ? null : allAccounts.docs.first.id;
    }

    return snapshot.docs.first.id;
  }

  // Helper pour vérifier si une transaction est dans la période
  bool _isWithinPeriod(Map<String, dynamic> data, DateTime start, DateTime end) {
    final timestamp = (data['time'] ?? data['closeTime'] ?? 0).toInt();
    if (timestamp == 0) return false;

    final date = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
    final startOfDay = DateTime(start.year, start.month, start.day);
    final endOfDay = DateTime(end.year, end.month, end.day, 23, 59, 59);

    return date.isAfter(startOfDay.subtract(const Duration(seconds: 1))) && 
           date.isBefore(endOfDay.add(const Duration(seconds: 1)));
  }

  // Stream pour les données du compte
  Stream<Map<String, dynamic>> getAccountStats() async* {
    final accountId = await _getPrincipalAccountId();
    if (accountId == null) {
      yield {};
      return;
    }

    final userId = _auth.currentUser!.uid;

    yield* _firestore
        .collection('users')
        .doc(userId)
        .collection('mt5Accounts')
        .doc(accountId)
        .snapshots()
        .asyncMap((accountDoc) async {
      if (!accountDoc.exists) return {};

      final data = accountDoc.data()!;
      final balance = (data['balance'] ?? 0).toDouble();
      final margin = (data['margin'] ?? 0).toDouble();
      
      // Récupérer les positions en cours pour calculer le profit flottant
      final runningSnapshot = await _firestore
          .collection('users')
          .doc(userId)
          .collection('mt5Accounts')
          .doc(accountId)
          .collection('running')
          .get();

      double floatingProfit = 0;
      for (var doc in runningSnapshot.docs) {
        floatingProfit += (doc.data()['profit'] ?? 0).toDouble();
      }

      final exposurePercent = balance > 0 ? (margin / balance) * 100 : 0;
      final lastSync = (data['heartbeat']?['lastHeartbeat']?['lastSync'] ?? data['lastSync'] ?? 0).toInt();

      return {
        'balance': NumberFormat.currency(symbol: '\$').format(balance),
        'exposurePercent': '${exposurePercent.toStringAsFixed(1)}%',
        'exposureAmount': NumberFormat.currency(symbol: '\$').format(margin),
        'exposureIsPositive': exposurePercent <= 50, // < 50% = bon
        'floatingProfit': floatingProfit,
        'floatingProfitFormatted': NumberFormat.currency(symbol: '\$').format(floatingProfit),
        'floatingProfitIsPositive': floatingProfit >= 0,
        'lastSync': lastSync,
      };
    });
  }

  // Stream pour les statistiques des symboles
  Stream<Map<String, dynamic>> getSymbolStats(DateTime startDate, DateTime endDate) async* {
    final accountId = await _getPrincipalAccountId();
    if (accountId == null) {
      yield {
        'mostTradedSymbol': 'N/A',
        'mostTradedCount': '0',
        'mostGainSymbol': 'N/A',
        'mostGainAmount': NumberFormat.currency(symbol: '\$').format(0),
        'mostLossSymbol': 'N/A',
        'mostLossAmount': NumberFormat.currency(symbol: '\$').format(0),
      };
      return;
    }

    final userId = _auth.currentUser!.uid;

    yield* _firestore
        .collection('users')
        .doc(userId)
        .collection('mt5Accounts')
        .doc(accountId)
        .collection('history')
        .snapshots()
        .map((snapshot) {
      if (snapshot.docs.isEmpty) {
        return {
          'mostTradedSymbol': 'N/A',
          'mostTradedCount': '0',
          'mostGainSymbol': 'N/A',
          'mostGainAmount': NumberFormat.currency(symbol: '\$').format(0),
          'mostLossSymbol': 'N/A',
          'mostLossAmount': NumberFormat.currency(symbol: '\$').format(0),
        };
      }

      // Comptage des occurrences par symbole
      Map<String, int> symbolCounts = {};
      // Somme des profits par symbole
      Map<String, double> symbolProfits = {};

      for (var doc in snapshot.docs) {
        final data = doc.data();
        if (!_isWithinPeriod(data, startDate, endDate)) continue;

        final symbol = data['symbol'] ?? 'N/A';

        // Compter les occurrences
        symbolCounts[symbol] = (symbolCounts[symbol] ?? 0) + 1;
        final profitNet = (data['profit'] ?? 0).toDouble();
        // Sommer les profits nets
        symbolProfits[symbol] = (symbolProfits[symbol] ?? 0) + profitNet;
      }

      // Le plus tradé
      String mostTradedSymbol = 'N/A';
      int mostTradedCount = 0;
      symbolCounts.forEach((symbol, count) {
        if (count > mostTradedCount) {
          mostTradedCount = count;
          mostTradedSymbol = symbol;
        }
      });

      // Le plus de gain
      String mostGainSymbol = 'N/A';
      double mostGainAmount = 0;
      symbolProfits.forEach((symbol, profit) {
        if (profit > mostGainAmount) {
          mostGainAmount = profit;
          mostGainSymbol = symbol;
        }
      });

      // Le plus de perte
      String mostLossSymbol = 'N/A';
      double mostLossAmount = 0;
      symbolProfits.forEach((symbol, profit) {
        if (profit < mostLossAmount) {
          mostLossAmount = profit;
          mostLossSymbol = symbol;
        }
      });

      return {
        'mostTradedSymbol': mostTradedSymbol,
        'mostTradedCount': mostTradedCount.toString(),
        'mostGainSymbol': mostGainSymbol,
        'mostGainAmount': NumberFormat.currency(symbol: '\$').format(mostGainAmount),
        'mostLossSymbol': mostLossSymbol,
        'mostLossAmount': NumberFormat.currency(symbol: '\$').format(mostLossAmount),
      };
    });
  }

  // Stream pour les statistiques des positions
  Stream<Map<String, dynamic>> getPositionsStats(DateTime startDate, DateTime endDate) async* {
    final accountId = await _getPrincipalAccountId();
    if (accountId == null) {
      yield {
        'totalPositions': '0',
        'successRate': '0.0% de réussite',
        'buyPositions': '0',
        'buyPercentage': '0%',
        'buyIsPositive': false,
        'sellPositions': '0',
        'sellPercentage': '0%',
        'sellIsPositive': false,
      };
      return;
    }

    final userId = _auth.currentUser!.uid;

    yield* _firestore
        .collection('users')
        .doc(userId)
        .collection('mt5Accounts')
        .doc(accountId)
        .collection('history')
        .snapshots()
        .map((snapshot) {
      if (snapshot.docs.isEmpty) {
        return {
          'totalPositions': '0',
          'successRate': '0.0% de réussite',
          'buyPositions': '0',
          'buyPercentage': '0%',
          'buyIsPositive': false,
          'sellPositions': '0',
          'sellPercentage': '0%',
          'sellIsPositive': false,
        };
      }

      int totalPositions = snapshot.docs.length;
      int winningTrades = 0;
      int buyPositions = 0;
      int sellPositions = 0;

      for (var doc in snapshot.docs) {
        final data = doc.data();
        if (!_isWithinPeriod(data, startDate, endDate)) continue;

        final profitNet = (data['profit'] ?? 0).toDouble();
        final type = (data['type'] ?? 0).toInt();

        if (profitNet > 0) winningTrades++;
        
        if (type == 0) {
          buyPositions++;
        } else if (type == 1) {
          sellPositions++;
        }
      }

      final successRate = totalPositions > 0 
          ? (winningTrades / totalPositions * 100)
          : 0.0;
      
      final buyPercentage = totalPositions > 0
          ? (buyPositions / totalPositions * 100)
          : 0.0;
      
      final sellPercentage = totalPositions > 0
          ? (sellPositions / totalPositions * 100)
          : 0.0;

      final percentFormatter = NumberFormat("0.###");

      return {
        'totalPositions': totalPositions.toString(),
        'successRate': '${percentFormatter.format(successRate)}% de réussite',
        'buyPositions': buyPositions.toString(),
        'buyPercentage': '${percentFormatter.format(buyPercentage)}%',
        'buyIsPositive': buyPositions > sellPositions,
        'sellPositions': sellPositions.toString(),
        'sellPercentage': '${percentFormatter.format(sellPercentage)}%',
        'sellIsPositive': sellPositions > buyPositions,
      };
    });
  }

  // Stream pour les gains/pertes moyens
  Stream<Map<String, dynamic>> getGainLossStats(DateTime startDate, DateTime endDate) async* {
    final accountId = await _getPrincipalAccountId();
    if (accountId == null) {
      yield {
        'averageGain': NumberFormat.currency(symbol: '\$').format(0),
        'biggestGain': NumberFormat.currency(symbol: '\$').format(0),
        'averageLoss': NumberFormat.currency(symbol: '\$').format(0),
        'biggestLoss': NumberFormat.currency(symbol: '\$').format(0),
      };
      return;
    }

    final userId = _auth.currentUser!.uid;

    yield* _firestore
        .collection('users')
        .doc(userId)
        .collection('mt5Accounts')
        .doc(accountId)
        .collection('history')
        .snapshots()
        .map((snapshot) {
      if (snapshot.docs.isEmpty) {
        return {
          'averageGain': NumberFormat.currency(symbol: '\$').format(0),
          'biggestGain': NumberFormat.currency(symbol: '\$').format(0),
          'averageLoss': NumberFormat.currency(symbol: '\$').format(0),
          'biggestLoss': NumberFormat.currency(symbol: '\$').format(0),
        };
      }

      double totalGains = 0;
      int gainCount = 0;
      double biggestGain = 0;

      double totalLosses = 0;
      int lossCount = 0;
      double biggestLoss = 0;

      for (var doc in snapshot.docs) {
        final data = doc.data();
        if (!_isWithinPeriod(data, startDate, endDate)) continue;

        final profitNet = (data['profit'] ?? 0).toDouble();

        if (profitNet >= 0) {
          totalGains += profitNet;
          gainCount++;
          if (profitNet > biggestGain) {
            biggestGain = profitNet;
          }
        } else {
          totalLosses += profitNet;
          lossCount++;
          if (profitNet < biggestLoss) {
            biggestLoss = profitNet;
          }
        }
      }

      final averageGain = gainCount > 0 ? totalGains / gainCount : 0;
      final averageLoss = lossCount > 0 ? totalLosses / lossCount : 0;

      return {
        'averageGain': NumberFormat.currency(symbol: '\$').format(averageGain),
        'biggestGain': NumberFormat.currency(symbol: '\$').format(biggestGain),
        'averageLoss': NumberFormat.currency(symbol: '\$').format(averageLoss),
        'biggestLoss': NumberFormat.currency(symbol: '\$').format(biggestLoss),
      };
    });
  }

  // Stream pour les statistiques générales (dépôts, retraits, etc.)
  Stream<Map<String, dynamic>> getGeneralStats(DateTime startDate, DateTime endDate) async* {
    final accountId = await _getPrincipalAccountId();
    if (accountId == null) {
      yield {
        'totalDeposit': NumberFormat.currency(symbol: '\$').format(0),
        'totalWithdrawal': NumberFormat.currency(symbol: '\$').format(0),
        'totalProfit': NumberFormat.currency(symbol: '\$').format(0),
      };
      return;
    }

    final userId = _auth.currentUser!.uid;

    yield* _firestore
        .collection('users')
        .doc(userId)
        .collection('mt5Accounts')
        .doc(accountId)
        .collection('history')
        .snapshots()
        .map((snapshot) {
      if (snapshot.docs.isEmpty) {
        return {
          'totalDeposit': NumberFormat.currency(symbol: '\$').format(0),
          'totalWithdrawal': NumberFormat.currency(symbol: '\$').format(0),
          'totalProfit': NumberFormat.currency(symbol: '\$').format(0),
        };
      }

      double totalProfit = 0;

      for (var doc in snapshot.docs) {
        final data = doc.data();
        if (!_isWithinPeriod(data, startDate, endDate)) continue;

        final profitNet = (data['profit'] ?? 0).toDouble();
        totalProfit += profitNet;
      }

      // TODO: Implémenter la logique pour les dépôts et retraits avec les deals
      return {
        'totalDeposit': NumberFormat.currency(symbol: '\$').format(0),
        'totalWithdrawal': NumberFormat.currency(symbol: '\$').format(0),
        'totalProfit': NumberFormat.currency(symbol: '\$').format(totalProfit),
        'totalProfitIsPositive': totalProfit >= 0,
      };
    });
  }
}