// import 'dart:async';
// import 'dart:io';
// import 'dart:math';

// import 'package:apex_investment_project/services/api_client.dart';
// import 'package:apex_investment_project/services/mining_service.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:google_mobile_ads/google_mobile_ads.dart';

// class MiningViewModel extends ChangeNotifier {
//   // ── Ad Unit IDs ────────────────────────────────────────────────────────────
//   static const List<String> _productionRewardedAdUnitIds = [
//     'ca-app-pub-7142115583651872/9600992182',
//     'ca-app-pub-7142115583651872/1389924706',
//     'ca-app-pub-7142115583651872/1198353019',
//     'ca-app-pub-7142115583651872/7228197444',
//     'ca-app-pub-7142115583651872/4602034106',
//   ];
//   static const String _testRewardedAdUnitId =
//       'ca-app-pub-3940256099942544/5224354917';

//   // ── Always use production ads (even in debug/test builds) ─────────────────
//   static const bool _useProductionRewardedAdsInDebug = true;

//   // ── Ad rotation state ──────────────────────────────────────────────────────
//   String? _currentRewardedAdUnitId;
//   int _rewardedAdUnitIndex = 0;
//   final Map<String, int> _rewardedAdAttempts = <String, int>{};
//   static const int _maxAttemptsPerAdUnit = 3;
//   static const Duration _adRetryDelay = Duration(seconds: 30);

//   String get rewardedAdUnitId =>
//       _currentRewardedAdUnitId ?? _selectRewardedAdUnitId();

//   // ── Config (fetched from /api/mining/config) ───────────────────────────────
//   int baseHoursPerToken = 24;
//   int boostHoursPerToken = 12;
//   int adsPerCycle = 5;
//   int boostAdsThreshold = 5;
//   int sessionIdleGraceSeconds = 120;
//   bool isConfigActive = true;

//   // ── Mining state ───────────────────────────────────────────────────────────
//   double progress = 0;
//   int timeRemainingSeconds = 0;
//   int adsRemaining = 0;
//   bool tokenMined = false;
//   bool requiresRestart = false;

//   bool boostActive = false;
//   int adsWatched = 0;
//   int adsCompletedForBoost = 0;
//   double hoursPerToken = 24;
//   double minedAmount = 0;
//   String sessionStatus = 'idle';

//   // ── UI state ───────────────────────────────────────────────────────────────
//   bool isLoading = false;
//   bool isWatchingAd = false;
//   bool isRewardedAdLoading = false;
//   bool isRewardedAdReady = false;
//   String? errorMessage;

//   DateTime? lastMinedAt;

//   // ── Internal ───────────────────────────────────────────────────────────────
//   Timer? _pingTimer;
//   Timer? _localTickTimer;
//   Timer? _adRetryTimer;
//   RewardedAd? _rewardedAd;
//   bool _isInitialized = false;
//   bool _isDisposed = false;
//   bool _isAutoRestarting = false;
//   bool _isBoostRequestInFlight = false;
//   bool _boostSubmitted = false;

//   // Only set in dev/local testing — never set in production builds.
//   String? admobDevSecret;

//   // ── Computed ───────────────────────────────────────────────────────────────
//   bool get canWatchAd => adsRemaining > 0 && isRewardedAdReady && !isWatchingAd;

//   bool get canRetryAdLoad =>
//       adsRemaining > 0 &&
//       !isRewardedAdReady &&
//       !isRewardedAdLoading &&
//       !isWatchingAd;

//   List<String> get _activeRewardedAdUnitIds {
//     // Use production ad units always (flag set to true above).
//     // The test unit is kept as fallback only if the production list is somehow empty.
//     if (kDebugMode && !_useProductionRewardedAdsInDebug) {
//       return <String>[_testRewardedAdUnitId];
//     }
//     return List<String>.from(_productionRewardedAdUnitIds);
//   }

//   // ── Lifecycle ──────────────────────────────────────────────────────────────

//   Future<void> onScreenVisible() async {
//     _rewardedAdAttempts.clear();
//     _cancelAdRetryTimer();

//     if (!_isInitialized) {
//       _isInitialized = true;
//       await fetchConfig();
//       await startOrResumeMining();
//       await loadRewardedAd();
//       return;
//     }

//     await refreshStatus(silent: true);
//     _startPingTimer();
//     _startLocalTicker();

//     if (!isRewardedAdReady) {
//       await loadRewardedAd();
//     }
//   }

//   Future<void> onScreenHidden() async {
//     _stopPingTimer();
//     _stopLocalTicker();
//     _cancelAdRetryTimer();
//     _disposeRewardedAd();
//     await stopMining(silent: true);
//   }

//   Future<void> onAppLifecycleChanged(AppLifecycleState state) async {
//     if (state == AppLifecycleState.resumed) {
//       await refreshStatus(silent: true);
//       _startPingTimer();
//       _startLocalTicker();
//       if (!isRewardedAdReady && !isRewardedAdLoading) {
//         await loadRewardedAd();
//       }
//       return;
//     }

//     if (state == AppLifecycleState.inactive ||
//         state == AppLifecycleState.paused ||
//         state == AppLifecycleState.detached) {
//       _stopPingTimer();
//       _stopLocalTicker();
//       await stopMining(silent: true);
//     }
//   }

//   // ── API calls ──────────────────────────────────────────────────────────────

//   Future<void> fetchConfig({bool silent = false}) async {
//     if (!silent) {
//       isLoading = true;
//       errorMessage = null;
//       _safeNotify();
//     }

//     final response = await MiningService.fetchConfig();
//     if (response['success'] == true) {
//       final payload = _extractDataMap(response);
//       _applyConfig(payload);
//       if (!silent) {
//         isLoading = false;
//         _safeNotify();
//       }
//       return;
//     }

//     if (!silent) {
//       isLoading = false;
//       errorMessage = (response['message'] ?? 'Unable to fetch mining config')
//           .toString();
//       _safeNotify();
//     }
//   }

//   Future<void> startOrResumeMining({bool silent = false}) async {
//     if (!silent) {
//       isLoading = true;
//       errorMessage = null;
//       _safeNotify();
//     }

//     final response = await MiningService.start();
//     await _applyMiningResponse(response);

//     if (!silent) {
//       isLoading = false;
//       _safeNotify();
//     }
//   }

//   Future<void> refreshStatus({bool silent = false}) async {
//     final response = await MiningService.status();

//     // If status returns a null/inactive session, auto-restart mining
//     // instead of showing "mining not active" to the user.
//     if (response['success'] == true) {
//       final payload = response['data'];
//       if (payload is Map<String, dynamic>) {
//         final session = payload['session'];
//         final isNullSession = session == null;
//         final isInactiveSession =
//             session is Map<String, dynamic> &&
//             (session['status'] == 'ended' ||
//                 session['status'] == 'expired' ||
//                 session['status'] == 'idle');

//         if (isNullSession || isInactiveSession) {
//           await startOrResumeMining(silent: silent);
//           return;
//         }
//       }
//     }

//     await _applyMiningResponse(response, silent: silent);
//   }

//   Future<void> ping() async {
//     final response = await MiningService.ping();
//     await _applyMiningResponse(response, silent: true);
//   }

//   Future<void> stopMining({bool silent = false}) async {
//     final response = await MiningService.stop();
//     if (response['success'] == true) {
//       tokenMined = false;
//       if (!silent) _safeNotify();
//       return;
//     }

//     if (!silent) {
//       errorMessage = (response['message'] ?? 'Unable to stop mining')
//           .toString();
//       _safeNotify();
//     }
//   }

//   // ── Ad handling ────────────────────────────────────────────────────────────

//   Future<void> watchRewardedAd() async {
//     if (!canWatchAd) {
//       if (!isRewardedAdReady) await loadRewardedAd();
//       return;
//     }

//     final ad = _rewardedAd;
//     if (ad == null) {
//       await loadRewardedAd();
//       return;
//     }

//     final userId = await ApiClient.getUserId();
//     final rewardId = _generateUuidLikeId();

//     ad.setServerSideOptions(
//       ServerSideVerificationOptions(userId: userId, customData: rewardId),
//     );

//     final dismissCompleter = Completer<void>();
//     bool earnedReward = false;

//     isWatchingAd = true;
//     errorMessage = null;
//     _safeNotify();

//     ad.fullScreenContentCallback = FullScreenContentCallback(
//       onAdDismissedFullScreenContent: (ad) {
//         ad.dispose();
//         _rewardedAd = null;
//         isRewardedAdReady = false;
//         _advanceRewardedAdUnit('ad dismissed');
//         if (!dismissCompleter.isCompleted) dismissCompleter.complete();
//         loadRewardedAd();
//       },
//       onAdFailedToShowFullScreenContent: (ad, error) {
//         ad.dispose();
//         _rewardedAd = null;
//         isRewardedAdReady = false;
//         errorMessage = 'Failed to show ad. Please try again.';
//         _advanceRewardedAdUnit('ad failed to show (${error.code})');
//         if (!dismissCompleter.isCompleted) dismissCompleter.complete();
//         loadRewardedAd();
//       },
//     );

//     await ad.show(
//       onUserEarnedReward: (ad, reward) async {
//         earnedReward = true;
//         final amount = reward.amount.toString();
//         final type = reward.type.isEmpty ? 'coin' : reward.type;
//         await _reportAdWatchedWithRetry(rewardId, amount, type);
//       },
//     );

//     await dismissCompleter.future;

//     isWatchingAd = false;
//     if (!earnedReward) {
//       errorMessage = 'Ad closed before reward was granted.';
//     }
//     _safeNotify();
//   }

//   Future<void> loadRewardedAd({bool resetAttempts = false}) async {
//     if (!Platform.isAndroid) {
//       errorMessage = 'Rewarded ads are only supported on Android.';
//       _safeNotify();
//       return;
//     }

//     if (isRewardedAdLoading) return;

//     _cancelAdRetryTimer();
//     if (resetAttempts) _rewardedAdAttempts.clear();

//     isRewardedAdLoading = true;
//     errorMessage = null;
//     _safeNotify();

//     final adUnitIds = _activeRewardedAdUnitIds;

//     if (adUnitIds.isEmpty) {
//       isRewardedAdLoading = false;
//       errorMessage = 'No rewarded ad units configured.';
//       _logMining('No rewarded ad units configured.');
//       _safeNotify();
//       return;
//     }

//     final startIndex = _rewardedAdUnitIndex % adUnitIds.length;

//     for (var offset = 0; offset < adUnitIds.length; offset++) {
//       final adUnitId = adUnitIds[(startIndex + offset) % adUnitIds.length];
//       final attempts = _rewardedAdAttempts[adUnitId] ?? 0;

//       if (attempts >= _maxAttemptsPerAdUnit) {
//         _logMining('Skipping ad unit after $attempts attempts: $adUnitId');
//         continue;
//       }

//       _logMining(
//         'Loading rewarded ad from unit '
//         '${adUnitIds.indexOf(adUnitId) + 1}/${adUnitIds.length}: '
//         '$adUnitId (attempt ${attempts + 1}/$_maxAttemptsPerAdUnit)',
//       );

//       final loaded = await _tryLoadRewardedAd(adUnitId);
//       if (loaded) {
//         _rewardedAdAttempts[adUnitId] = 0;
//         _currentRewardedAdUnitId = adUnitId;
//         _logMining('Rewarded ad loaded successfully from: $adUnitId');
//         return;
//       }

//       _rewardedAdAttempts[adUnitId] = attempts + 1;
//       _advanceRewardedAdUnit('load failed for $adUnitId');
//     }

//     isRewardedAdLoading = false;
//     isRewardedAdReady = false;
//     _logMining('All rewarded ad units failed to load.');
//     errorMessage =
//         'All rewarded ad units failed to load. Tap to retry or wait a moment.';
//     _scheduleAdRetry();
//     _safeNotify();
//   }

//   Future<bool> _tryLoadRewardedAd(String adUnitId) async {
//     final completer = Completer<bool>();
//     _currentRewardedAdUnitId = adUnitId;

//     await RewardedAd.load(
//       adUnitId: adUnitId,
//       request: const AdRequest(),
//       rewardedAdLoadCallback: RewardedAdLoadCallback(
//         onAdLoaded: (ad) {
//           _rewardedAd = ad;
//           isRewardedAdReady = true;
//           isRewardedAdLoading = false;
//           _safeNotify();
//           if (!completer.isCompleted) completer.complete(true);
//         },
//         onAdFailedToLoad: (error) {
//           _rewardedAd = null;
//           isRewardedAdReady = false;
//           errorMessage =
//               'Rewarded ad failed to load (${error.code}): ${error.message}';
//           _logMining(
//             'Load failed for $adUnitId — code ${error.code}: ${error.message}',
//           );
//           _safeNotify();
//           if (!completer.isCompleted) completer.complete(false);
//         },
//       ),
//     );

//     return completer.future;
//   }

//   Future<void> _reportAdWatchedWithRetry(
//     String rewardId,
//     String rewardAmount,
//     String rewardType,
//   ) async {
//     Map<String, dynamic> lastResponse = const <String, dynamic>{};

//     final userId = await ApiClient.getUserId() ?? '';
//     final timestamp = DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000;

//     for (int attempt = 0; attempt < 3; attempt++) {
//       // 1) SSV verification
//       final ssvResp = await MiningService.sendAdmobSsv(
//         adUnitId: rewardedAdUnitId,
//         rewardAmount: rewardAmount,
//         rewardType: rewardType,
//         userId: userId,
//         timestamp: timestamp,
//         secret: admobDevSecret, // null in production
//       );

//       lastResponse = ssvResp;
//       final ssvMessage = (ssvResp['message'] ?? '').toString().toLowerCase();
//       final ssvCode = (ssvResp['statusCode'] as int?) ?? 0;

//       if (ssvMessage == 'ok') {
//         // 2) Finalize reward
//         final adResp = await MiningService.adWatched(
//           rewardId: rewardId,
//           adUnitId: rewardedAdUnitId,
//           adNetwork: 'admob',
//         );

//         lastResponse = adResp;
//         if (adResp['success'] == true) {
//           await _handleVerifiedAdCompletion(adResp, silent: true);
//           return;
//         }

//         final code = (adResp['statusCode'] as int?) ?? 0;
//         final msg = (adResp['message'] ?? '').toString().toLowerCase();
//         final shouldRetry =
//             code == 404 ||
//             code == 409 ||
//             msg.contains('not arrived') ||
//             msg.contains('ssv');
//         if (!shouldRetry || attempt == 2) break;
//         await Future.delayed(Duration(seconds: attempt + 2));
//         continue;
//       }

//       final shouldRetrySsv =
//           ssvCode == 404 ||
//           ssvCode == 409 ||
//           ssvMessage.contains('ssv') ||
//           ssvMessage.contains('not arrived') ||
//           ssvMessage.contains('not verified');
//       if (!shouldRetrySsv || attempt == 2) break;
//       await Future.delayed(Duration(seconds: attempt + 2));
//     }

//     errorMessage = (lastResponse['message'] ?? 'Unable to verify ad reward.')
//         .toString();
//     _safeNotify();
//   }

//   Future<void> _handleVerifiedAdCompletion(
//     Map<String, dynamic> response, {
//     bool silent = false,
//   }) async {
//     final previousAdsWatched = adsWatched;
//     if (response['success'] == true) {
//       await refreshStatus(silent: true);
//     } else {
//       await _applyMiningResponse(response, silent: silent);
//     }

//     if (adsWatched > previousAdsWatched) {
//       adsCompletedForBoost = adsWatched;
//       await _maybeSendBoostRequest(silent: silent);
//     }
//   }

//   Future<void> _maybeSendBoostRequest({bool silent = false}) async {
//     if (_boostSubmitted || _isBoostRequestInFlight) return;
//     if (adsCompletedForBoost < boostAdsThreshold) return;

//     _isBoostRequestInFlight = true;
//     _safeNotify();

//     final userId = await ApiClient.getUserId() ?? '';
//     final response = await MiningService.boost(
//       userId: userId,
//       adsCompleted: adsCompletedForBoost,
//       boostActive: true,
//       rewardType: 'coin',
//       tokenMultiplier: 2,
//     );

//     _isBoostRequestInFlight = false;

//     if (response['success'] == true) {
//       _boostSubmitted = true;
//       final payload = _extractDataMap(response);
//       final data = payload['data'] is Map<String, dynamic>
//           ? Map<String, dynamic>.from(payload['data'] as Map<String, dynamic>)
//           : payload;

//       boostActive = true;
//       hoursPerToken = _toDouble(data['hoursPerToken'], fallback: 12);
//       if (data['adsCompleted'] != null) {
//         adsCompletedForBoost = _toInt(data['adsCompleted']);
//       }
//       if (data['adsRemaining'] != null) {
//         adsRemaining = _toInt(data['adsRemaining']);
//       }
//       if (!silent) errorMessage = null;
//       _safeNotify();
//       return;
//     }

//     if (!silent) {
//       errorMessage = (response['message'] ?? 'Unable to apply boost')
//           .toString();
//       _safeNotify();
//     }
//   }

//   // ── Internal helpers ───────────────────────────────────────────────────────

//   String _selectRewardedAdUnitId() {
//     final units = _activeRewardedAdUnitIds;
//     if (units.isEmpty) return _testRewardedAdUnitId;
//     return units[_rewardedAdUnitIndex % units.length];
//   }

//   void _advanceRewardedAdUnit(String reason) {
//     final units = _activeRewardedAdUnitIds;
//     if (units.isEmpty) return;
//     _rewardedAdUnitIndex = (_rewardedAdUnitIndex + 1) % units.length;
//     final nextUnit = units[_rewardedAdUnitIndex];
//     _logMining('Switching to next rewarded ad unit after $reason: $nextUnit');
//   }

//   void _scheduleAdRetry() {
//     _adRetryTimer?.cancel();
//     _adRetryTimer = Timer(_adRetryDelay, () {
//       if (_isDisposed || isRewardedAdReady || isRewardedAdLoading) return;
//       _logMining('Retrying rewarded ad load after delay.');
//       _rewardedAdAttempts.clear();
//       loadRewardedAd();
//     });
//   }

//   void _cancelAdRetryTimer() {
//     _adRetryTimer?.cancel();
//     _adRetryTimer = null;
//   }

//   void _logMining(String message) {
//     debugPrint('[MiningViewModel] $message');
//   }

//   Future<void> _applyMiningResponse(
//     Map<String, dynamic> response, {
//     bool silent = false,
//   }) async {
//     if (response['success'] != true) {
//       if (!silent) {
//         errorMessage = (response['message'] ?? 'Mining request failed')
//             .toString();
//         _safeNotify();
//       }
//       return;
//     }

//     final payload = _extractDataMap(response);
//     final data = payload['data'] is Map<String, dynamic>
//         ? Map<String, dynamic>.from(payload['data'] as Map<String, dynamic>)
//         : payload;

//     _applyConfig(
//       data['config'] is Map<String, dynamic>
//           ? Map<String, dynamic>.from(data['config'] as Map<String, dynamic>)
//           : payload,
//     );

//     progress = _toDouble(data['progress']).clamp(0, 1);
//     timeRemainingSeconds = _toInt(data['timeRemainingSeconds']);
//     // Only overwrite adsRemaining from server if the field is actually present,
//     // so a null-session response doesn't reset the count to 0.
//     if (data.containsKey('adsRemaining')) {
//       adsRemaining = _toInt(data['adsRemaining']);
//     }
//     tokenMined = _toBool(data['tokenMined']);
//     requiresRestart = _toBool(data['requiresRestart']);

//     final session = data['session'];
//     if (session is Map<String, dynamic>) {
//       sessionStatus = (session['status'] ?? sessionStatus).toString();
//       // Only update adsWatched from session if the value is present and
//       // greater-or-equal to what we already know, so a stale/null session
//       // doesn't erase locally tracked progress.
//       final serverAdsWatched = _toInt(session['adsWatched']);
//       if (serverAdsWatched >= adsWatched) adsWatched = serverAdsWatched;
//       boostActive = _toBool(session['boostActive']);
//       hoursPerToken = _toDouble(
//         session['hoursPerToken'],
//         fallback: hoursPerToken > 0 ? hoursPerToken : 24,
//       );
//       minedAmount = _toDouble(session['minedAmount']);
//       adsCompletedForBoost = adsWatched;
//     }

//     if (boostActive || adsWatched >= boostAdsThreshold) {
//       _boostSubmitted = true;
//     }

//     _startPingTimer();
//     _startLocalTicker();

//     if ((tokenMined || requiresRestart) && !_isAutoRestarting) {
//       lastMinedAt = DateTime.now();
//       _isAutoRestarting = true;

//       final restart = await MiningService.start();
//       _isAutoRestarting = false;

//       if (restart['success'] == true) {
//         final restartedPayload = _extractDataMap(restart);
//         final restartedData = restartedPayload['data'] is Map<String, dynamic>
//             ? Map<String, dynamic>.from(
//                 restartedPayload['data'] as Map<String, dynamic>,
//               )
//             : restartedPayload;

//         progress = _toDouble(restartedData['progress']).clamp(0, 1);
//         timeRemainingSeconds = _toInt(restartedData['timeRemainingSeconds']);
//         adsRemaining = _toInt(restartedData['adsRemaining']);
//         tokenMined = _toBool(restartedData['tokenMined']);
//         requiresRestart = _toBool(restartedData['requiresRestart']);

//         // Reset boost tracking for the new cycle
//         _boostSubmitted = false;
//         adsCompletedForBoost = 0;
//       }
//     }

//     _safeNotify();
//   }

//   Map<String, dynamic> _extractDataMap(Map<String, dynamic> response) {
//     final payload = response['data'];
//     if (payload is Map<String, dynamic>) {
//       return Map<String, dynamic>.from(payload);
//     }
//     return <String, dynamic>{};
//   }

//   void _applyConfig(Map<String, dynamic> map) {
//     if (map.isEmpty) return;
//     baseHoursPerToken = _toInt(
//       map['baseHoursPerToken'],
//       fallback: baseHoursPerToken,
//     );
//     boostHoursPerToken = _toInt(
//       map['boostHoursPerToken'],
//       fallback: boostHoursPerToken,
//     );
//     adsPerCycle = _toInt(map['adsPerCycle'], fallback: adsPerCycle);
//     boostAdsThreshold = _toInt(
//       map['boostAdsThreshold'],
//       fallback: boostAdsThreshold,
//     );
//     sessionIdleGraceSeconds = _toInt(
//       map['sessionIdleGraceSeconds'],
//       fallback: sessionIdleGraceSeconds,
//     );
//     isConfigActive = map['isActive'] is bool
//         ? map['isActive'] as bool
//         : isConfigActive;
//   }

//   // ── Debug helpers (no-ops in release) ─────────────────────────────────────

//   Future<void> debugSimulateAdCompleted() async {
//     if (!kDebugMode) return;
//     final fakeResponse = <String, dynamic>{
//       'success': true,
//       'message': 'Debug ad completed',
//       'data': {
//         'adsWatched': adsWatched + 1,
//         'adsRemaining': (adsRemaining - 1).clamp(0, adsPerCycle),
//         'boostActive': adsWatched + 1 >= boostAdsThreshold,
//         'hoursPerToken': (adsWatched + 1 >= boostAdsThreshold) ? 12 : 24,
//         'session': {
//           'status': sessionStatus,
//           'adsWatched': adsWatched + 1,
//           'boostActive': adsWatched + 1 >= boostAdsThreshold,
//           'hoursPerToken': (adsWatched + 1 >= boostAdsThreshold) ? 12 : 24,
//           'minedAmount': minedAmount,
//         },
//       },
//     };
//     await _handleVerifiedAdCompletion(fakeResponse, silent: false);
//   }

//   // ── Timers ─────────────────────────────────────────────────────────────────

//   void _startPingTimer() {
//     _pingTimer?.cancel();
//     _pingTimer = Timer.periodic(const Duration(seconds: 45), (_) => ping());
//   }

//   void _stopPingTimer() {
//     _pingTimer?.cancel();
//     _pingTimer = null;
//   }

//   void _startLocalTicker() {
//     _localTickTimer?.cancel();
//     _localTickTimer = Timer.periodic(const Duration(seconds: 1), (_) {
//       if (timeRemainingSeconds <= 0) return;
//       timeRemainingSeconds = (timeRemainingSeconds - 1).clamp(0, 1 << 30);
//       final cycleSeconds = (hoursPerToken * 3600).round();
//       if (cycleSeconds > 0) {
//         progress = (1 - (timeRemainingSeconds / cycleSeconds)).clamp(0, 1);
//       }
//       _safeNotify();
//     });
//   }

//   void _stopLocalTicker() {
//     _localTickTimer?.cancel();
//     _localTickTimer = null;
//   }

//   void _disposeRewardedAd() {
//     _rewardedAd?.dispose();
//     _rewardedAd = null;
//     isRewardedAdReady = false;
//   }

//   // ── Utilities ──────────────────────────────────────────────────────────────

//   String _generateUuidLikeId() {
//     final random = Random();
//     String block(int length) {
//       const chars = '0123456789abcdef';
//       return List<String>.generate(
//         length,
//         (_) => chars[random.nextInt(chars.length)],
//       ).join();
//     }

//     return '${block(8)}-${block(4)}-${block(4)}-${block(4)}-${block(12)}';
//   }

//   int _toInt(dynamic value, {int fallback = 0}) {
//     if (value is int) return value;
//     if (value is num) return value.toInt();
//     return int.tryParse(value?.toString() ?? '') ?? fallback;
//   }

//   double _toDouble(dynamic value, {double fallback = 0}) {
//     if (value is double) return value;
//     if (value is num) return value.toDouble();
//     return double.tryParse(value?.toString() ?? '') ?? fallback;
//   }

//   bool _toBool(dynamic value) {
//     if (value is bool) return value;
//     final text = value?.toString().toLowerCase();
//     return text == 'true' || text == '1';
//   }

//   String formatDuration() {
//     final hours = timeRemainingSeconds ~/ 3600;
//     final minutes = (timeRemainingSeconds % 3600) ~/ 60;
//     final seconds = timeRemainingSeconds % 60;
//     String two(int v) => v.toString().padLeft(2, '0');
//     return '${two(hours)}:${two(minutes)}:${two(seconds)}';
//   }

//   @override
//   void dispose() {
//     _isDisposed = true;
//     _stopPingTimer();
//     _stopLocalTicker();
//     _cancelAdRetryTimer();
//     _disposeRewardedAd();
//     super.dispose();
//   }

//   void _safeNotify() {
//     if (_isDisposed) return;
//     notifyListeners();
//   }
// }
