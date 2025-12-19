// Position en cours (running)
class RunningPositionModel {
  final String ticket;
  final int identifier;
  final String symbol;
  final int type; // 0: BUY, 1: SELL
  final double priceOpen;
  final double priceCurrent;
  final double volume;
  final double sl; // Stop Loss
  final double tp; // Take Profit
  final double profit;
  final double swap;
  final int time; // Timestamp Unix
  final int timeMsc; // Timestamp Unix en millisecondes
  final int timeUpdate;
  final int timeUpdateMsc;
  final String comment;
  final int magic;
  final int reason;
  final String externalId;

  RunningPositionModel({
    required this.ticket,
    required this.identifier,
    required this.symbol,
    required this.type,
    required this.priceOpen,
    required this.priceCurrent,
    required this.volume,
    required this.sl,
    required this.tp,
    required this.profit,
    required this.swap,
    required this.time,
    required this.timeMsc,
    required this.timeUpdate,
    required this.timeUpdateMsc,
    required this.comment,
    required this.magic,
    required this.reason,
    required this.externalId,
  });

  factory RunningPositionModel.fromMap(Map<String, dynamic> map) {
    return RunningPositionModel(
      ticket: map['ticket']?.toString() ?? '',
      identifier: (map['identifier'] ?? 0).toInt(),
      symbol: map['symbol'] ?? '',
      type: (map['type'] ?? 0).toInt(), // type
      priceOpen: (map['priceOpen'] ?? 0).toDouble(), // priceOpen
      priceCurrent: (map['priceCurrent'] ?? 0).toDouble(), // priceCurrent
      volume: (map['volume'] ?? 0).toDouble(),
      sl: (map['sl'] ?? 0).toDouble(),
      tp: (map['tp'] ?? 0).toDouble(),
      profit: (map['profit'] ?? 0).toDouble(),
      swap: (map['swap'] ?? 0).toDouble(),
      time: (map['time'] ?? 0).toInt(), // time
      timeMsc: (map['timeMsc'] ?? 0).toInt(), // timeMsc
      timeUpdate: (map['time_update'] ?? 0).toInt(),
      timeUpdateMsc: (map['time_update_msc'] ?? 0).toInt(),
      comment: map['comment'] ?? '',
      magic: (map['magic'] ?? 0).toInt(),
      reason: (map['reason'] ?? 0).toInt(),
      externalId: map['external_id'] ?? '',
    );
  }

  String get typeLabel => type == 0 ? 'BUY' : 'SELL';
  bool get isBuy => type == 0;
  bool get isSell => type == 1;
  bool get isProfitable => profit >= 0;
  
  String get profitFormatted => '\$${profit.toStringAsFixed(2)}';
}

// Position historique (history)
class HistoryPositionModel {
  final String ticket;
  final int positionId;
  final int order;
  final String symbol;
  final int type; // 0: BUY, 1: SELL
  final int entry; // 0: Entry In, 1: Entry Out, etc.
  final double price; // Prix de clôture
  final double volume;
  final double profit;
  final double commission;
  final double swap;
  final double fee;
  final int time; // Timestamp de clôture
  final int timeMsc;
  final String comment;
  final int magic;
  final int reason; // 0: Client, 3: Expert, 4: SL, 5: TP, 6: Stop Out
  final String externalId;

  HistoryPositionModel({
    required this.ticket,
    required this.positionId,
    required this.order,
    required this.symbol,
    required this.type,
    required this.entry,
    required this.price,
    required this.volume,
    required this.profit,
    required this.commission,
    required this.swap,
    required this.fee,
    required this.time,
    required this.timeMsc,
    required this.comment,
    required this.magic,
    required this.reason,
    required this.externalId,
  });

  factory HistoryPositionModel.fromMap(Map<String, dynamic> map) {
    return HistoryPositionModel(
      ticket: map['ticket']?.toString() ?? '', // ticket
      positionId: (map['positionId'] ?? 0).toInt(), // positionId
      order: (map['order'] ?? 0).toInt(),
      symbol: map['symbol'] ?? '',
      type: (map['type'] ?? 0).toInt(), // type
      entry: (map['entry'] ?? 0).toInt(), // entry
      price: (map['price'] ?? 0).toDouble(),
      volume: (map['volume'] ?? 0).toDouble(),
      profit: (map['profit'] ?? 0).toDouble(),
      commission: (map['commission'] ?? 0).toDouble(),
      swap: (map['swap'] ?? 0).toDouble(),
      fee: (map['fee'] ?? 0).toDouble(),
      time: (map['time'] ?? 0).toInt(), // time
      timeMsc: (map['time_msc'] ?? 0).toInt(),
      comment: map['comment'] ?? '',
      magic: (map['magic'] ?? 0).toInt(),
      reason: (map['reason'] ?? 0).toInt(),
      externalId: map['external_id'] ?? '',
    );
  }

  // Calcul du profit net selon la formule du guide
  double get profitNet => profit - commission - swap - fee;
  
  String get typeLabel => type == 0 ? 'BUY' : 'SELL';
  bool get isBuy => type == 0;
  bool get isSell => type == 1;
  bool get isWinningTrade => profitNet > 0;
  bool get isLosingTrade => profitNet < 0;
  
  String get profitNetFormatted => '\$${profitNet.toStringAsFixed(2)}';
  
  String get reasonLabel {
    switch (reason) {
      case 0: return 'Manuel';
      case 1: return 'Mobile';
      case 2: return 'Web';
      case 3: return 'Expert';
      case 4: return 'Stop Loss';
      case 5: return 'Take Profit';
      case 6: return 'Stop Out';
      default: return 'Autre';
    }
  }
}