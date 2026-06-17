import 'package:apex_investment_project/models/roi_data.dart';

class UserModel {
  final String id;
  final String? profilePictureUrl;
  final int apexCoins;
  final int lockedApexCoins;
  final double totalRoiEarned;
  final double currentRoiRate;
  final List<LockedCoinsEntry> lockedCoinsEntries;
  final RoiData? roiData;
  final List<DailyRoiRecord> dailyRoiRecords;

  UserModel({
    required this.id,
    required this.profilePictureUrl,
    required this.apexCoins,
    required this.lockedApexCoins,
    required this.totalRoiEarned,
    required this.currentRoiRate,
    required this.lockedCoinsEntries,
    required this.roiData,
    required this.dailyRoiRecords,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final lockedEntries =
        (json['lockedCoinsEntries'] as List?)
            ?.map(
              (entry) =>
                  LockedCoinsEntry.fromJson(entry as Map<String, dynamic>),
            )
            .toList()
            .cast<LockedCoinsEntry>() ??
        <LockedCoinsEntry>[];

    final roiDataMap = json['roiData'] is Map<String, dynamic>
        ? json['roiData'] as Map<String, dynamic>
        : null;

    final dailyRecords =
        (json['dailyRoiRecords'] as List?)
            ?.map(
              (record) =>
                  DailyRoiRecord.fromJson(record as Map<String, dynamic>),
            )
            .toList()
            .cast<DailyRoiRecord>() ??
        <DailyRoiRecord>[];

    // Helper function to parse int from multiple field names
    int parseIntField(Map<String, dynamic> map, List<String> fieldNames) {
      for (final field in fieldNames) {
        if (map[field] != null && map[field] != '') {
          return RoiData.parseInt(map[field]);
        }
      }
      return 0;
    }

    // Helper function to parse double from multiple field names
    double parseDoubleField(Map<String, dynamic> map, List<String> fieldNames) {
      for (final field in fieldNames) {
        if (map[field] != null && map[field] != '') {
          return RoiData.parseDouble(map[field]);
        }
      }
      return 0.0;
    }

    return UserModel(
      id: json['_id']?.toString() ?? json['id']?.toString() ?? '',
      profilePictureUrl: json['profilePictureUrl']?.toString(),
      apexCoins: parseIntField(json, [
        'apexCoins',
        'accountBalance',
        'balance',
        'availableBalance',
        'availableApexCoins',
        'freeBalance',
        'unlockedCoins',
      ]),
      lockedApexCoins: parseIntField(json, [
        'lockedApexCoins',
        'stakedCoins',
        'lockedCoins',
      ]),
      totalRoiEarned: parseDoubleField(json, ['totalRoiEarned']),
      currentRoiRate: parseDoubleField(json, ['currentRoiRate', 'roiRate']),
      lockedCoinsEntries: lockedEntries,
      roiData: roiDataMap != null ? RoiData.fromJson(roiDataMap) : null,
      dailyRoiRecords: dailyRecords,
    );
  }
}
