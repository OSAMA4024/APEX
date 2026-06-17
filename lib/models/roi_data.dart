class LockedCoinsEntry {
  final String id;
  final int amount;
  final DateTime lockStartDate;
  final DateTime lockEndDate;
  final String status; // active, unlock-pending, unlocked
  final double roiRate;
  final double roiRateAtLock;
  final double dailyProfit;
  final double monthlyProfit;
  final double totalEarned;
  final double claimableProfit;
  final double totalClaimedProfit;
  final int? daysSinceLastClaim;
  final DateTime? lastClaimDate;
  final int? daysElapsedFromApi;

  LockedCoinsEntry({
    required this.id,
    required this.amount,
    required this.lockStartDate,
    required this.lockEndDate,
    required this.status,
    required this.roiRate,
    this.roiRateAtLock = 0.0,
    required this.dailyProfit,
    required this.monthlyProfit,
    required this.totalEarned,
    this.claimableProfit = 0.0,
    this.totalClaimedProfit = 0.0,
    this.daysSinceLastClaim,
    this.lastClaimDate,
    required this.daysElapsedFromApi,
  });

  int get daysElapsed {
    if (daysElapsedFromApi != null) {
      return daysElapsedFromApi!;
    }
    return DateTime.now().difference(lockStartDate).inDays;
  }

  int get remainingDays {
    return lockEndDate.difference(DateTime.now()).inDays;
  }

  bool get isUnstakeAllowed => daysElapsed >= 60;

  double getUnstakePenalty() {
    if (!isUnstakeAllowed) return 0.0;
    if (daysElapsed < 60) return 0.25; // 25% penalty
    if (daysElapsed < 90) return 0.25; // 25% penalty
    if (daysElapsed < 420) return 0.20; // 20% penalty
    return 0.10; // 10% penalty after 420 days (14 months)
  }

  int getAmountAfterPenalty() {
    final penalty = getUnstakePenalty();
    return (amount * (1 - penalty)).toInt();
  }

  factory LockedCoinsEntry.fromJson(
    Map<String, dynamic> json, {
    double? parentRoiRate,
  }) {
    // Generate unique ID from lock start date if not provided
    final id =
        json['_id']?.toString() ??
        json['id']?.toString() ??
        json['entryId']?.toString() ??
        (json['lockStartDate']?.toString() ??
            'entry-${DateTime.now().millisecondsSinceEpoch}');

    return LockedCoinsEntry(
      id: id,
      amount: RoiData.parseInt(json['amount']),
      lockStartDate: parseDate(json['lockStartDate']),
      lockEndDate: parseDate(json['lockEndDate']),
      status: json['status']?.toString() ?? 'active',
      // Prefer entry-level currentRoiRate when provided, else use parent rate.
      roiRate: RoiData.parseDouble(json['currentRoiRate']) > 0
          ? RoiData.parseDouble(json['currentRoiRate'])
          : (parentRoiRate ??
                RoiData.parseDouble(json['roiRate'] ?? json['roiPercent'])),
      dailyProfit: RoiData.parseDouble(json['dailyProfit']),
      monthlyProfit: RoiData.parseDouble(json['monthlyProfit']),
      // Only entry-level totalProfit is used.
      totalEarned: RoiData.parseDouble(json['totalProfit']),
      roiRateAtLock: RoiData.parseDouble(json['roiRateAtLock']),
      claimableProfit: RoiData.parseDouble(json['claimableProfit']),
      totalClaimedProfit: RoiData.parseDouble(json['totalClaimedProfit']),
      daysSinceLastClaim: json['daysSinceLastClaim'] != null
          ? RoiData.parseInt(json['daysSinceLastClaim'])
          : null,
      lastClaimDate: json['lastClaimDate'] != null
          ? parseDate(json['lastClaimDate'])
          : null,
      daysElapsedFromApi: RoiData.parseInt(json['daysElapsed']),
    );
  }

  static DateTime parseDate(dynamic date) {
    if (date is DateTime) return date;
    if (date is String) {
      try {
        return DateTime.parse(date);
      } catch (e) {
        return DateTime.now();
      }
    }
    return DateTime.now();
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'amount': amount,
      'lockStartDate': lockStartDate.toIso8601String(),
      'lockEndDate': lockEndDate.toIso8601String(),
      'status': status,
      'roiRate': roiRate,
      'roiRateAtLock': roiRateAtLock,
      'dailyProfit': dailyProfit,
      'monthlyProfit': monthlyProfit,
      'totalEarned': totalEarned,
      'claimableProfit': claimableProfit,
      'totalClaimedProfit': totalClaimedProfit,
      'daysSinceLastClaim': daysSinceLastClaim,
      'lastClaimDate': lastClaimDate?.toIso8601String(),
    };
  }
}

class DailyRoiRecord {
  final String txNo;
  final int stakedTokens;
  final double earnedTokens;
  final double roiPercent;
  final DateTime date;

  DailyRoiRecord({
    required this.txNo,
    required this.stakedTokens,
    required this.earnedTokens,
    required this.roiPercent,
    required this.date,
  });

  factory DailyRoiRecord.fromJson(Map<String, dynamic> json) {
    return DailyRoiRecord(
      txNo:
          json['txNo']?.toString() ??
          json['transactionNo']?.toString() ??
          json['id']?.toString() ??
          '',
      stakedTokens: RoiData.parseInt(
        json['stakedTokens'] ?? json['amount'] ?? json['lockedAmount'],
      ),
      earnedTokens: RoiData.parseDouble(
        json['earnedTokens'] ?? json['profit'] ?? json['earned'],
      ),
      roiPercent: RoiData.parseDouble(
        json['roiPercent'] ?? json['roiRate'] ?? json['currentRoiRate'],
      ),
      date: LockedCoinsEntry.parseDate(json['date'] ?? json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'txNo': txNo,
      'stakedTokens': stakedTokens,
      'earnedTokens': earnedTokens,
      'roiPercent': roiPercent,
      'date': date.toIso8601String(),
    };
  }
}

class RoiData {
  final List<LockedCoinsEntry> lockedEntries;
  final List<DailyRoiRecord> dailyRecords;
  final int totalLockedAmount;
  final double totalClaimableAmount;
  final double currentRoiRate;
  final double apexCoinToDollarRate;

  RoiData({
    required this.lockedEntries,
    required this.dailyRecords,
    required this.totalLockedAmount,
    required this.totalClaimableAmount,
    required this.currentRoiRate,
    required this.apexCoinToDollarRate,
  });

  double get totalEarned =>
      lockedEntries.fold(0.0, (sum, entry) => sum + entry.totalEarned);

  double get totalClaimedProfit =>
      lockedEntries.fold(0.0, (sum, entry) => sum + entry.totalClaimedProfit);

  double get averageRoiRate {
    if (lockedEntries.isEmpty) return 0.0;
    final totalRate = lockedEntries.fold(
      0.0,
      (sum, entry) => sum + entry.roiRate,
    );
    return totalRate / lockedEntries.length;
  }

  double get totalDailyProfit =>
      lockedEntries.fold(0.0, (sum, entry) => sum + entry.dailyProfit);

  double get totalMonthlyProfit =>
      lockedEntries.fold(0.0, (sum, entry) => sum + entry.monthlyProfit);

  List<LockedCoinsEntry> get activeEntries =>
      lockedEntries.where((e) => e.status == 'active').toList();

  factory RoiData.fromJson(Map<String, dynamic> json) {
    // ✅ Get currentRoiRate first so we can pass it to entries
    final roiRate = parseDouble(json['currentRoiRate']);

    final entriesList = (json['lockedEntries'] as List?)?.isNotEmpty ?? false
        ? (json['lockedEntries'] as List)
              .map(
                (e) => LockedCoinsEntry.fromJson(
                  e as Map<String, dynamic>,
                  parentRoiRate: roiRate,
                ),
              )
              .toList()
              .cast<LockedCoinsEntry>()
        : <LockedCoinsEntry>[];

    final recordsSource = (json['dailyRecords'] as List?)?.isNotEmpty ?? false
        ? json['dailyRecords']
        : json['dailyRoiRecords'];

    final recordsList = (recordsSource as List?)?.isNotEmpty ?? false
        ? (recordsSource as List)
              .map((e) => DailyRoiRecord.fromJson(e as Map<String, dynamic>))
              .toList()
              .cast<DailyRoiRecord>()
        : <DailyRoiRecord>[];

    return RoiData(
      lockedEntries: entriesList,
      dailyRecords: recordsList,
      totalLockedAmount: parseInt(json['totalLockedAmount']),
      totalClaimableAmount: parseDouble(json['totalClaimableAmount']),
      currentRoiRate: parseDouble(json['currentRoiRate']),
      apexCoinToDollarRate: parseDouble(json['apexCoinToDollarRate']),
    );
  }

  static int parseInt(dynamic value) {
    if (value is int) return value;
    if (value is double) return value.round();
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  static double parseDouble(dynamic value) {
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '') ?? 0.0;
  }

  Map<String, dynamic> toJson() {
    return {
      'lockedEntries': lockedEntries.map((e) => e.toJson()).toList(),
      'dailyRecords': dailyRecords.map((r) => r.toJson()).toList(),
      'totalLockedAmount': totalLockedAmount,
      'totalClaimableAmount': totalClaimableAmount,
      'currentRoiRate': currentRoiRate,
      'apexCoinToDollarRate': apexCoinToDollarRate,
    };
  }
}
