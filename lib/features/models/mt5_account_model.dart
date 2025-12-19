import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class MT5AccountModel {
  // Identifiants
  final String id; // Document ID Firestore
  final String mt5ID; // Numéro de compte MT5
  
  // Informations de connexion (du bot)
  final String broker;
  final String server;
  final String investorPassword;
  
  // Informations du compte (gérées par l'app)
  final String alias; // Nom personnalisé par l'utilisateur
  final String type; // "Démo" ou "Réel"
  final bool isPrincipal; // Compte principal
  final String currency;

  // Données synchronisées par le bot MT5 (fusionnées)
  final double balance;
  final double equity;
  final double margin;
  final double marginFree;
  final double marginLevel;
  final double profit;
  final int leverage;
  
  // Métadonnées
  final int lastSync; // Timestamp Unix (secondes) du dernier sync
  final bool isOnline; // Statut de connexion
  
  MT5AccountModel({
    required this.id,
    required this.mt5ID,
    required this.broker,
    required this.server,
    required this.investorPassword,
    required this.alias,
    required this.type,
    required this.currency,
    this.isPrincipal = false,
    required this.balance,
    required this.equity,
    required this.margin,
    required this.marginFree,
    required this.marginLevel,
    required this.profit,
    required this.leverage,
    required this.lastSync,
    this.isOnline = false,
  });

  factory MT5AccountModel.fromMap(Map<String, dynamic> map, String id) {
    // Récupération de lastSync (soit dans heartbeat imbriqué, soit à la racine)
    dynamic lastSyncVal = map['heartbeat']?['lastHeartbeat']?['lastSync'] ?? 
                          map['lastSync'];

    return MT5AccountModel(
      id: id,
      mt5ID: map['mt5ID']?.toString() ?? id,
      broker: map['broker'] ?? '',
      server: map['server'] ?? '',
      investorPassword: map['investorPassword'] ?? '',
      alias: map['alias'] ?? '',
      type: map['type'] ?? 'Démo',
      isPrincipal: map['isPrincipal'] ?? false,
      currency: map['currency'] ?? 'USD',
      // Lecture directe à la racine
      balance: (map['balance'] ?? 0).toDouble(),
      equity: (map['equity'] ?? 0).toDouble(),
      margin: (map['margin'] ?? 0).toDouble(),
      marginFree: (map['marginFree'] ?? 0).toDouble(),
      marginLevel: (map['marginLevel'] ?? 0).toDouble(),
      profit: (map['profit'] ?? 0).toDouble(),
      leverage: (map['leverage'] ?? 1).toInt(),
      lastSync: (lastSyncVal ?? 0).toInt(),
      isOnline: map['isOnline'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'mt5ID': mt5ID,
      'broker': broker,
      'server': server,
      'investorPassword': investorPassword,
      'alias': alias,
      'type': type,
      'isPrincipal': isPrincipal,
      'currency': currency,
      // Champs aplatis
      'balance': balance,
      'equity': equity,
      'margin': margin,
      'marginFree': marginFree,
      'marginLevel': marginLevel,
      'profit': profit,
      'leverage': leverage,
      'isOnline': isOnline,
    };
  }

  // Méthode pour calculer le pourcentage d'exposition
  double get exposurePercent {
    if (balance == 0) return 0;
    return (margin / balance) * 100;
  }

  // Formatage pour l'affichage
  String get balanceFormatted => '${NumberFormat.currency(symbol: '\$').format(balance)}';
  String get equityFormatted => '${NumberFormat.currency(symbol: '\$').format(equity)}';
  String get profitFormatted => '${NumberFormat.currency(symbol: '\$').format(profit)}';
  String get exposurePercentFormatted => '${exposurePercent.toStringAsFixed(1)}%';
  String get exposureAmountFormatted => '${NumberFormat.currency(symbol: '\$').format(margin)}';
  
  bool get isProfitable => profit >= 0;

  String get lastUpdateFormatted {
    if (lastSync == 0) return 'Jamais';
    final date = DateTime.fromMillisecondsSinceEpoch(lastSync * 1000);
    return DateFormat('dd/MM/yyyy HH:mm').format(date);
  }

  MT5AccountModel copyWith({
    String? id,
    String? mt5ID,
    String? broker,
    String? server,
    String? investorPassword,
    String? alias,
    String? type,
    bool? isPrincipal,
    String? currency,
    double? balance,
    double? equity,
    double? margin,
    double? marginFree,
    double? marginLevel,
    double? profit,
    int? leverage,
    int? lastSync,
    bool? isOnline,
  }) {
    return MT5AccountModel(
      id: id ?? this.id,
      mt5ID: mt5ID ?? this.mt5ID,
      broker: broker ?? this.broker,
      server: server ?? this.server,
      investorPassword: investorPassword ?? this.investorPassword,
      alias: alias ?? this.alias,
      type: type ?? this.type,
      isPrincipal: isPrincipal ?? this.isPrincipal,
      currency: currency ?? this.currency,
      balance: balance ?? this.balance,
      equity: equity ?? this.equity,
      margin: margin ?? this.margin,
      marginFree: marginFree ?? this.marginFree,
      marginLevel: marginLevel ?? this.marginLevel,
      profit: profit ?? this.profit,
      leverage: leverage ?? this.leverage,
      lastSync: lastSync ?? this.lastSync,
      isOnline: isOnline ?? this.isOnline,
    );
  }
}