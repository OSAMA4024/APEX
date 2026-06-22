import 'package:apex_investment_project/services/api_client.dart';
import 'package:apex_investment_project/services/rank_service.dart';
import 'package:flutter/material.dart';

class RankViewModel extends ChangeNotifier {
  bool _isLoading = false;
  bool _isClaimingReward = false;
  bool _isRecalculating = false;
  String? _errorMessage;
  String? _recalculateMessage;
  Map<String, dynamic>? _payload;
  Map<String, dynamic>? _legsPayload;
  Map<String, dynamic>? _allRanksPayload;
  Map<String, dynamic>? _rewardsPayload;

  void _log(String message) {
    debugPrint('[RankViewModel] $message');
  }

  bool get isLoading => _isLoading;
  bool get isClaimingReward => _isClaimingReward;
  bool get isRecalculating => _isRecalculating;
  String? get errorMessage => _errorMessage;
  String? get recalculateMessage => _recalculateMessage;
  Map<String, dynamic>? get payload => _payload;
  Map<String, dynamic>? get legsPayload => _legsPayload;
  Map<String, dynamic>? get allRanksPayload => _allRanksPayload;
  Map<String, dynamic>? get rewardsPayload => _rewardsPayload;

  bool get hasData => _payload != null || _legsPayload != null;

  Map<String, dynamic> get user {
    final data = _payload?['user'];
    return data is Map<String, dynamic> ? data : <String, dynamic>{};
  }

  Map<String, dynamic> get minimumDirectRequirement {
    final data = _payload?['minimumDirectRequirement'];
    return data is Map<String, dynamic> ? data : <String, dynamic>{};
  }

  Map<String, dynamic> get rankDetails {
    final data = _payload?['rankDetails'];
    return data is Map<String, dynamic> ? data : <String, dynamic>{};
  }

  Map<String, dynamic> get progressBar {
    final data = _payload?['progressBar'];
    return data is Map<String, dynamic> ? data : <String, dynamic>{};
  }

  Map<String, dynamic> get legsData {
    final data = _legsPayload?['legs'];
    return data is Map<String, dynamic> ? data : <String, dynamic>{};
  }

  String get userName => (user['name'] ?? 'Apex User').toString();

  String? get profilePictureUrl {
    final raw =
        user['profilePictureUrl'] ?? user['profilePicture'] ?? user['avatar'];
    final url = raw?.toString().trim() ?? '';
    return url.isEmpty ? null : url;
  }

  int get rankLevel => _parseInt(user['rankLevel']);

  String get currentRankDisplay {
    final rank = (user['currentRank'] ?? rankDetails['name'] ?? '')
        .toString()
        .trim();
    if (rank.isEmpty) return 'Unknown Rank';
    return _formatRank(rank);
  }

  String get nextRankDisplay {
    final next = (progressBar['name'] ?? '').toString().trim();
    if (next.isEmpty) return 'Next Rank';
    return _formatRank(next);
  }

  double get progressPercentage {
    final raw = progressBar['progressPercentage'];
    if (raw is num) {
      return raw.toDouble().clamp(0, 100);
    }
    final parsed = double.tryParse(raw?.toString() ?? '0') ?? 0;
    return parsed.clamp(0, 100);
  }

  double get progressValue => (progressPercentage / 100).clamp(0, 1);

  String get progressLabel {
    final label = (progressBar['progressLabel'] ?? '').toString().trim();
    if (label.isNotEmpty) return label;

    final remaining = _parseNum(progressBar['remainingNeeded']);
    if (remaining > 0) {
      return '\$${remaining.toStringAsFixed(2)} more Team Volume needed';
    }

    return 'Rank requirement completed';
  }

  int get totalSales => _parseInt(user['totalSales']);

  int get requiredSales => _parseInt(rankDetails['requiredSales']);

  int get requiredDirects =>
      _parseInt(minimumDirectRequirement['requiredDirects']);

  int get qualifyingDirects =>
      _parseInt(minimumDirectRequirement['qualifyingDirects']);

  bool get meetsDirectRequirement =>
      (minimumDirectRequirement['meetsRequirement'] ?? false) == true;

  List<Map<String, dynamic>> get qualifyingDirectUsers {
    final users = minimumDirectRequirement['qualifyingDirectUsers'];
    if (users is List) {
      return users.whereType<Map<String, dynamic>>().toList();
    }
    return [];
  }

  List<Map<String, dynamic>> get nonQualifyingDirectUsers {
    final users = minimumDirectRequirement['nonQualifyingDirectUsers'];
    if (users is List) {
      return users.whereType<Map<String, dynamic>>().toList();
    }
    return [];
  }

  int get totalLegMembers => _parseInt(legsData['totalMembers']);

  int get totalLegStake => _parseInt(legsData['totalStakesAllLegs']);

  List<Map<String, dynamic>> get legs {
    final value = legsData['legs'];
    if (value is List) {
      return value.whereType<Map<String, dynamic>>().toList();
    }
    return [];
  }

  List<Map<String, dynamic>> get allRanks {
    final value = _allRanksPayload?['ranks'];
    if (value is List) {
      return value.whereType<Map<String, dynamic>>().toList();
    }
    return [];
  }

  List<Map<String, dynamic>> get rewards {
    final value = _rewardsPayload?['rewards'];
    if (value is List) {
      return value.whereType<Map<String, dynamic>>().toList();
    }
    return [];
  }

  bool get hasRewardAt100 => progressPercentage >= 99.9 || rewards.isNotEmpty;

  Map<String, dynamic>? get firstPendingReward {
    for (final reward in rewards) {
      final status = (reward['status'] ?? '').toString().toLowerCase();
      if (status == 'pending') {
        return reward;
      }
    }
    return rewards.isNotEmpty ? rewards.first : null;
  }

  Future<void> fetchUserRank() async {
    _log('fetchUserRank started');
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final token = await ApiClient.getToken();
      final userId = await ApiClient.getUserId();

      _log(
        'Auth check => hasToken=${token != null && token.isNotEmpty}, hasUserId=${userId != null && userId.isNotEmpty}',
      );

      if (token == null || token.isEmpty || userId == null || userId.isEmpty) {
        _errorMessage = 'Authentication required';
        _log('Authentication missing, stopping fetchUserRank');
        _isLoading = false;
        notifyListeners();
        return;
      }

      final result = await RankService.fetchUserRank(
        userId: userId,
        token: token,
      );
      final legsResult = await RankService.fetchUserRankLegs(
        userId: userId,
        token: token,
      );
      final allRanksResult = await RankService.fetchAllRanks(token: token);

      if (result['success'] == true) {
        final data = result['data'];
        _payload = data is Map<String, dynamic> ? data : null;
        _log('Rank payload loaded successfully');
      } else {
        _errorMessage = (result['message'] ?? 'Failed to load rank details')
            .toString();
        _log('Rank payload failed: $_errorMessage');
      }

      if (legsResult['success'] == true) {
        final data = legsResult['data'];
        _legsPayload = data is Map<String, dynamic> ? data : null;
        _log('Legs payload loaded successfully');
      } else if (_errorMessage == null) {
        _errorMessage = (legsResult['message'] ?? 'Failed to load legs details')
            .toString();
        _log('Legs payload failed: $_errorMessage');
      }

      if (allRanksResult['success'] == true) {
        final data = allRanksResult['data'];
        _allRanksPayload = data is Map<String, dynamic> ? data : null;
        _log('All ranks payload loaded successfully');
      }

      _log(
        'Rewards check => progressPercentage=${progressPercentage.toStringAsFixed(2)}, hasRewardAt100=$hasRewardAt100',
      );

      _log('Calling rewards API...');
      final rewardsResult = await RankService.fetchRewards(
        userId: userId,
        token: token,
      );

      _log(
        'Rewards API response => success=${rewardsResult['success']}, statusCode=${rewardsResult['statusCode']}',
      );

      if (rewardsResult['success'] == true) {
        final data = rewardsResult['data'];
        if (data is Map<String, dynamic>) {
          // Extract rewards array directly from response
          List rewardsList = data['rewards'] as List? ?? [];
          _rewardsPayload = {'rewards': rewardsList};
          _log('Rewards extracted => count=${rewardsList.length}');
        } else {
          _rewardsPayload = {'rewards': []};
          _log('Rewards data was not a map, set empty rewards');
        }
      } else {
        _rewardsPayload = {'rewards': []};
        _log('Rewards API failed, set empty rewards');
      }

      if (_payload != null || _legsPayload != null) {
        _errorMessage = null;
      }
    } catch (_) {
      _errorMessage = 'Failed to load rank details';
      _log('Exception in fetchUserRank, set generic error message');
    } finally {
      _isLoading = false;
      _log('fetchUserRank finished');
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    await fetchUserRank();
  }

  Future<bool> recalculateRank() async {
    _isRecalculating = true;
    _recalculateMessage = null;
    notifyListeners();

    try {
      final token = await ApiClient.getToken();
      final userId = await ApiClient.getUserId();

      if (token == null || token.isEmpty || userId == null || userId.isEmpty) {
        _errorMessage = 'Authentication required';
        return false;
      }

      final result = await RankService.recalculateRank(
        userId: userId,
        token: token,
      );

      if (result['success'] == true) {
        _recalculateMessage = (result['message'] ?? 'Rank recalculated')
            .toString();
        await fetchUserRank();
        return true;
      }

      _errorMessage = (result['message'] ?? 'Failed to recalculate rank')
          .toString();
      notifyListeners();
      return false;
    } catch (_) {
      _errorMessage = 'Failed to recalculate rank';
      notifyListeners();
      return false;
    } finally {
      _isRecalculating = false;
      notifyListeners();
    }
  }

  Future<bool> claimReward(String rewardId) async {
    _isClaimingReward = true;
    notifyListeners();

    try {
      final token = await ApiClient.getToken();
      if (token == null || token.isEmpty) {
        _errorMessage = 'Authentication required';
        return false;
      }

      final result = await RankService.claimReward(
        rewardId: rewardId,
        token: token,
      );

      if (result['success'] == true) {
        await fetchUserRank();
        return true;
      }

      _errorMessage = (result['message'] ?? 'Failed to claim reward')
          .toString();
      notifyListeners();
      return false;
    } catch (_) {
      _errorMessage = 'Failed to claim reward';
      notifyListeners();
      return false;
    } finally {
      _isClaimingReward = false;
      notifyListeners();
    }
  }

  String _formatRank(String value) {
    return value
        .split('_')
        .where((part) => part.trim().isNotEmpty)
        .map(
          (part) =>
              '${part[0].toUpperCase()}${part.substring(1).toLowerCase()}',
        )
        .join(' ');
  }

  int _parseInt(dynamic value) {
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '0') ?? 0;
  }

  double _parseNum(dynamic value) {
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '0') ?? 0;
  }

  bool _parseBool(dynamic value) {
    if (value is bool) return value;
    final text = value?.toString().toLowerCase().trim() ?? '';
    return text == 'true' || text == '1' || text == 'yes';
  }

  List<Map<String, dynamic>> get legProgress {
    final items = <Map<String, dynamic>>[];

    for (final leg in legs) {
      final completionRaw = leg['completion'];
      final completion = completionRaw is Map<String, dynamic>
          ? completionRaw
          : <String, dynamic>{};

      final currentAmount = _parseNum(
        completion['currentAmount'] ?? completion['current'],
      );
      final requiredAmount = _parseNum(
        completion['requiredAmount'] ?? completion['target'],
      );

      final explicitPercentage = _parseNum(
        completion['progressPercentage'] ??
            completion['percentage'] ??
            leg['progressPercentage'] ??
            leg['percentage'],
      );

      final calculatedPercentage = requiredAmount > 0
          ? (currentAmount / requiredAmount) * 100
          : 0.0;

      final progressPercentage =
          (explicitPercentage > 0 ? explicitPercentage : calculatedPercentage)
              .clamp(0.0, 100.0);

      items.add({
        ...leg,
        'progressPercentage': progressPercentage,
        'progressValue': (progressPercentage / 100).clamp(0.0, 1.0),
        'isCompleted':
            _parseBool(completion['isCompleted'] ?? leg['isCompleted']) ||
            progressPercentage >= 100,
        'currentAmount': currentAmount,
        'requiredAmount': requiredAmount,
      });
    }

    items.sort((a, b) => _parseInt(a['leg']).compareTo(_parseInt(b['leg'])));
    return items;
  }

  double get totalLegProgressPercentage {
    if (legProgress.isEmpty) return 0.0;
    final total = legProgress.fold<double>(
      0.0,
      (sum, item) => sum + _parseNum(item['progressPercentage']),
    );
    return (total / legProgress.length).clamp(0.0, 100.0);
  }

  double get totalLegProgressValue =>
      (totalLegProgressPercentage / 100).clamp(0.0, 1.0);

  int get completedLegsCount =>
      legProgress.where((item) => _parseBool(item['isCompleted'])).length;

  int get totalLegsCount => legProgress.length;

  int get remainingLegsCount {
    final remaining = totalLegsCount - completedLegsCount;
    return remaining < 0 ? 0 : remaining;
  }

  /// Resets all rank state on logout
  Future<void> resetOnLogout() async {
    _isLoading = false;
    _isClaimingReward = false;
    _isRecalculating = false;
    _errorMessage = null;
    _recalculateMessage = null;
    _payload = null;
    _legsPayload = null;
    _allRanksPayload = null;
    _rewardsPayload = null;
    notifyListeners();
  }
}
