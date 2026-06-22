// // // // // // // // import 'dart:async';
// // // // // // // // import 'dart:io';
// // // // // // // // import 'dart:math';

// // // // // // // // import 'package:apex_investment_project/services/api_client.dart';
// // // // // // // // import 'package:apex_investment_project/services/mining_service.dart';
// // // // // // // // import 'package:flutter/foundation.dart';
// // // // // // // // import 'package:flutter/material.dart';
// // // // // // // // import 'package:google_mobile_ads/google_mobile_ads.dart';

// // // // // // // // class MiningViewModel extends ChangeNotifier {
// // // // // // // //   static const List<String> _productionRewardedAdUnitIds = [
// // // // // // // //     'ca-app-pub-7142115583651872/9600992182',
// // // // // // // //     'ca-app-pub-7142115583651872/1389924706',
// // // // // // // //     'ca-app-pub-7142115583651872/1198353019',
// // // // // // // //     'ca-app-pub-7142115583651872/7228197444',
// // // // // // // //     'ca-app-pub-7142115583651872/4602034106',
// // // // // // // //   ];
// // // // // // // //   static const String _testRewardedAdUnitId =
// // // // // // // //       'ca-app-pub-3940256099942544/5224354917';
// // // // // // // //   static const bool _useProductionRewardedAdsInDebug = false;

// // // // // // // //   String? _currentRewardedAdUnitId;
// // // // // // // //   int _rewardedAdUnitIndex = 0;
// // // // // // // //   final Map<String, int> _rewardedAdAttempts = <String, int>{};
// // // // // // // //   static const int _maxAttemptsPerAdUnit = 3;
// // // // // // // //   static const Duration _adRetryDelay = Duration(seconds: 30);

// // // // // // // //   String get rewardedAdUnitId =>
// // // // // // // //       _currentRewardedAdUnitId ?? _selectRewardedAdUnitId();

// // // // // // // //   int baseHoursPerToken = 24;
// // // // // // // //   int boostHoursPerToken = 12;
// // // // // // // //   int adsPerCycle = 5;
// // // // // // // //   int boostAdsThreshold = 5;
// // // // // // // //   int sessionIdleGraceSeconds = 120;
// // // // // // // //   bool isConfigActive = true;

// // // // // // // //   double progress = 0;
// // // // // // // //   int timeRemainingSeconds = 0;
// // // // // // // //   int adsRemaining = 0;
// // // // // // // //   bool tokenMined = false;
// // // // // // // //   bool requiresRestart = false;

// // // // // // // //   bool boostActive = false;
// // // // // // // //   int adsWatched = 0;
// // // // // // // //   int adsCompletedForBoost = 0;
// // // // // // // //   double hoursPerToken = 24;
// // // // // // // //   double minedAmount = 0;
// // // // // // // //   String sessionStatus = 'idle';

// // // // // // // //   bool isLoading = false;
// // // // // // // //   bool isWatchingAd = false;
// // // // // // // //   bool isRewardedAdLoading = false;
// // // // // // // //   bool isRewardedAdReady = false;
// // // // // // // //   String? errorMessage;

// // // // // // // //   DateTime? lastMinedAt;

// // // // // // // //   Timer? _pingTimer;
// // // // // // // //   Timer? _localTickTimer;
// // // // // // // //   Timer? _adRetryTimer;
// // // // // // // //   RewardedAd? _rewardedAd;
// // // // // // // //   bool _isInitialized = false;
// // // // // // // //   bool _isDisposed = false;
// // // // // // // //   bool _isAutoRestarting = false;
// // // // // // // //   bool _isBoostRequestInFlight = false;
// // // // // // // //   bool _boostSubmitted = false;
// // // // // // // //   // Optional dev secret for AdMob SSV testing only. Never use client-side
// // // // // // // //   // secrets in production. Set this at runtime for local testing.
// // // // // // // //   String? admobDevSecret;

// // // // // // // //   bool get canWatchAd => adsRemaining > 0 && isRewardedAdReady && !isWatchingAd;

// // // // // // // //   bool get canRetryAdLoad =>
// // // // // // // //       adsRemaining > 0 &&
// // // // // // // //       !isRewardedAdReady &&
// // // // // // // //       !isRewardedAdLoading &&
// // // // // // // //       !isWatchingAd;

// // // // // // // //   List<String> get _activeRewardedAdUnitIds {
// // // // // // // //     if (kDebugMode && !_useProductionRewardedAdsInDebug) {
// // // // // // // //       return <String>[_testRewardedAdUnitId];
// // // // // // // //     }
// // // // // // // //     return List<String>.from(_productionRewardedAdUnitIds);
// // // // // // // //   }

// // // // // // // //   Future<void> onScreenVisible() async {
// // // // // // // //     _rewardedAdAttempts.clear();
// // // // // // // //     _cancelAdRetryTimer();

// // // // // // // //     if (!_isInitialized) {
// // // // // // // //       _isInitialized = true;
// // // // // // // //       await fetchConfig();
// // // // // // // //       await startOrResumeMining();
// // // // // // // //       await loadRewardedAd();
// // // // // // // //       return;
// // // // // // // //     }

// // // // // // // //     await refreshStatus(silent: true);
// // // // // // // //     _startPingTimer();
// // // // // // // //     _startLocalTicker();

// // // // // // // //     if (!isRewardedAdReady) {
// // // // // // // //       await loadRewardedAd();
// // // // // // // //     }
// // // // // // // //   }

// // // // // // // //   Future<void> onScreenHidden() async {
// // // // // // // //     _stopPingTimer();
// // // // // // // //     _stopLocalTicker();
// // // // // // // //     _cancelAdRetryTimer();
// // // // // // // //     _disposeRewardedAd();
// // // // // // // //     await stopMining(silent: true);
// // // // // // // //   }

// // // // // // // //   Future<void> onAppLifecycleChanged(AppLifecycleState state) async {
// // // // // // // //     if (state == AppLifecycleState.resumed) {
// // // // // // // //       await refreshStatus(silent: true);
// // // // // // // //       _startPingTimer();
// // // // // // // //       _startLocalTicker();
// // // // // // // //       if (!isRewardedAdReady && !isRewardedAdLoading) {
// // // // // // // //         await loadRewardedAd();
// // // // // // // //       }
// // // // // // // //       return;
// // // // // // // //     }

// // // // // // // //     if (state == AppLifecycleState.inactive ||
// // // // // // // //         state == AppLifecycleState.paused ||
// // // // // // // //         state == AppLifecycleState.detached) {
// // // // // // // //       _stopPingTimer();
// // // // // // // //       _stopLocalTicker();
// // // // // // // //       await stopMining(silent: true);
// // // // // // // //     }
// // // // // // // //   }

// // // // // // // //   Future<void> fetchConfig({bool silent = false}) async {
// // // // // // // //     if (!silent) {
// // // // // // // //       isLoading = true;
// // // // // // // //       errorMessage = null;
// // // // // // // //       _safeNotify();
// // // // // // // //     }

// // // // // // // //     final response = await MiningService.fetchConfig();
// // // // // // // //     if (response['success'] == true) {
// // // // // // // //       final payload = _extractDataMap(response);
// // // // // // // //       _applyConfig(payload);
// // // // // // // //       if (!silent) {
// // // // // // // //         isLoading = false;
// // // // // // // //         _safeNotify();
// // // // // // // //       }
// // // // // // // //       return;
// // // // // // // //     }

// // // // // // // //     if (!silent) {
// // // // // // // //       isLoading = false;
// // // // // // // //       errorMessage = (response['message'] ?? 'Unable to fetch mining config')
// // // // // // // //           .toString();
// // // // // // // //       _safeNotify();
// // // // // // // //     }
// // // // // // // //   }

// // // // // // // //   Future<void> startOrResumeMining({bool silent = false}) async {
// // // // // // // //     if (!silent) {
// // // // // // // //       isLoading = true;
// // // // // // // //       errorMessage = null;
// // // // // // // //       _safeNotify();
// // // // // // // //     }

// // // // // // // //     final response = await MiningService.start();
// // // // // // // //     await _applyMiningResponse(response);

// // // // // // // //     if (!silent) {
// // // // // // // //       isLoading = false;
// // // // // // // //       _safeNotify();
// // // // // // // //     }
// // // // // // // //   }

// // // // // // // //   Future<void> refreshStatus({bool silent = false}) async {
// // // // // // // //     final response = await MiningService.status();
// // // // // // // //     await _applyMiningResponse(response, silent: silent);
// // // // // // // //   }

// // // // // // // //   Future<void> ping() async {
// // // // // // // //     final response = await MiningService.ping();
// // // // // // // //     await _applyMiningResponse(response, silent: true);
// // // // // // // //   }

// // // // // // // //   Future<void> stopMining({bool silent = false}) async {
// // // // // // // //     final response = await MiningService.stop();
// // // // // // // //     if (response['success'] == true) {
// // // // // // // //       tokenMined = false;
// // // // // // // //       if (!silent) {
// // // // // // // //         _safeNotify();
// // // // // // // //       }
// // // // // // // //       return;
// // // // // // // //     }

// // // // // // // //     if (!silent) {
// // // // // // // //       errorMessage = (response['message'] ?? 'Unable to stop mining')
// // // // // // // //           .toString();
// // // // // // // //       _safeNotify();
// // // // // // // //     }
// // // // // // // //   }

// // // // // // // //   Future<void> watchRewardedAd() async {
// // // // // // // //     if (!canWatchAd) {
// // // // // // // //       if (!isRewardedAdReady) {
// // // // // // // //         await loadRewardedAd();
// // // // // // // //       }
// // // // // // // //       return;
// // // // // // // //     }

// // // // // // // //     final ad = _rewardedAd;
// // // // // // // //     if (ad == null) {
// // // // // // // //       await loadRewardedAd();
// // // // // // // //       return;
// // // // // // // //     }

// // // // // // // //     final userId = await ApiClient.getUserId();
// // // // // // // //     final rewardId = _generateUuidLikeId();

// // // // // // // //     ad.setServerSideOptions(
// // // // // // // //       ServerSideVerificationOptions(userId: userId, customData: rewardId),
// // // // // // // //     );

// // // // // // // //     final dismissCompleter = Completer<void>();
// // // // // // // //     bool earnedReward = false;

// // // // // // // //     isWatchingAd = true;
// // // // // // // //     errorMessage = null;
// // // // // // // //     _safeNotify();

// // // // // // // //     ad.fullScreenContentCallback = FullScreenContentCallback(
// // // // // // // //       onAdDismissedFullScreenContent: (ad) {
// // // // // // // //         ad.dispose();
// // // // // // // //         _rewardedAd = null;
// // // // // // // //         isRewardedAdReady = false;
// // // // // // // //         _advanceRewardedAdUnit('ad dismissed');
// // // // // // // //         if (!dismissCompleter.isCompleted) {
// // // // // // // //           dismissCompleter.complete();
// // // // // // // //         }
// // // // // // // //         loadRewardedAd();
// // // // // // // //       },
// // // // // // // //       onAdFailedToShowFullScreenContent: (ad, error) {
// // // // // // // //         ad.dispose();
// // // // // // // //         _rewardedAd = null;
// // // // // // // //         isRewardedAdReady = false;
// // // // // // // //         errorMessage = 'Failed to show ad. Please try again.';
// // // // // // // //         _advanceRewardedAdUnit('ad failed to show (${error.code})');
// // // // // // // //         if (!dismissCompleter.isCompleted) {
// // // // // // // //           dismissCompleter.complete();
// // // // // // // //         }
// // // // // // // //         loadRewardedAd();
// // // // // // // //       },
// // // // // // // //     );

// // // // // // // //     await ad.show(
// // // // // // // //       onUserEarnedReward: (ad, reward) async {
// // // // // // // //         earnedReward = true;
// // // // // // // //         final amount = reward.amount.toString();
// // // // // // // //         final type = (reward.type.isEmpty) ? 'coin' : reward.type;
// // // // // // // //         await _reportAdWatchedWithRetry(rewardId, amount, type);
// // // // // // // //       },
// // // // // // // //     );

// // // // // // // //     await dismissCompleter.future;

// // // // // // // //     isWatchingAd = false;
// // // // // // // //     if (!earnedReward) {
// // // // // // // //       errorMessage = 'Ad closed before reward was granted.';
// // // // // // // //     }
// // // // // // // //     _safeNotify();
// // // // // // // //   }

// // // // // // // //   Future<void> loadRewardedAd({bool resetAttempts = false}) async {
// // // // // // // //     if (!Platform.isAndroid) {
// // // // // // // //       errorMessage = 'Rewarded ads are only supported on Android.';
// // // // // // // //       _safeNotify();
// // // // // // // //       return;
// // // // // // // //     }

// // // // // // // //     if (isRewardedAdLoading) return;

// // // // // // // //     _cancelAdRetryTimer();
// // // // // // // //     if (resetAttempts) {
// // // // // // // //       _rewardedAdAttempts.clear();
// // // // // // // //     }

// // // // // // // //     isRewardedAdLoading = true;
// // // // // // // //     errorMessage = null;
// // // // // // // //     _safeNotify();

// // // // // // // //     final adUnitIds = _activeRewardedAdUnitIds;

// // // // // // // //     if (adUnitIds.isEmpty) {
// // // // // // // //       isRewardedAdLoading = false;
// // // // // // // //       errorMessage = 'No rewarded ad units configured.';
// // // // // // // //       _logMining('No rewarded ad units configured.');
// // // // // // // //       _safeNotify();
// // // // // // // //       return;
// // // // // // // //     }

// // // // // // // //     final startIndex = _rewardedAdUnitIndex % adUnitIds.length;

// // // // // // // //     for (var offset = 0; offset < adUnitIds.length; offset++) {
// // // // // // // //       final adUnitId = adUnitIds[(startIndex + offset) % adUnitIds.length];
// // // // // // // //       final attempts = _rewardedAdAttempts[adUnitId] ?? 0;
// // // // // // // //       if (attempts >= _maxAttemptsPerAdUnit) {
// // // // // // // //         _logMining('Skipping ad unit after $attempts attempts: $adUnitId');
// // // // // // // //         continue;
// // // // // // // //       }

// // // // // // // //       _logMining(
// // // // // // // //         'Loading rewarded ad from unit ${adUnitIds.indexOf(adUnitId) + 1}/${adUnitIds.length}: $adUnitId (attempt ${attempts + 1}/$_maxAttemptsPerAdUnit)',
// // // // // // // //       );

// // // // // // // //       final loaded = await _tryLoadRewardedAd(adUnitId);
// // // // // // // //       if (loaded) {
// // // // // // // //         _rewardedAdAttempts[adUnitId] = 0;
// // // // // // // //         _currentRewardedAdUnitId = adUnitId;
// // // // // // // //         _logMining('Rewarded ad loaded successfully from: $adUnitId');
// // // // // // // //         return;
// // // // // // // //       }

// // // // // // // //       _rewardedAdAttempts[adUnitId] = attempts + 1;
// // // // // // // //       _advanceRewardedAdUnit('load failed for $adUnitId');
// // // // // // // //     }

// // // // // // // //     isRewardedAdLoading = false;
// // // // // // // //     isRewardedAdReady = false;
// // // // // // // //     _logMining('All rewarded ad units failed to load.');
// // // // // // // //     errorMessage =
// // // // // // // //         'All rewarded ad units failed to load. Tap to retry or wait a moment.';
// // // // // // // //     _scheduleAdRetry();
// // // // // // // //     _safeNotify();
// // // // // // // //   }

// // // // // // // //   Future<bool> _tryLoadRewardedAd(String adUnitId) async {
// // // // // // // //     final completer = Completer<bool>();
// // // // // // // //     _currentRewardedAdUnitId = adUnitId;

// // // // // // // //     await RewardedAd.load(
// // // // // // // //       adUnitId: adUnitId,
// // // // // // // //       request: const AdRequest(),
// // // // // // // //       rewardedAdLoadCallback: RewardedAdLoadCallback(
// // // // // // // //         onAdLoaded: (ad) {
// // // // // // // //           _rewardedAd = ad;
// // // // // // // //           isRewardedAdReady = true;
// // // // // // // //           isRewardedAdLoading = false;
// // // // // // // //           _safeNotify();
// // // // // // // //           if (!completer.isCompleted) completer.complete(true);
// // // // // // // //         },
// // // // // // // //         onAdFailedToLoad: (error) {
// // // // // // // //           _rewardedAd = null;
// // // // // // // //           isRewardedAdReady = false;
// // // // // // // //           errorMessage =
// // // // // // // //               'Rewarded ad failed to load (${error.code}): ${error.message}';
// // // // // // // //           _logMining(
// // // // // // // //             'Load failed for $adUnitId with code ${error.code}: ${error.message}',
// // // // // // // //           );
// // // // // // // //           _safeNotify();
// // // // // // // //           if (!completer.isCompleted) completer.complete(false);
// // // // // // // //         },
// // // // // // // //       ),
// // // // // // // //     );

// // // // // // // //     return completer.future;
// // // // // // // //   }

// // // // // // // //   Future<void> _reportAdWatchedWithRetry(
// // // // // // // //     String rewardId,
// // // // // // // //     String rewardAmount,
// // // // // // // //     String rewardType,
// // // // // // // //   ) async {
// // // // // // // //     Map<String, dynamic> lastResponse = const <String, dynamic>{};

// // // // // // // //     final userId = await ApiClient.getUserId() ?? '';
// // // // // // // //     final timestamp = DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000;

// // // // // // // //     for (int attempt = 0; attempt < 3; attempt++) {
// // // // // // // //       // 1) Attempt SSV verification with backend
// // // // // // // //       final ssvResp = await MiningService.sendAdmobSsv(
// // // // // // // //         adUnitId: rewardedAdUnitId,
// // // // // // // //         rewardAmount: rewardAmount,
// // // // // // // //         rewardType: rewardType,
// // // // // // // //         userId: userId,
// // // // // // // //         timestamp: timestamp,
// // // // // // // //         secret: admobDevSecret,
// // // // // // // //       );

// // // // // // // //       lastResponse = ssvResp;
// // // // // // // //       final ssvMessage = (ssvResp['message'] ?? '').toString().toLowerCase();
// // // // // // // //       final ssvCode = (ssvResp['statusCode'] as int?) ?? 0;

// // // // // // // //       if (ssvMessage == 'ok') {
// // // // // // // //         // 2) On successful SSV, call existing adWatched endpoint to finalize reward
// // // // // // // //         final adResp = await MiningService.adWatched(
// // // // // // // //           rewardId: rewardId,
// // // // // // // //           adUnitId: rewardedAdUnitId,
// // // // // // // //           adNetwork: 'admob',
// // // // // // // //         );

// // // // // // // //         lastResponse = adResp;
// // // // // // // //         if (adResp['success'] == true) {
// // // // // // // //           await _handleVerifiedAdCompletion(adResp, silent: true);
// // // // // // // //           return;
// // // // // // // //         }

// // // // // // // //         final code = (adResp['statusCode'] as int?) ?? 0;
// // // // // // // //         final msg = (adResp['message'] ?? '').toString().toLowerCase();
// // // // // // // //         final shouldRetry =
// // // // // // // //             code == 404 ||
// // // // // // // //             code == 409 ||
// // // // // // // //             msg.contains('not arrived') ||
// // // // // // // //             msg.contains('ssv');
// // // // // // // //         if (!shouldRetry || attempt == 2) break;
// // // // // // // //         await Future.delayed(Duration(seconds: attempt + 2));
// // // // // // // //         continue;
// // // // // // // //       }

// // // // // // // //       // Decide whether to retry SSV
// // // // // // // //       final shouldRetrySsv =
// // // // // // // //           ssvCode == 404 ||
// // // // // // // //           ssvCode == 409 ||
// // // // // // // //           ssvMessage.contains('ssv') ||
// // // // // // // //           ssvMessage.contains('not arrived') ||
// // // // // // // //           ssvMessage.contains('not verified');
// // // // // // // //       if (!shouldRetrySsv || attempt == 2) {
// // // // // // // //         break;
// // // // // // // //       }

// // // // // // // //       await Future.delayed(Duration(seconds: attempt + 2));
// // // // // // // //     }

// // // // // // // //     errorMessage = (lastResponse['message'] ?? 'Unable to verify ad reward.')
// // // // // // // //         .toString();
// // // // // // // //     _safeNotify();
// // // // // // // //   }

// // // // // // // //   Future<void> _handleVerifiedAdCompletion(
// // // // // // // //     Map<String, dynamic> response, {
// // // // // // // //     bool silent = false,
// // // // // // // //   }) async {
// // // // // // // //     final previousAdsWatched = adsWatched;
// // // // // // // //     if (response['success'] == true) {
// // // // // // // //       await refreshStatus(silent: true);
// // // // // // // //     } else {
// // // // // // // //       await _applyMiningResponse(response, silent: silent);
// // // // // // // //     }

// // // // // // // //     if (adsWatched > previousAdsWatched) {
// // // // // // // //       adsCompletedForBoost = adsWatched;
// // // // // // // //       await _maybeSendBoostRequest(silent: silent);
// // // // // // // //     }
// // // // // // // //   }

// // // // // // // //   Future<void> _maybeSendBoostRequest({bool silent = false}) async {
// // // // // // // //     if (_boostSubmitted || _isBoostRequestInFlight) return;
// // // // // // // //     if (adsCompletedForBoost < boostAdsThreshold) return;

// // // // // // // //     _isBoostRequestInFlight = true;
// // // // // // // //     _safeNotify();

// // // // // // // //     final userId = await ApiClient.getUserId() ?? '';
// // // // // // // //     final response = await MiningService.boost(
// // // // // // // //       userId: userId,
// // // // // // // //       adsCompleted: adsCompletedForBoost,
// // // // // // // //       boostActive: true,
// // // // // // // //       rewardType: 'coin',
// // // // // // // //       tokenMultiplier: 2,
// // // // // // // //     );

// // // // // // // //     _isBoostRequestInFlight = false;

// // // // // // // //     if (response['success'] == true) {
// // // // // // // //       _boostSubmitted = true;
// // // // // // // //       final payload = _extractDataMap(response);
// // // // // // // //       final data = payload['data'] is Map<String, dynamic>
// // // // // // // //           ? Map<String, dynamic>.from(payload['data'] as Map<String, dynamic>)
// // // // // // // //           : payload;

// // // // // // // //       boostActive = true;
// // // // // // // //       hoursPerToken = _toDouble(data['hoursPerToken'], fallback: 12);
// // // // // // // //       if (data['adsCompleted'] != null) {
// // // // // // // //         adsCompletedForBoost = _toInt(data['adsCompleted']);
// // // // // // // //       }
// // // // // // // //       if (data['adsRemaining'] != null) {
// // // // // // // //         adsRemaining = _toInt(data['adsRemaining']);
// // // // // // // //       }
// // // // // // // //       if (!silent) {
// // // // // // // //         errorMessage = null;
// // // // // // // //       }
// // // // // // // //       _safeNotify();
// // // // // // // //       return;
// // // // // // // //     }

// // // // // // // //     if (!silent) {
// // // // // // // //       errorMessage = (response['message'] ?? 'Unable to apply boost')
// // // // // // // //           .toString();
// // // // // // // //       _safeNotify();
// // // // // // // //     }
// // // // // // // //   }

// // // // // // // //   String _selectRewardedAdUnitId() {
// // // // // // // //     final units = _activeRewardedAdUnitIds;
// // // // // // // //     if (units.isEmpty) {
// // // // // // // //       return _testRewardedAdUnitId;
// // // // // // // //     }

// // // // // // // //     return units[_rewardedAdUnitIndex % units.length];
// // // // // // // //   }

// // // // // // // //   void _advanceRewardedAdUnit(String reason) {
// // // // // // // //     final units = _activeRewardedAdUnitIds;
// // // // // // // //     if (units.isEmpty) return;

// // // // // // // //     _rewardedAdUnitIndex = (_rewardedAdUnitIndex + 1) % units.length;
// // // // // // // //     final nextUnit = units[_rewardedAdUnitIndex];
// // // // // // // //     _logMining('Switching to next rewarded ad unit after $reason: $nextUnit');
// // // // // // // //   }

// // // // // // // //   void _scheduleAdRetry() {
// // // // // // // //     _adRetryTimer?.cancel();
// // // // // // // //     _adRetryTimer = Timer(_adRetryDelay, () {
// // // // // // // //       if (_isDisposed || isRewardedAdReady || isRewardedAdLoading) return;
// // // // // // // //       _logMining('Retrying rewarded ad load after delay.');
// // // // // // // //       _rewardedAdAttempts.clear();
// // // // // // // //       loadRewardedAd();
// // // // // // // //     });
// // // // // // // //   }

// // // // // // // //   void _cancelAdRetryTimer() {
// // // // // // // //     _adRetryTimer?.cancel();
// // // // // // // //     _adRetryTimer = null;
// // // // // // // //   }

// // // // // // // //   void _logMining(String message) {
// // // // // // // //     debugPrint('[MiningViewModel] $message');
// // // // // // // //   }

// // // // // // // //   Future<void> _applyMiningResponse(
// // // // // // // //     Map<String, dynamic> response, {
// // // // // // // //     bool silent = false,
// // // // // // // //   }) async {
// // // // // // // //     if (response['success'] != true) {
// // // // // // // //       if (!silent) {
// // // // // // // //         errorMessage = (response['message'] ?? 'Mining request failed')
// // // // // // // //             .toString();
// // // // // // // //         _safeNotify();
// // // // // // // //       }
// // // // // // // //       return;
// // // // // // // //     }

// // // // // // // //     final payload = _extractDataMap(response);
// // // // // // // //     final data = payload['data'] is Map<String, dynamic>
// // // // // // // //         ? Map<String, dynamic>.from(payload['data'] as Map<String, dynamic>)
// // // // // // // //         : payload;

// // // // // // // //     _applyConfig(
// // // // // // // //       data['config'] is Map<String, dynamic>
// // // // // // // //           ? Map<String, dynamic>.from(data['config'] as Map<String, dynamic>)
// // // // // // // //           : payload,
// // // // // // // //     );

// // // // // // // //     progress = _toDouble(data['progress']).clamp(0, 1);
// // // // // // // //     timeRemainingSeconds = _toInt(data['timeRemainingSeconds']);
// // // // // // // //     adsRemaining = _toInt(data['adsRemaining']);
// // // // // // // //     tokenMined = _toBool(data['tokenMined']);
// // // // // // // //     requiresRestart = _toBool(data['requiresRestart']);

// // // // // // // //     final session = data['session'];
// // // // // // // //     if (session is Map<String, dynamic>) {
// // // // // // // //       sessionStatus = (session['status'] ?? sessionStatus).toString();
// // // // // // // //       adsWatched = _toInt(session['adsWatched']);
// // // // // // // //       boostActive = _toBool(session['boostActive']);
// // // // // // // //       hoursPerToken = _toDouble(session['hoursPerToken']);
// // // // // // // //       minedAmount = _toDouble(session['minedAmount']);
// // // // // // // //       adsCompletedForBoost = adsWatched;
// // // // // // // //     }

// // // // // // // //     if (boostActive || adsWatched >= 5) {
// // // // // // // //       _boostSubmitted = true;
// // // // // // // //     }

// // // // // // // //     _startPingTimer();
// // // // // // // //     _startLocalTicker();

// // // // // // // //     if ((tokenMined || requiresRestart) && !_isAutoRestarting) {
// // // // // // // //       lastMinedAt = DateTime.now();
// // // // // // // //       _isAutoRestarting = true;
// // // // // // // //       final restart = await MiningService.start();
// // // // // // // //       _isAutoRestarting = false;
// // // // // // // //       if (restart['success'] == true) {
// // // // // // // //         final restartedPayload = _extractDataMap(restart);
// // // // // // // //         final restartedData = restartedPayload['data'] is Map<String, dynamic>
// // // // // // // //             ? Map<String, dynamic>.from(
// // // // // // // //                 restartedPayload['data'] as Map<String, dynamic>,
// // // // // // // //               )
// // // // // // // //             : restartedPayload;
// // // // // // // //         progress = _toDouble(restartedData['progress']).clamp(0, 1);
// // // // // // // //         timeRemainingSeconds = _toInt(restartedData['timeRemainingSeconds']);
// // // // // // // //         adsRemaining = _toInt(restartedData['adsRemaining']);
// // // // // // // //         tokenMined = _toBool(restartedData['tokenMined']);
// // // // // // // //         requiresRestart = _toBool(restartedData['requiresRestart']);
// // // // // // // //         adsCompletedForBoost = adsWatched;
// // // // // // // //       }
// // // // // // // //     }

// // // // // // // //     _safeNotify();
// // // // // // // //   }

// // // // // // // //   Map<String, dynamic> _extractDataMap(Map<String, dynamic> response) {
// // // // // // // //     final payload = response['data'];
// // // // // // // //     if (payload is Map<String, dynamic>) {
// // // // // // // //       return Map<String, dynamic>.from(payload);
// // // // // // // //     }
// // // // // // // //     return <String, dynamic>{};
// // // // // // // //   }

// // // // // // // //   void _applyConfig(Map<String, dynamic> map) {
// // // // // // // //     if (map.isEmpty) return;

// // // // // // // //     baseHoursPerToken = _toInt(
// // // // // // // //       map['baseHoursPerToken'],
// // // // // // // //       fallback: baseHoursPerToken,
// // // // // // // //     );
// // // // // // // //     boostHoursPerToken = _toInt(
// // // // // // // //       map['boostHoursPerToken'],
// // // // // // // //       fallback: boostHoursPerToken,
// // // // // // // //     );
// // // // // // // //     adsPerCycle = _toInt(map['adsPerCycle'], fallback: adsPerCycle);
// // // // // // // //     boostAdsThreshold = _toInt(
// // // // // // // //       map['boostAdsThreshold'],
// // // // // // // //       fallback: boostAdsThreshold,
// // // // // // // //     );
// // // // // // // //     sessionIdleGraceSeconds = _toInt(
// // // // // // // //       map['sessionIdleGraceSeconds'],
// // // // // // // //       fallback: sessionIdleGraceSeconds,
// // // // // // // //     );
// // // // // // // //     isConfigActive = map['isActive'] is bool
// // // // // // // //         ? map['isActive'] as bool
// // // // // // // //         : isConfigActive;

// // // // // // // //     if (map['adsPerCycle'] != null) {
// // // // // // // //       adsPerCycle = _toInt(map['adsPerCycle'], fallback: adsPerCycle);
// // // // // // // //     }
// // // // // // // //   }

// // // // // // // //   Future<void> debugSimulateAdCompleted() async {
// // // // // // // //     if (!kDebugMode) return;
// // // // // // // //     final fakeResponse = <String, dynamic>{
// // // // // // // //       'success': true,
// // // // // // // //       'message': 'Debug ad completed',
// // // // // // // //       'data': {
// // // // // // // //         'adsWatched': adsWatched + 1,
// // // // // // // //         'adsRemaining': (adsRemaining - 1).clamp(0, adsPerCycle),
// // // // // // // //         'boostActive': adsWatched + 1 >= 5,
// // // // // // // //         'hoursPerToken': (adsWatched + 1 >= 5) ? 12 : 24,
// // // // // // // //         'session': {
// // // // // // // //           'status': sessionStatus,
// // // // // // // //           'adsWatched': adsWatched + 1,
// // // // // // // //           'boostActive': adsWatched + 1 >= 5,
// // // // // // // //           'hoursPerToken': (adsWatched + 1 >= 5) ? 12 : 24,
// // // // // // // //           'minedAmount': minedAmount,
// // // // // // // //         },
// // // // // // // //       },
// // // // // // // //     };

// // // // // // // //     await _handleVerifiedAdCompletion(fakeResponse, silent: false);
// // // // // // // //   }

// // // // // // // //   void _startPingTimer() {
// // // // // // // //     _pingTimer?.cancel();
// // // // // // // //     _pingTimer = Timer.periodic(const Duration(seconds: 45), (_) {
// // // // // // // //       ping();
// // // // // // // //     });
// // // // // // // //   }

// // // // // // // //   void _stopPingTimer() {
// // // // // // // //     _pingTimer?.cancel();
// // // // // // // //     _pingTimer = null;
// // // // // // // //   }

// // // // // // // //   void _startLocalTicker() {
// // // // // // // //     _localTickTimer?.cancel();
// // // // // // // //     _localTickTimer = Timer.periodic(const Duration(seconds: 1), (_) {
// // // // // // // //       if (timeRemainingSeconds <= 0) return;

// // // // // // // //       timeRemainingSeconds = (timeRemainingSeconds - 1).clamp(0, 1 << 30);
// // // // // // // //       final cycleSeconds = (hoursPerToken * 3600).round();
// // // // // // // //       if (cycleSeconds > 0) {
// // // // // // // //         progress = (1 - (timeRemainingSeconds / cycleSeconds)).clamp(0, 1);
// // // // // // // //       }
// // // // // // // //       _safeNotify();
// // // // // // // //     });
// // // // // // // //   }

// // // // // // // //   void _stopLocalTicker() {
// // // // // // // //     _localTickTimer?.cancel();
// // // // // // // //     _localTickTimer = null;
// // // // // // // //   }

// // // // // // // //   void _disposeRewardedAd() {
// // // // // // // //     _rewardedAd?.dispose();
// // // // // // // //     _rewardedAd = null;
// // // // // // // //     isRewardedAdReady = false;
// // // // // // // //   }

// // // // // // // //   String _generateUuidLikeId() {
// // // // // // // //     final random = Random();
// // // // // // // //     String block(int length) {
// // // // // // // //       const chars = '0123456789abcdef';
// // // // // // // //       return List<String>.generate(
// // // // // // // //         length,
// // // // // // // //         (_) => chars[random.nextInt(chars.length)],
// // // // // // // //       ).join();
// // // // // // // //     }

// // // // // // // //     return '${block(8)}-${block(4)}-${block(4)}-${block(4)}-${block(12)}';
// // // // // // // //   }

// // // // // // // //   int _toInt(dynamic value, {int fallback = 0}) {
// // // // // // // //     if (value is int) return value;
// // // // // // // //     if (value is num) return value.toInt();
// // // // // // // //     return int.tryParse(value?.toString() ?? '') ?? fallback;
// // // // // // // //   }

// // // // // // // //   double _toDouble(dynamic value, {double fallback = 0}) {
// // // // // // // //     if (value is double) return value;
// // // // // // // //     if (value is num) return value.toDouble();
// // // // // // // //     return double.tryParse(value?.toString() ?? '') ?? fallback;
// // // // // // // //   }

// // // // // // // //   bool _toBool(dynamic value) {
// // // // // // // //     if (value is bool) return value;
// // // // // // // //     final text = value?.toString().toLowerCase();
// // // // // // // //     return text == 'true' || text == '1';
// // // // // // // //   }

// // // // // // // //   String formatDuration() {
// // // // // // // //     final hours = timeRemainingSeconds ~/ 3600;
// // // // // // // //     final minutes = (timeRemainingSeconds % 3600) ~/ 60;
// // // // // // // //     final seconds = timeRemainingSeconds % 60;

// // // // // // // //     String two(int value) => value.toString().padLeft(2, '0');
// // // // // // // //     return '${two(hours)}:${two(minutes)}:${two(seconds)}';
// // // // // // // //   }

// // // // // // // //   @override
// // // // // // // //   void dispose() {
// // // // // // // //     _isDisposed = true;
// // // // // // // //     _stopPingTimer();
// // // // // // // //     _stopLocalTicker();
// // // // // // // //     _cancelAdRetryTimer();
// // // // // // // //     _disposeRewardedAd();
// // // // // // // //     super.dispose();
// // // // // // // //   }

// // // // // // // //   void _safeNotify() {
// // // // // // // //     if (_isDisposed) return;
// // // // // // // //     notifyListeners();
// // // // // // // //   }
// // // // // // // // }
// // // // // // // import 'dart:async';
// // // // // // // import 'dart:io';
// // // // // // // import 'dart:math';

// // // // // // // import 'package:apex_investment_project/services/api_client.dart';
// // // // // // // import 'package:apex_investment_project/services/mining_service.dart';
// // // // // // // import 'package:flutter/foundation.dart';
// // // // // // // import 'package:flutter/material.dart';
// // // // // // // import 'package:google_mobile_ads/google_mobile_ads.dart';

// // // // // // // class MiningViewModel extends ChangeNotifier {
// // // // // // //   // ── Ad Unit IDs ────────────────────────────────────────────────────────────
// // // // // // //   static const List<String> _productionRewardedAdUnitIds = [
// // // // // // //     'ca-app-pub-7142115583651872/9600992182',
// // // // // // //     'ca-app-pub-7142115583651872/1389924706',
// // // // // // //     'ca-app-pub-7142115583651872/1198353019',
// // // // // // //     'ca-app-pub-7142115583651872/7228197444',
// // // // // // //     'ca-app-pub-7142115583651872/4602034106',
// // // // // // //   ];
// // // // // // //   static const String _testRewardedAdUnitId =
// // // // // // //       'ca-app-pub-3940256099942544/5224354917';

// // // // // // //   // ── Always use production ads (even in debug/test builds) ─────────────────
// // // // // // //   static const bool _useProductionRewardedAdsInDebug = true;

// // // // // // //   // ── Ad rotation state ──────────────────────────────────────────────────────
// // // // // // //   String? _currentRewardedAdUnitId;
// // // // // // //   int _rewardedAdUnitIndex = 0;
// // // // // // //   final Map<String, int> _rewardedAdAttempts = <String, int>{};
// // // // // // //   static const int _maxAttemptsPerAdUnit = 3;
// // // // // // //   static const Duration _adRetryDelay = Duration(seconds: 30);

// // // // // // //   String get rewardedAdUnitId =>
// // // // // // //       _currentRewardedAdUnitId ?? _selectRewardedAdUnitId();

// // // // // // //   // ── Config (fetched from /api/mining/config) ───────────────────────────────
// // // // // // //   int baseHoursPerToken = 24;
// // // // // // //   int boostHoursPerToken = 12;
// // // // // // //   int adsPerCycle = 5;
// // // // // // //   int boostAdsThreshold = 5;
// // // // // // //   int sessionIdleGraceSeconds = 120;
// // // // // // //   bool isConfigActive = true;

// // // // // // //   // ── Mining state ───────────────────────────────────────────────────────────
// // // // // // //   double progress = 0;
// // // // // // //   int timeRemainingSeconds = 0;
// // // // // // //   int adsRemaining = 0;
// // // // // // //   bool tokenMined = false;
// // // // // // //   bool requiresRestart = false;

// // // // // // //   bool boostActive = false;
// // // // // // //   int adsWatched = 0;
// // // // // // //   int adsCompletedForBoost = 0;
// // // // // // //   double hoursPerToken = 24;
// // // // // // //   double minedAmount = 0;
// // // // // // //   String sessionStatus = 'idle';

// // // // // // //   // ── UI state ───────────────────────────────────────────────────────────────
// // // // // // //   bool isLoading = false;
// // // // // // //   bool isWatchingAd = false;
// // // // // // //   bool isRewardedAdLoading = false;
// // // // // // //   bool isRewardedAdReady = false;
// // // // // // //   String? errorMessage;

// // // // // // //   DateTime? lastMinedAt;

// // // // // // //   // ── Internal ───────────────────────────────────────────────────────────────
// // // // // // //   Timer? _pingTimer;
// // // // // // //   Timer? _localTickTimer;
// // // // // // //   Timer? _adRetryTimer;
// // // // // // //   RewardedAd? _rewardedAd;
// // // // // // //   bool _isInitialized = false;
// // // // // // //   bool _isDisposed = false;
// // // // // // //   bool _isAutoRestarting = false;
// // // // // // //   bool _isBoostRequestInFlight = false;
// // // // // // //   bool _boostSubmitted = false;

// // // // // // //   // Only set in dev/local testing — never set in production builds.
// // // // // // //   String? admobDevSecret;

// // // // // // //   // ── Computed ───────────────────────────────────────────────────────────────
// // // // // // //   bool get canWatchAd => adsRemaining > 0 && isRewardedAdReady && !isWatchingAd;

// // // // // // //   bool get canRetryAdLoad =>
// // // // // // //       adsRemaining > 0 &&
// // // // // // //       !isRewardedAdReady &&
// // // // // // //       !isRewardedAdLoading &&
// // // // // // //       !isWatchingAd;

// // // // // // //   List<String> get _activeRewardedAdUnitIds {
// // // // // // //     // Use production ad units always (flag set to true above).
// // // // // // //     // The test unit is kept as fallback only if the production list is somehow empty.
// // // // // // //     if (kDebugMode && !_useProductionRewardedAdsInDebug) {
// // // // // // //       return <String>[_testRewardedAdUnitId];
// // // // // // //     }
// // // // // // //     return List<String>.from(_productionRewardedAdUnitIds);
// // // // // // //   }

// // // // // // //   // ── Lifecycle ──────────────────────────────────────────────────────────────

// // // // // // //   Future<void> onScreenVisible() async {
// // // // // // //     _rewardedAdAttempts.clear();
// // // // // // //     _cancelAdRetryTimer();

// // // // // // //     if (!_isInitialized) {
// // // // // // //       _isInitialized = true;
// // // // // // //       await fetchConfig();
// // // // // // //       await startOrResumeMining();
// // // // // // //       await loadRewardedAd();
// // // // // // //       return;
// // // // // // //     }

// // // // // // //     await refreshStatus(silent: true);
// // // // // // //     _startPingTimer();
// // // // // // //     _startLocalTicker();

// // // // // // //     if (!isRewardedAdReady) {
// // // // // // //       await loadRewardedAd();
// // // // // // //     }
// // // // // // //   }

// // // // // // //   Future<void> onScreenHidden() async {
// // // // // // //     _stopPingTimer();
// // // // // // //     _stopLocalTicker();
// // // // // // //     _cancelAdRetryTimer();
// // // // // // //     _disposeRewardedAd();
// // // // // // //     await stopMining(silent: true);
// // // // // // //   }

// // // // // // //   Future<void> onAppLifecycleChanged(AppLifecycleState state) async {
// // // // // // //     if (state == AppLifecycleState.resumed) {
// // // // // // //       await refreshStatus(silent: true);
// // // // // // //       _startPingTimer();
// // // // // // //       _startLocalTicker();
// // // // // // //       if (!isRewardedAdReady && !isRewardedAdLoading) {
// // // // // // //         await loadRewardedAd();
// // // // // // //       }
// // // // // // //       return;
// // // // // // //     }

// // // // // // //     if (state == AppLifecycleState.inactive ||
// // // // // // //         state == AppLifecycleState.paused ||
// // // // // // //         state == AppLifecycleState.detached) {
// // // // // // //       _stopPingTimer();
// // // // // // //       _stopLocalTicker();
// // // // // // //       await stopMining(silent: true);
// // // // // // //     }
// // // // // // //   }

// // // // // // //   // ── API calls ──────────────────────────────────────────────────────────────

// // // // // // //   Future<void> fetchConfig({bool silent = false}) async {
// // // // // // //     if (!silent) {
// // // // // // //       isLoading = true;
// // // // // // //       errorMessage = null;
// // // // // // //       _safeNotify();
// // // // // // //     }

// // // // // // //     final response = await MiningService.fetchConfig();
// // // // // // //     if (response['success'] == true) {
// // // // // // //       final payload = _extractDataMap(response);
// // // // // // //       _applyConfig(payload);
// // // // // // //       if (!silent) {
// // // // // // //         isLoading = false;
// // // // // // //         _safeNotify();
// // // // // // //       }
// // // // // // //       return;
// // // // // // //     }

// // // // // // //     if (!silent) {
// // // // // // //       isLoading = false;
// // // // // // //       errorMessage = (response['message'] ?? 'Unable to fetch mining config')
// // // // // // //           .toString();
// // // // // // //       _safeNotify();
// // // // // // //     }
// // // // // // //   }

// // // // // // //   Future<void> startOrResumeMining({bool silent = false}) async {
// // // // // // //     if (!silent) {
// // // // // // //       isLoading = true;
// // // // // // //       errorMessage = null;
// // // // // // //       _safeNotify();
// // // // // // //     }

// // // // // // //     final response = await MiningService.start();
// // // // // // //     await _applyMiningResponse(response);

// // // // // // //     if (!silent) {
// // // // // // //       isLoading = false;
// // // // // // //       _safeNotify();
// // // // // // //     }
// // // // // // //   }

// // // // // // //   Future<void> refreshStatus({bool silent = false}) async {
// // // // // // //     final response = await MiningService.status();

// // // // // // //     // If status returns a null/inactive session, auto-restart mining
// // // // // // //     // instead of showing "mining not active" to the user.
// // // // // // //     if (response['success'] == true) {
// // // // // // //       final payload = response['data'];
// // // // // // //       if (payload is Map<String, dynamic>) {
// // // // // // //         final session = payload['session'];
// // // // // // //         final isNullSession = session == null;
// // // // // // //         final isInactiveSession =
// // // // // // //             session is Map<String, dynamic> &&
// // // // // // //             (session['status'] == 'ended' ||
// // // // // // //                 session['status'] == 'expired' ||
// // // // // // //                 session['status'] == 'idle');

// // // // // // //         if (isNullSession || isInactiveSession) {
// // // // // // //           await startOrResumeMining(silent: silent);
// // // // // // //           return;
// // // // // // //         }
// // // // // // //       }
// // // // // // //     }

// // // // // // //     await _applyMiningResponse(response, silent: silent);
// // // // // // //   }

// // // // // // //   Future<void> ping() async {
// // // // // // //     final response = await MiningService.ping();
// // // // // // //     await _applyMiningResponse(response, silent: true);
// // // // // // //   }

// // // // // // //   Future<void> stopMining({bool silent = false}) async {
// // // // // // //     final response = await MiningService.stop();
// // // // // // //     if (response['success'] == true) {
// // // // // // //       tokenMined = false;
// // // // // // //       if (!silent) _safeNotify();
// // // // // // //       return;
// // // // // // //     }

// // // // // // //     if (!silent) {
// // // // // // //       errorMessage = (response['message'] ?? 'Unable to stop mining')
// // // // // // //           .toString();
// // // // // // //       _safeNotify();
// // // // // // //     }
// // // // // // //   }

// // // // // // //   // ── Ad handling ────────────────────────────────────────────────────────────

// // // // // // //   Future<void> watchRewardedAd() async {
// // // // // // //     if (!canWatchAd) {
// // // // // // //       if (!isRewardedAdReady) await loadRewardedAd();
// // // // // // //       return;
// // // // // // //     }

// // // // // // //     final ad = _rewardedAd;
// // // // // // //     if (ad == null) {
// // // // // // //       await loadRewardedAd();
// // // // // // //       return;
// // // // // // //     }

// // // // // // //     final userId = await ApiClient.getUserId();
// // // // // // //     final rewardId = _generateUuidLikeId();

// // // // // // //     ad.setServerSideOptions(
// // // // // // //       ServerSideVerificationOptions(userId: userId, customData: rewardId),
// // // // // // //     );

// // // // // // //     final dismissCompleter = Completer<void>();
// // // // // // //     bool earnedReward = false;

// // // // // // //     isWatchingAd = true;
// // // // // // //     errorMessage = null;
// // // // // // //     _safeNotify();

// // // // // // //     ad.fullScreenContentCallback = FullScreenContentCallback(
// // // // // // //       onAdDismissedFullScreenContent: (ad) {
// // // // // // //         ad.dispose();
// // // // // // //         _rewardedAd = null;
// // // // // // //         isRewardedAdReady = false;
// // // // // // //         _advanceRewardedAdUnit('ad dismissed');
// // // // // // //         if (!dismissCompleter.isCompleted) dismissCompleter.complete();
// // // // // // //         loadRewardedAd();
// // // // // // //       },
// // // // // // //       onAdFailedToShowFullScreenContent: (ad, error) {
// // // // // // //         ad.dispose();
// // // // // // //         _rewardedAd = null;
// // // // // // //         isRewardedAdReady = false;
// // // // // // //         errorMessage = 'Failed to show ad. Please try again.';
// // // // // // //         _advanceRewardedAdUnit('ad failed to show (${error.code})');
// // // // // // //         if (!dismissCompleter.isCompleted) dismissCompleter.complete();
// // // // // // //         loadRewardedAd();
// // // // // // //       },
// // // // // // //     );

// // // // // // //     await ad.show(
// // // // // // //       onUserEarnedReward: (ad, reward) async {
// // // // // // //         earnedReward = true;
// // // // // // //         final amount = reward.amount.toString();
// // // // // // //         final type = reward.type.isEmpty ? 'coin' : reward.type;
// // // // // // //         await _reportAdWatchedWithRetry(rewardId, amount, type);
// // // // // // //       },
// // // // // // //     );

// // // // // // //     await dismissCompleter.future;

// // // // // // //     isWatchingAd = false;
// // // // // // //     if (!earnedReward) {
// // // // // // //       errorMessage = 'Ad closed before reward was granted.';
// // // // // // //     }
// // // // // // //     _safeNotify();
// // // // // // //   }

// // // // // // //   Future<void> loadRewardedAd({bool resetAttempts = false}) async {
// // // // // // //     if (!Platform.isAndroid) {
// // // // // // //       errorMessage = 'Rewarded ads are only supported on Android.';
// // // // // // //       _safeNotify();
// // // // // // //       return;
// // // // // // //     }

// // // // // // //     if (isRewardedAdLoading) return;

// // // // // // //     _cancelAdRetryTimer();
// // // // // // //     if (resetAttempts) _rewardedAdAttempts.clear();

// // // // // // //     isRewardedAdLoading = true;
// // // // // // //     errorMessage = null;
// // // // // // //     _safeNotify();

// // // // // // //     final adUnitIds = _activeRewardedAdUnitIds;

// // // // // // //     if (adUnitIds.isEmpty) {
// // // // // // //       isRewardedAdLoading = false;
// // // // // // //       errorMessage = 'No rewarded ad units configured.';
// // // // // // //       _logMining('No rewarded ad units configured.');
// // // // // // //       _safeNotify();
// // // // // // //       return;
// // // // // // //     }

// // // // // // //     final startIndex = _rewardedAdUnitIndex % adUnitIds.length;

// // // // // // //     for (var offset = 0; offset < adUnitIds.length; offset++) {
// // // // // // //       final adUnitId = adUnitIds[(startIndex + offset) % adUnitIds.length];
// // // // // // //       final attempts = _rewardedAdAttempts[adUnitId] ?? 0;

// // // // // // //       if (attempts >= _maxAttemptsPerAdUnit) {
// // // // // // //         _logMining('Skipping ad unit after $attempts attempts: $adUnitId');
// // // // // // //         continue;
// // // // // // //       }

// // // // // // //       _logMining(
// // // // // // //         'Loading rewarded ad from unit '
// // // // // // //         '${adUnitIds.indexOf(adUnitId) + 1}/${adUnitIds.length}: '
// // // // // // //         '$adUnitId (attempt ${attempts + 1}/$_maxAttemptsPerAdUnit)',
// // // // // // //       );

// // // // // // //       final loaded = await _tryLoadRewardedAd(adUnitId);
// // // // // // //       if (loaded) {
// // // // // // //         _rewardedAdAttempts[adUnitId] = 0;
// // // // // // //         _currentRewardedAdUnitId = adUnitId;
// // // // // // //         _logMining('Rewarded ad loaded successfully from: $adUnitId');
// // // // // // //         return;
// // // // // // //       }

// // // // // // //       _rewardedAdAttempts[adUnitId] = attempts + 1;
// // // // // // //       _advanceRewardedAdUnit('load failed for $adUnitId');
// // // // // // //     }

// // // // // // //     isRewardedAdLoading = false;
// // // // // // //     isRewardedAdReady = false;
// // // // // // //     _logMining('All rewarded ad units failed to load.');
// // // // // // //     errorMessage =
// // // // // // //         'All rewarded ad units failed to load. Tap to retry or wait a moment.';
// // // // // // //     _scheduleAdRetry();
// // // // // // //     _safeNotify();
// // // // // // //   }

// // // // // // //   Future<bool> _tryLoadRewardedAd(String adUnitId) async {
// // // // // // //     final completer = Completer<bool>();
// // // // // // //     _currentRewardedAdUnitId = adUnitId;

// // // // // // //     await RewardedAd.load(
// // // // // // //       adUnitId: adUnitId,
// // // // // // //       request: const AdRequest(),
// // // // // // //       rewardedAdLoadCallback: RewardedAdLoadCallback(
// // // // // // //         onAdLoaded: (ad) {
// // // // // // //           _rewardedAd = ad;
// // // // // // //           isRewardedAdReady = true;
// // // // // // //           isRewardedAdLoading = false;
// // // // // // //           _safeNotify();
// // // // // // //           if (!completer.isCompleted) completer.complete(true);
// // // // // // //         },
// // // // // // //         onAdFailedToLoad: (error) {
// // // // // // //           _rewardedAd = null;
// // // // // // //           isRewardedAdReady = false;
// // // // // // //           errorMessage =
// // // // // // //               'Rewarded ad failed to load (${error.code}): ${error.message}';
// // // // // // //           _logMining(
// // // // // // //             'Load failed for $adUnitId — code ${error.code}: ${error.message}',
// // // // // // //           );
// // // // // // //           _safeNotify();
// // // // // // //           if (!completer.isCompleted) completer.complete(false);
// // // // // // //         },
// // // // // // //       ),
// // // // // // //     );

// // // // // // //     return completer.future;
// // // // // // //   }

// // // // // // //   Future<void> _reportAdWatchedWithRetry(
// // // // // // //     String rewardId,
// // // // // // //     String rewardAmount,
// // // // // // //     String rewardType,
// // // // // // //   ) async {
// // // // // // //     Map<String, dynamic> lastResponse = const <String, dynamic>{};

// // // // // // //     final userId = await ApiClient.getUserId() ?? '';
// // // // // // //     final timestamp = DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000;

// // // // // // //     for (int attempt = 0; attempt < 3; attempt++) {
// // // // // // //       // 1) SSV verification
// // // // // // //       final ssvResp = await MiningService.sendAdmobSsv(
// // // // // // //         adUnitId: rewardedAdUnitId,
// // // // // // //         rewardAmount: rewardAmount,
// // // // // // //         rewardType: rewardType,
// // // // // // //         userId: userId,
// // // // // // //         timestamp: timestamp,
// // // // // // //         secret: admobDevSecret, // null in production
// // // // // // //       );

// // // // // // //       lastResponse = ssvResp;
// // // // // // //       final ssvMessage = (ssvResp['message'] ?? '').toString().toLowerCase();
// // // // // // //       final ssvCode = (ssvResp['statusCode'] as int?) ?? 0;

// // // // // // //       if (ssvMessage == 'ok') {
// // // // // // //         // 2) Finalize reward
// // // // // // //         final adResp = await MiningService.adWatched(
// // // // // // //           rewardId: rewardId,
// // // // // // //           adUnitId: rewardedAdUnitId,
// // // // // // //           adNetwork: 'admob',
// // // // // // //         );

// // // // // // //         lastResponse = adResp;
// // // // // // //         if (adResp['success'] == true) {
// // // // // // //           await _handleVerifiedAdCompletion(adResp, silent: true);
// // // // // // //           return;
// // // // // // //         }

// // // // // // //         final code = (adResp['statusCode'] as int?) ?? 0;
// // // // // // //         final msg = (adResp['message'] ?? '').toString().toLowerCase();
// // // // // // //         final shouldRetry =
// // // // // // //             code == 404 ||
// // // // // // //             code == 409 ||
// // // // // // //             msg.contains('not arrived') ||
// // // // // // //             msg.contains('ssv');
// // // // // // //         if (!shouldRetry || attempt == 2) break;
// // // // // // //         await Future.delayed(Duration(seconds: attempt + 2));
// // // // // // //         continue;
// // // // // // //       }

// // // // // // //       final shouldRetrySsv =
// // // // // // //           ssvCode == 404 ||
// // // // // // //           ssvCode == 409 ||
// // // // // // //           ssvMessage.contains('ssv') ||
// // // // // // //           ssvMessage.contains('not arrived') ||
// // // // // // //           ssvMessage.contains('not verified');
// // // // // // //       if (!shouldRetrySsv || attempt == 2) break;
// // // // // // //       await Future.delayed(Duration(seconds: attempt + 2));
// // // // // // //     }

// // // // // // //     errorMessage = (lastResponse['message'] ?? 'Unable to verify ad reward.')
// // // // // // //         .toString();
// // // // // // //     _safeNotify();
// // // // // // //   }

// // // // // // //   Future<void> _handleVerifiedAdCompletion(
// // // // // // //     Map<String, dynamic> response, {
// // // // // // //     bool silent = false,
// // // // // // //   }) async {
// // // // // // //     final previousAdsWatched = adsWatched;
// // // // // // //     if (response['success'] == true) {
// // // // // // //       await refreshStatus(silent: true);
// // // // // // //     } else {
// // // // // // //       await _applyMiningResponse(response, silent: silent);
// // // // // // //     }

// // // // // // //     if (adsWatched > previousAdsWatched) {
// // // // // // //       adsCompletedForBoost = adsWatched;
// // // // // // //       await _maybeSendBoostRequest(silent: silent);
// // // // // // //     }
// // // // // // //   }

// // // // // // //   Future<void> _maybeSendBoostRequest({bool silent = false}) async {
// // // // // // //     if (_boostSubmitted || _isBoostRequestInFlight) return;
// // // // // // //     if (adsCompletedForBoost < boostAdsThreshold) return;

// // // // // // //     _isBoostRequestInFlight = true;
// // // // // // //     _safeNotify();

// // // // // // //     final userId = await ApiClient.getUserId() ?? '';
// // // // // // //     final response = await MiningService.boost(
// // // // // // //       userId: userId,
// // // // // // //       adsCompleted: adsCompletedForBoost,
// // // // // // //       boostActive: true,
// // // // // // //       rewardType: 'coin',
// // // // // // //       tokenMultiplier: 2,
// // // // // // //     );

// // // // // // //     _isBoostRequestInFlight = false;

// // // // // // //     if (response['success'] == true) {
// // // // // // //       _boostSubmitted = true;
// // // // // // //       final payload = _extractDataMap(response);
// // // // // // //       final data = payload['data'] is Map<String, dynamic>
// // // // // // //           ? Map<String, dynamic>.from(payload['data'] as Map<String, dynamic>)
// // // // // // //           : payload;

// // // // // // //       boostActive = true;
// // // // // // //       hoursPerToken = _toDouble(data['hoursPerToken'], fallback: 12);
// // // // // // //       if (data['adsCompleted'] != null) {
// // // // // // //         adsCompletedForBoost = _toInt(data['adsCompleted']);
// // // // // // //       }
// // // // // // //       if (data['adsRemaining'] != null) {
// // // // // // //         adsRemaining = _toInt(data['adsRemaining']);
// // // // // // //       }
// // // // // // //       if (!silent) errorMessage = null;
// // // // // // //       _safeNotify();
// // // // // // //       return;
// // // // // // //     }

// // // // // // //     if (!silent) {
// // // // // // //       errorMessage = (response['message'] ?? 'Unable to apply boost')
// // // // // // //           .toString();
// // // // // // //       _safeNotify();
// // // // // // //     }
// // // // // // //   }

// // // // // // //   // ── Internal helpers ───────────────────────────────────────────────────────

// // // // // // //   String _selectRewardedAdUnitId() {
// // // // // // //     final units = _activeRewardedAdUnitIds;
// // // // // // //     if (units.isEmpty) return _testRewardedAdUnitId;
// // // // // // //     return units[_rewardedAdUnitIndex % units.length];
// // // // // // //   }

// // // // // // //   void _advanceRewardedAdUnit(String reason) {
// // // // // // //     final units = _activeRewardedAdUnitIds;
// // // // // // //     if (units.isEmpty) return;
// // // // // // //     _rewardedAdUnitIndex = (_rewardedAdUnitIndex + 1) % units.length;
// // // // // // //     final nextUnit = units[_rewardedAdUnitIndex];
// // // // // // //     _logMining('Switching to next rewarded ad unit after $reason: $nextUnit');
// // // // // // //   }

// // // // // // //   void _scheduleAdRetry() {
// // // // // // //     _adRetryTimer?.cancel();
// // // // // // //     _adRetryTimer = Timer(_adRetryDelay, () {
// // // // // // //       if (_isDisposed || isRewardedAdReady || isRewardedAdLoading) return;
// // // // // // //       _logMining('Retrying rewarded ad load after delay.');
// // // // // // //       _rewardedAdAttempts.clear();
// // // // // // //       loadRewardedAd();
// // // // // // //     });
// // // // // // //   }

// // // // // // //   void _cancelAdRetryTimer() {
// // // // // // //     _adRetryTimer?.cancel();
// // // // // // //     _adRetryTimer = null;
// // // // // // //   }

// // // // // // //   void _logMining(String message) {
// // // // // // //     debugPrint('[MiningViewModel] $message');
// // // // // // //   }

// // // // // // //   Future<void> _applyMiningResponse(
// // // // // // //     Map<String, dynamic> response, {
// // // // // // //     bool silent = false,
// // // // // // //   }) async {
// // // // // // //     if (response['success'] != true) {
// // // // // // //       if (!silent) {
// // // // // // //         errorMessage = (response['message'] ?? 'Mining request failed')
// // // // // // //             .toString();
// // // // // // //         _safeNotify();
// // // // // // //       }
// // // // // // //       return;
// // // // // // //     }

// // // // // // //     final payload = _extractDataMap(response);
// // // // // // //     final data = payload['data'] is Map<String, dynamic>
// // // // // // //         ? Map<String, dynamic>.from(payload['data'] as Map<String, dynamic>)
// // // // // // //         : payload;

// // // // // // //     _applyConfig(
// // // // // // //       data['config'] is Map<String, dynamic>
// // // // // // //           ? Map<String, dynamic>.from(data['config'] as Map<String, dynamic>)
// // // // // // //           : payload,
// // // // // // //     );

// // // // // // //     progress = _toDouble(data['progress']).clamp(0, 1);
// // // // // // //     timeRemainingSeconds = _toInt(data['timeRemainingSeconds']);
// // // // // // //     // Only overwrite adsRemaining from server if the field is actually present,
// // // // // // //     // so a null-session response doesn't reset the count to 0.
// // // // // // //     if (data.containsKey('adsRemaining')) {
// // // // // // //       adsRemaining = _toInt(data['adsRemaining']);
// // // // // // //     }
// // // // // // //     tokenMined = _toBool(data['tokenMined']);
// // // // // // //     requiresRestart = _toBool(data['requiresRestart']);

// // // // // // //     final session = data['session'];
// // // // // // //     if (session is Map<String, dynamic>) {
// // // // // // //       sessionStatus = (session['status'] ?? sessionStatus).toString();
// // // // // // //       // Only update adsWatched from session if the value is present and
// // // // // // //       // greater-or-equal to what we already know, so a stale/null session
// // // // // // //       // doesn't erase locally tracked progress.
// // // // // // //       final serverAdsWatched = _toInt(session['adsWatched']);
// // // // // // //       if (serverAdsWatched >= adsWatched) adsWatched = serverAdsWatched;
// // // // // // //       boostActive = _toBool(session['boostActive']);
// // // // // // //       hoursPerToken = _toDouble(
// // // // // // //         session['hoursPerToken'],
// // // // // // //         fallback: hoursPerToken > 0 ? hoursPerToken : 24,
// // // // // // //       );
// // // // // // //       minedAmount = _toDouble(session['minedAmount']);
// // // // // // //       adsCompletedForBoost = adsWatched;
// // // // // // //     }

// // // // // // //     if (boostActive || adsWatched >= boostAdsThreshold) {
// // // // // // //       _boostSubmitted = true;
// // // // // // //     }

// // // // // // //     _startPingTimer();
// // // // // // //     _startLocalTicker();

// // // // // // //     if ((tokenMined || requiresRestart) && !_isAutoRestarting) {
// // // // // // //       lastMinedAt = DateTime.now();
// // // // // // //       _isAutoRestarting = true;

// // // // // // //       final restart = await MiningService.start();
// // // // // // //       _isAutoRestarting = false;

// // // // // // //       if (restart['success'] == true) {
// // // // // // //         final restartedPayload = _extractDataMap(restart);
// // // // // // //         final restartedData = restartedPayload['data'] is Map<String, dynamic>
// // // // // // //             ? Map<String, dynamic>.from(
// // // // // // //                 restartedPayload['data'] as Map<String, dynamic>,
// // // // // // //               )
// // // // // // //             : restartedPayload;

// // // // // // //         progress = _toDouble(restartedData['progress']).clamp(0, 1);
// // // // // // //         timeRemainingSeconds = _toInt(restartedData['timeRemainingSeconds']);
// // // // // // //         adsRemaining = _toInt(restartedData['adsRemaining']);
// // // // // // //         tokenMined = _toBool(restartedData['tokenMined']);
// // // // // // //         requiresRestart = _toBool(restartedData['requiresRestart']);

// // // // // // //         // Reset boost tracking for the new cycle
// // // // // // //         _boostSubmitted = false;
// // // // // // //         adsCompletedForBoost = 0;
// // // // // // //       }
// // // // // // //     }

// // // // // // //     _safeNotify();
// // // // // // //   }

// // // // // // //   Map<String, dynamic> _extractDataMap(Map<String, dynamic> response) {
// // // // // // //     final payload = response['data'];
// // // // // // //     if (payload is Map<String, dynamic>) {
// // // // // // //       return Map<String, dynamic>.from(payload);
// // // // // // //     }
// // // // // // //     return <String, dynamic>{};
// // // // // // //   }

// // // // // // //   void _applyConfig(Map<String, dynamic> map) {
// // // // // // //     if (map.isEmpty) return;
// // // // // // //     baseHoursPerToken = _toInt(
// // // // // // //       map['baseHoursPerToken'],
// // // // // // //       fallback: baseHoursPerToken,
// // // // // // //     );
// // // // // // //     boostHoursPerToken = _toInt(
// // // // // // //       map['boostHoursPerToken'],
// // // // // // //       fallback: boostHoursPerToken,
// // // // // // //     );
// // // // // // //     adsPerCycle = _toInt(map['adsPerCycle'], fallback: adsPerCycle);
// // // // // // //     boostAdsThreshold = _toInt(
// // // // // // //       map['boostAdsThreshold'],
// // // // // // //       fallback: boostAdsThreshold,
// // // // // // //     );
// // // // // // //     sessionIdleGraceSeconds = _toInt(
// // // // // // //       map['sessionIdleGraceSeconds'],
// // // // // // //       fallback: sessionIdleGraceSeconds,
// // // // // // //     );
// // // // // // //     isConfigActive = map['isActive'] is bool
// // // // // // //         ? map['isActive'] as bool
// // // // // // //         : isConfigActive;
// // // // // // //   }

// // // // // // //   // ── Debug helpers (no-ops in release) ─────────────────────────────────────

// // // // // // //   Future<void> debugSimulateAdCompleted() async {
// // // // // // //     if (!kDebugMode) return;
// // // // // // //     final fakeResponse = <String, dynamic>{
// // // // // // //       'success': true,
// // // // // // //       'message': 'Debug ad completed',
// // // // // // //       'data': {
// // // // // // //         'adsWatched': adsWatched + 1,
// // // // // // //         'adsRemaining': (adsRemaining - 1).clamp(0, adsPerCycle),
// // // // // // //         'boostActive': adsWatched + 1 >= boostAdsThreshold,
// // // // // // //         'hoursPerToken': (adsWatched + 1 >= boostAdsThreshold) ? 12 : 24,
// // // // // // //         'session': {
// // // // // // //           'status': sessionStatus,
// // // // // // //           'adsWatched': adsWatched + 1,
// // // // // // //           'boostActive': adsWatched + 1 >= boostAdsThreshold,
// // // // // // //           'hoursPerToken': (adsWatched + 1 >= boostAdsThreshold) ? 12 : 24,
// // // // // // //           'minedAmount': minedAmount,
// // // // // // //         },
// // // // // // //       },
// // // // // // //     };
// // // // // // //     await _handleVerifiedAdCompletion(fakeResponse, silent: false);
// // // // // // //   }

// // // // // // //   // ── Timers ─────────────────────────────────────────────────────────────────

// // // // // // //   void _startPingTimer() {
// // // // // // //     _pingTimer?.cancel();
// // // // // // //     _pingTimer = Timer.periodic(const Duration(seconds: 45), (_) => ping());
// // // // // // //   }

// // // // // // //   void _stopPingTimer() {
// // // // // // //     _pingTimer?.cancel();
// // // // // // //     _pingTimer = null;
// // // // // // //   }

// // // // // // //   void _startLocalTicker() {
// // // // // // //     _localTickTimer?.cancel();
// // // // // // //     _localTickTimer = Timer.periodic(const Duration(seconds: 1), (_) {
// // // // // // //       if (timeRemainingSeconds <= 0) return;
// // // // // // //       timeRemainingSeconds = (timeRemainingSeconds - 1).clamp(0, 1 << 30);
// // // // // // //       final cycleSeconds = (hoursPerToken * 3600).round();
// // // // // // //       if (cycleSeconds > 0) {
// // // // // // //         progress = (1 - (timeRemainingSeconds / cycleSeconds)).clamp(0, 1);
// // // // // // //       }
// // // // // // //       _safeNotify();
// // // // // // //     });
// // // // // // //   }

// // // // // // //   void _stopLocalTicker() {
// // // // // // //     _localTickTimer?.cancel();
// // // // // // //     _localTickTimer = null;
// // // // // // //   }

// // // // // // //   void _disposeRewardedAd() {
// // // // // // //     _rewardedAd?.dispose();
// // // // // // //     _rewardedAd = null;
// // // // // // //     isRewardedAdReady = false;
// // // // // // //   }

// // // // // // //   // ── Utilities ──────────────────────────────────────────────────────────────

// // // // // // //   String _generateUuidLikeId() {
// // // // // // //     final random = Random();
// // // // // // //     String block(int length) {
// // // // // // //       const chars = '0123456789abcdef';
// // // // // // //       return List<String>.generate(
// // // // // // //         length,
// // // // // // //         (_) => chars[random.nextInt(chars.length)],
// // // // // // //       ).join();
// // // // // // //     }

// // // // // // //     return '${block(8)}-${block(4)}-${block(4)}-${block(4)}-${block(12)}';
// // // // // // //   }

// // // // // // //   int _toInt(dynamic value, {int fallback = 0}) {
// // // // // // //     if (value is int) return value;
// // // // // // //     if (value is num) return value.toInt();
// // // // // // //     return int.tryParse(value?.toString() ?? '') ?? fallback;
// // // // // // //   }

// // // // // // //   double _toDouble(dynamic value, {double fallback = 0}) {
// // // // // // //     if (value is double) return value;
// // // // // // //     if (value is num) return value.toDouble();
// // // // // // //     return double.tryParse(value?.toString() ?? '') ?? fallback;
// // // // // // //   }

// // // // // // //   bool _toBool(dynamic value) {
// // // // // // //     if (value is bool) return value;
// // // // // // //     final text = value?.toString().toLowerCase();
// // // // // // //     return text == 'true' || text == '1';
// // // // // // //   }

// // // // // // //   String formatDuration() {
// // // // // // //     final hours = timeRemainingSeconds ~/ 3600;
// // // // // // //     final minutes = (timeRemainingSeconds % 3600) ~/ 60;
// // // // // // //     final seconds = timeRemainingSeconds % 60;
// // // // // // //     String two(int v) => v.toString().padLeft(2, '0');
// // // // // // //     return '${two(hours)}:${two(minutes)}:${two(seconds)}';
// // // // // // //   }

// // // // // // //   @override
// // // // // // //   void dispose() {
// // // // // // //     _isDisposed = true;
// // // // // // //     _stopPingTimer();
// // // // // // //     _stopLocalTicker();
// // // // // // //     _cancelAdRetryTimer();
// // // // // // //     _disposeRewardedAd();
// // // // // // //     super.dispose();
// // // // // // //   }

// // // // // // //   void _safeNotify() {
// // // // // // //     if (_isDisposed) return;
// // // // // // //     notifyListeners();
// // // // // // //   }
// // // // // // // // }
// // // // // // // import 'dart:async';
// // // // // // // import 'dart:io';
// // // // // // // import 'dart:math';

// // // // // // // import 'package:apex_investment_project/services/api_client.dart';
// // // // // // // import 'package:apex_investment_project/services/mining_service.dart';
// // // // // // // import 'package:flutter/foundation.dart';
// // // // // // // import 'package:flutter/material.dart';
// // // // // // // import 'package:google_mobile_ads/google_mobile_ads.dart';

// // // // // // // class MiningViewModel extends ChangeNotifier {
// // // // // // //   // ── Ad Unit IDs ────────────────────────────────────────────────────────────
// // // // // // //   static const List<String> _productionRewardedAdUnitIds = [
// // // // // // //     'ca-app-pub-7142115583651872/9600992182',
// // // // // // //     'ca-app-pub-7142115583651872/1389924706',
// // // // // // //     'ca-app-pub-7142115583651872/1198353019',
// // // // // // //     'ca-app-pub-7142115583651872/7228197444',
// // // // // // //     'ca-app-pub-7142115583651872/4602034106',
// // // // // // //   ];
// // // // // // //   static const String _testRewardedAdUnitId =
// // // // // // //       'ca-app-pub-3940256099942544/5224354917';

// // // // // // //   // ── Always use production ads (even in debug/test builds) ─────────────────
// // // // // // //   static const bool _useProductionRewardedAdsInDebug = true;

// // // // // // //   // ── Ad rotation state ──────────────────────────────────────────────────────
// // // // // // //   String? _currentRewardedAdUnitId;
// // // // // // //   int _rewardedAdUnitIndex = 0;
// // // // // // //   final Map<String, int> _rewardedAdAttempts = <String, int>{};
// // // // // // //   static const int _maxAttemptsPerAdUnit = 3;
// // // // // // //   static const Duration _adRetryDelay = Duration(seconds: 30);

// // // // // // //   String get rewardedAdUnitId =>
// // // // // // //       _currentRewardedAdUnitId ?? _selectRewardedAdUnitId();

// // // // // // //   // ── Config (fetched from /api/mining/config) ───────────────────────────────
// // // // // // //   int baseHoursPerToken = 24;
// // // // // // //   int boostHoursPerToken = 12;
// // // // // // //   int adsPerCycle = 5;
// // // // // // //   int boostAdsThreshold = 5;
// // // // // // //   int sessionIdleGraceSeconds = 120;
// // // // // // //   bool isConfigActive = true;

// // // // // // //   // ── Mining state ───────────────────────────────────────────────────────────
// // // // // // //   double progress = 0;
// // // // // // //   int timeRemainingSeconds = 0;
// // // // // // //   int adsRemaining = 0;
// // // // // // //   bool tokenMined = false;
// // // // // // //   bool requiresRestart = false;

// // // // // // //   bool boostActive = false;
// // // // // // //   int adsWatched = 0;
// // // // // // //   int adsCompletedForBoost = 0;
// // // // // // //   double hoursPerToken = 24;
// // // // // // //   double minedAmount = 0;
// // // // // // //   String sessionStatus = 'idle';

// // // // // // //   // ── UI state ───────────────────────────────────────────────────────────────
// // // // // // //   bool isLoading = false;
// // // // // // //   bool isWatchingAd = false;
// // // // // // //   bool isRewardedAdLoading = false;
// // // // // // //   bool isRewardedAdReady = false;
// // // // // // //   String? errorMessage;

// // // // // // //   DateTime? lastMinedAt;

// // // // // // //   // ── Internal ───────────────────────────────────────────────────────────────
// // // // // // //   Timer? _pingTimer;
// // // // // // //   Timer? _localTickTimer;
// // // // // // //   Timer? _adRetryTimer;
// // // // // // //   RewardedAd? _rewardedAd;
// // // // // // //   bool _isInitialized = false;
// // // // // // //   bool _isDisposed = false;
// // // // // // //   bool _isAutoRestarting = false;
// // // // // // //   bool _isBoostRequestInFlight = false;
// // // // // // //   bool _boostSubmitted = false;

// // // // // // //   // Only set in dev/local testing — never set in production builds.
// // // // // // //   String? admobDevSecret;

// // // // // // //   // ── Computed ───────────────────────────────────────────────────────────────
// // // // // // //   bool get canWatchAd => adsRemaining > 0 && isRewardedAdReady && !isWatchingAd;

// // // // // // //   bool get canRetryAdLoad =>
// // // // // // //       adsRemaining > 0 &&
// // // // // // //       !isRewardedAdReady &&
// // // // // // //       !isRewardedAdLoading &&
// // // // // // //       !isWatchingAd;

// // // // // // //   List<String> get _activeRewardedAdUnitIds {
// // // // // // //     // Use production ad units always (flag set to true above).
// // // // // // //     // The test unit is kept as fallback only if the production list is somehow empty.
// // // // // // //     if (kDebugMode && !_useProductionRewardedAdsInDebug) {
// // // // // // //       return <String>[_testRewardedAdUnitId];
// // // // // // //     }
// // // // // // //     return List<String>.from(_productionRewardedAdUnitIds);
// // // // // // //   }

// // // // // // //   // ── Lifecycle ──────────────────────────────────────────────────────────────

// // // // // // //   Future<void> onScreenVisible() async {
// // // // // // //     _rewardedAdAttempts.clear();
// // // // // // //     _cancelAdRetryTimer();

// // // // // // //     if (!_isInitialized) {
// // // // // // //       _isInitialized = true;
// // // // // // //       await fetchConfig();
// // // // // // //       await startOrResumeMining();
// // // // // // //       await loadRewardedAd();
// // // // // // //       return;
// // // // // // //     }

// // // // // // //     await refreshStatus(silent: true);
// // // // // // //     _startPingTimer();
// // // // // // //     _startLocalTicker();

// // // // // // //     if (!isRewardedAdReady) {
// // // // // // //       await loadRewardedAd();
// // // // // // //     }
// // // // // // //   }

// // // // // // //   Future<void> onScreenHidden() async {
// // // // // // //     _stopPingTimer();
// // // // // // //     _stopLocalTicker();
// // // // // // //     _cancelAdRetryTimer();
// // // // // // //     _disposeRewardedAd();
// // // // // // //     await stopMining(silent: true);
// // // // // // //   }

// // // // // // //   Future<void> onAppLifecycleChanged(AppLifecycleState state) async {
// // // // // // //     if (state == AppLifecycleState.resumed) {
// // // // // // //       await refreshStatus(silent: true);
// // // // // // //       _startPingTimer();
// // // // // // //       _startLocalTicker();
// // // // // // //       if (!isRewardedAdReady && !isRewardedAdLoading) {
// // // // // // //         await loadRewardedAd();
// // // // // // //       }
// // // // // // //       return;
// // // // // // //     }

// // // // // // //     if (state == AppLifecycleState.inactive ||
// // // // // // //         state == AppLifecycleState.paused ||
// // // // // // //         state == AppLifecycleState.detached) {
// // // // // // //       _stopPingTimer();
// // // // // // //       _stopLocalTicker();
// // // // // // //       await stopMining(silent: true);
// // // // // // //     }
// // // // // // //   }

// // // // // // //   // ── API calls ──────────────────────────────────────────────────────────────

// // // // // // //   Future<void> fetchConfig({bool silent = false}) async {
// // // // // // //     if (!silent) {
// // // // // // //       isLoading = true;
// // // // // // //       errorMessage = null;
// // // // // // //       _safeNotify();
// // // // // // //     }

// // // // // // //     final response = await MiningService.fetchConfig();
// // // // // // //     if (response['success'] == true) {
// // // // // // //       final payload = _extractDataMap(response);
// // // // // // //       _applyConfig(payload);
// // // // // // //       if (!silent) {
// // // // // // //         isLoading = false;
// // // // // // //         _safeNotify();
// // // // // // //       }
// // // // // // //       return;
// // // // // // //     }

// // // // // // //     if (!silent) {
// // // // // // //       isLoading = false;
// // // // // // //       errorMessage = (response['message'] ?? 'Unable to fetch mining config')
// // // // // // //           .toString();
// // // // // // //       _safeNotify();
// // // // // // //     }
// // // // // // //   }

// // // // // // //   Future<void> startOrResumeMining({bool silent = false}) async {
// // // // // // //     if (!silent) {
// // // // // // //       isLoading = true;
// // // // // // //       errorMessage = null;
// // // // // // //       _safeNotify();
// // // // // // //     }

// // // // // // //     final response = await MiningService.start();
// // // // // // //     await _applyMiningResponse(response);

// // // // // // //     if (!silent) {
// // // // // // //       isLoading = false;
// // // // // // //       _safeNotify();
// // // // // // //     }
// // // // // // //   }

// // // // // // //   Future<void> refreshStatus({bool silent = false}) async {
// // // // // // //     if (!silent) {
// // // // // // //       isLoading = true;
// // // // // // //       errorMessage = null;
// // // // // // //       _safeNotify();
// // // // // // //     }

// // // // // // //     final response = await MiningService.status();

// // // // // // //     // If session is null/inactive, auto-restart instead of showing error.
// // // // // // //     if (response['success'] == true) {
// // // // // // //       final payload = response['data'];
// // // // // // //       if (payload is Map<String, dynamic>) {
// // // // // // //         final session = payload['session'];
// // // // // // //         final isNullSession = session == null;
// // // // // // //         final isInactiveSession =
// // // // // // //             session is Map<String, dynamic> &&
// // // // // // //             (session['status'] == 'ended' ||
// // // // // // //                 session['status'] == 'expired' ||
// // // // // // //                 session['status'] == 'idle');

// // // // // // //         if (isNullSession || isInactiveSession) {
// // // // // // //           if (!silent) {
// // // // // // //             isLoading = false;
// // // // // // //             _safeNotify();
// // // // // // //           }
// // // // // // //           await startOrResumeMining(silent: silent);
// // // // // // //           return;
// // // // // // //         }
// // // // // // //       }
// // // // // // //     }

// // // // // // //     if (!silent) {
// // // // // // //       isLoading = false;
// // // // // // //       _safeNotify();
// // // // // // //     }

// // // // // // //     await _applyMiningResponse(response, silent: silent);
// // // // // // //   }

// // // // // // //   Future<void> ping() async {
// // // // // // //     final response = await MiningService.ping();
// // // // // // //     await _applyMiningResponse(response, silent: true);
// // // // // // //   }

// // // // // // //   Future<void> stopMining({bool silent = false}) async {
// // // // // // //     if (!silent) {
// // // // // // //       isLoading = true;
// // // // // // //       errorMessage = null;
// // // // // // //       _safeNotify();
// // // // // // //     }

// // // // // // //     final response = await MiningService.stop();

// // // // // // //     if (!silent) isLoading = false;

// // // // // // //     if (response['success'] == true) {
// // // // // // //       sessionStatus = 'ended';
// // // // // // //       tokenMined = false;
// // // // // // //       _stopPingTimer();
// // // // // // //       _stopLocalTicker();
// // // // // // //       if (!silent) _safeNotify();
// // // // // // //       return;
// // // // // // //     }

// // // // // // //     // Stop failed — still update UI so user isn't stuck
// // // // // // //     if (!silent) {
// // // // // // //       errorMessage = (response['message'] ?? 'Unable to stop mining')
// // // // // // //           .toString();
// // // // // // //       _safeNotify();
// // // // // // //     }
// // // // // // //   }

// // // // // // //   // ── Ad handling ────────────────────────────────────────────────────────────

// // // // // // //   Future<void> watchRewardedAd() async {
// // // // // // //     if (!canWatchAd) {
// // // // // // //       if (!isRewardedAdReady) await loadRewardedAd();
// // // // // // //       return;
// // // // // // //     }

// // // // // // //     final ad = _rewardedAd;
// // // // // // //     if (ad == null) {
// // // // // // //       await loadRewardedAd();
// // // // // // //       return;
// // // // // // //     }

// // // // // // //     final userId = await ApiClient.getUserId();
// // // // // // //     final rewardId = _generateUuidLikeId();

// // // // // // //     ad.setServerSideOptions(
// // // // // // //       ServerSideVerificationOptions(userId: userId, customData: rewardId),
// // // // // // //     );

// // // // // // //     final dismissCompleter = Completer<void>();
// // // // // // //     bool earnedReward = false;

// // // // // // //     isWatchingAd = true;
// // // // // // //     errorMessage = null;
// // // // // // //     _safeNotify();

// // // // // // //     ad.fullScreenContentCallback = FullScreenContentCallback(
// // // // // // //       onAdDismissedFullScreenContent: (ad) {
// // // // // // //         ad.dispose();
// // // // // // //         _rewardedAd = null;
// // // // // // //         isRewardedAdReady = false;
// // // // // // //         _advanceRewardedAdUnit('ad dismissed');
// // // // // // //         if (!dismissCompleter.isCompleted) dismissCompleter.complete();
// // // // // // //         loadRewardedAd();
// // // // // // //       },
// // // // // // //       onAdFailedToShowFullScreenContent: (ad, error) {
// // // // // // //         ad.dispose();
// // // // // // //         _rewardedAd = null;
// // // // // // //         isRewardedAdReady = false;
// // // // // // //         errorMessage = 'Failed to show ad. Please try again.';
// // // // // // //         _advanceRewardedAdUnit('ad failed to show (${error.code})');
// // // // // // //         if (!dismissCompleter.isCompleted) dismissCompleter.complete();
// // // // // // //         loadRewardedAd();
// // // // // // //       },
// // // // // // //     );

// // // // // // //     await ad.show(
// // // // // // //       onUserEarnedReward: (ad, reward) async {
// // // // // // //         earnedReward = true;
// // // // // // //         final amount = reward.amount.toString();
// // // // // // //         final type = reward.type.isEmpty ? 'coin' : reward.type;
// // // // // // //         await _reportAdWatchedWithRetry(rewardId, amount, type);
// // // // // // //       },
// // // // // // //     );

// // // // // // //     await dismissCompleter.future;

// // // // // // //     isWatchingAd = false;
// // // // // // //     if (!earnedReward) {
// // // // // // //       errorMessage = 'Ad closed before reward was granted.';
// // // // // // //     }
// // // // // // //     _safeNotify();
// // // // // // //   }

// // // // // // //   Future<void> loadRewardedAd({bool resetAttempts = false}) async {
// // // // // // //     if (!Platform.isAndroid) {
// // // // // // //       errorMessage = 'Rewarded ads are only supported on Android.';
// // // // // // //       _safeNotify();
// // // // // // //       return;
// // // // // // //     }

// // // // // // //     if (isRewardedAdLoading) return;

// // // // // // //     _cancelAdRetryTimer();
// // // // // // //     if (resetAttempts) _rewardedAdAttempts.clear();

// // // // // // //     isRewardedAdLoading = true;
// // // // // // //     errorMessage = null;
// // // // // // //     _safeNotify();

// // // // // // //     final adUnitIds = _activeRewardedAdUnitIds;

// // // // // // //     if (adUnitIds.isEmpty) {
// // // // // // //       isRewardedAdLoading = false;
// // // // // // //       errorMessage = 'No rewarded ad units configured.';
// // // // // // //       _logMining('No rewarded ad units configured.');
// // // // // // //       _safeNotify();
// // // // // // //       return;
// // // // // // //     }

// // // // // // //     final startIndex = _rewardedAdUnitIndex % adUnitIds.length;

// // // // // // //     for (var offset = 0; offset < adUnitIds.length; offset++) {
// // // // // // //       final adUnitId = adUnitIds[(startIndex + offset) % adUnitIds.length];
// // // // // // //       final attempts = _rewardedAdAttempts[adUnitId] ?? 0;

// // // // // // //       if (attempts >= _maxAttemptsPerAdUnit) {
// // // // // // //         _logMining('Skipping ad unit after $attempts attempts: $adUnitId');
// // // // // // //         continue;
// // // // // // //       }

// // // // // // //       _logMining(
// // // // // // //         'Loading rewarded ad from unit '
// // // // // // //         '${adUnitIds.indexOf(adUnitId) + 1}/${adUnitIds.length}: '
// // // // // // //         '$adUnitId (attempt ${attempts + 1}/$_maxAttemptsPerAdUnit)',
// // // // // // //       );

// // // // // // //       final loaded = await _tryLoadRewardedAd(adUnitId);
// // // // // // //       if (loaded) {
// // // // // // //         _rewardedAdAttempts[adUnitId] = 0;
// // // // // // //         _currentRewardedAdUnitId = adUnitId;
// // // // // // //         _logMining('Rewarded ad loaded successfully from: $adUnitId');
// // // // // // //         return;
// // // // // // //       }

// // // // // // //       _rewardedAdAttempts[adUnitId] = attempts + 1;
// // // // // // //       _advanceRewardedAdUnit('load failed for $adUnitId');
// // // // // // //     }

// // // // // // //     isRewardedAdLoading = false;
// // // // // // //     isRewardedAdReady = false;
// // // // // // //     _logMining('All rewarded ad units failed to load.');
// // // // // // //     errorMessage =
// // // // // // //         'All rewarded ad units failed to load. Tap to retry or wait a moment.';
// // // // // // //     _scheduleAdRetry();
// // // // // // //     _safeNotify();
// // // // // // //   }

// // // // // // //   Future<bool> _tryLoadRewardedAd(String adUnitId) async {
// // // // // // //     final completer = Completer<bool>();
// // // // // // //     _currentRewardedAdUnitId = adUnitId;

// // // // // // //     await RewardedAd.load(
// // // // // // //       adUnitId: adUnitId,
// // // // // // //       request: const AdRequest(),
// // // // // // //       rewardedAdLoadCallback: RewardedAdLoadCallback(
// // // // // // //         onAdLoaded: (ad) {
// // // // // // //           _rewardedAd = ad;
// // // // // // //           isRewardedAdReady = true;
// // // // // // //           isRewardedAdLoading = false;
// // // // // // //           _safeNotify();
// // // // // // //           if (!completer.isCompleted) completer.complete(true);
// // // // // // //         },
// // // // // // //         onAdFailedToLoad: (error) {
// // // // // // //           _rewardedAd = null;
// // // // // // //           isRewardedAdReady = false;
// // // // // // //           errorMessage =
// // // // // // //               'Rewarded ad failed to load (${error.code}): ${error.message}';
// // // // // // //           _logMining(
// // // // // // //             'Load failed for $adUnitId — code ${error.code}: ${error.message}',
// // // // // // //           );
// // // // // // //           _safeNotify();
// // // // // // //           if (!completer.isCompleted) completer.complete(false);
// // // // // // //         },
// // // // // // //       ),
// // // // // // //     );

// // // // // // //     return completer.future;
// // // // // // //   }

// // // // // // //   Future<void> _reportAdWatchedWithRetry(
// // // // // // //     String rewardId,
// // // // // // //     String rewardAmount,
// // // // // // //     String rewardType,
// // // // // // //   ) async {
// // // // // // //     Map<String, dynamic> lastResponse = const <String, dynamic>{};

// // // // // // //     final userId = await ApiClient.getUserId() ?? '';
// // // // // // //     final timestamp = DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000;

// // // // // // //     for (int attempt = 0; attempt < 3; attempt++) {
// // // // // // //       // 1) SSV verification
// // // // // // //       final ssvResp = await MiningService.sendAdmobSsv(
// // // // // // //         adUnitId: rewardedAdUnitId,
// // // // // // //         rewardAmount: rewardAmount,
// // // // // // //         rewardType: rewardType,
// // // // // // //         userId: userId,
// // // // // // //         timestamp: timestamp,
// // // // // // //         secret: admobDevSecret, // null in production
// // // // // // //       );

// // // // // // //       lastResponse = ssvResp;
// // // // // // //       final ssvMessage = (ssvResp['message'] ?? '').toString().toLowerCase();
// // // // // // //       final ssvCode = (ssvResp['statusCode'] as int?) ?? 0;

// // // // // // //       if (ssvMessage == 'ok') {
// // // // // // //         // 2) Finalize reward
// // // // // // //         final adResp = await MiningService.adWatched(
// // // // // // //           rewardId: rewardId,
// // // // // // //           adUnitId: rewardedAdUnitId,
// // // // // // //           adNetwork: 'admob',
// // // // // // //         );

// // // // // // //         lastResponse = adResp;
// // // // // // //         if (adResp['success'] == true) {
// // // // // // //           await _handleVerifiedAdCompletion(adResp, silent: true);
// // // // // // //           return;
// // // // // // //         }

// // // // // // //         final code = (adResp['statusCode'] as int?) ?? 0;
// // // // // // //         final msg = (adResp['message'] ?? '').toString().toLowerCase();
// // // // // // //         final shouldRetry =
// // // // // // //             code == 404 ||
// // // // // // //             code == 409 ||
// // // // // // //             msg.contains('not arrived') ||
// // // // // // //             msg.contains('ssv');
// // // // // // //         if (!shouldRetry || attempt == 2) break;
// // // // // // //         await Future.delayed(Duration(seconds: attempt + 2));
// // // // // // //         continue;
// // // // // // //       }

// // // // // // //       final shouldRetrySsv =
// // // // // // //           ssvCode == 404 ||
// // // // // // //           ssvCode == 409 ||
// // // // // // //           ssvMessage.contains('ssv') ||
// // // // // // //           ssvMessage.contains('not arrived') ||
// // // // // // //           ssvMessage.contains('not verified');
// // // // // // //       if (!shouldRetrySsv || attempt == 2) break;
// // // // // // //       await Future.delayed(Duration(seconds: attempt + 2));
// // // // // // //     }

// // // // // // //     errorMessage = (lastResponse['message'] ?? 'Unable to verify ad reward.')
// // // // // // //         .toString();
// // // // // // //     _safeNotify();
// // // // // // //   }

// // // // // // //   Future<void> _handleVerifiedAdCompletion(
// // // // // // //     Map<String, dynamic> response, {
// // // // // // //     bool silent = false,
// // // // // // //   }) async {
// // // // // // //     final previousAdsWatched = adsWatched;
// // // // // // //     if (response['success'] == true) {
// // // // // // //       await refreshStatus(silent: true);
// // // // // // //     } else {
// // // // // // //       await _applyMiningResponse(response, silent: silent);
// // // // // // //     }

// // // // // // //     if (adsWatched > previousAdsWatched) {
// // // // // // //       adsCompletedForBoost = adsWatched;
// // // // // // //       await _maybeSendBoostRequest(silent: silent);
// // // // // // //     }
// // // // // // //   }

// // // // // // //   Future<void> _maybeSendBoostRequest({bool silent = false}) async {
// // // // // // //     if (_boostSubmitted || _isBoostRequestInFlight) return;
// // // // // // //     if (adsCompletedForBoost < boostAdsThreshold) return;

// // // // // // //     _isBoostRequestInFlight = true;
// // // // // // //     _safeNotify();

// // // // // // //     final userId = await ApiClient.getUserId() ?? '';
// // // // // // //     final response = await MiningService.boost(
// // // // // // //       userId: userId,
// // // // // // //       adsCompleted: adsCompletedForBoost,
// // // // // // //       boostActive: true,
// // // // // // //       rewardType: 'coin',
// // // // // // //       tokenMultiplier: 2,
// // // // // // //     );

// // // // // // //     _isBoostRequestInFlight = false;

// // // // // // //     if (response['success'] == true) {
// // // // // // //       _boostSubmitted = true;
// // // // // // //       final payload = _extractDataMap(response);
// // // // // // //       final data = payload['data'] is Map<String, dynamic>
// // // // // // //           ? Map<String, dynamic>.from(payload['data'] as Map<String, dynamic>)
// // // // // // //           : payload;

// // // // // // //       boostActive = true;
// // // // // // //       hoursPerToken = _toDouble(data['hoursPerToken'], fallback: 12);
// // // // // // //       if (data['adsCompleted'] != null) {
// // // // // // //         adsCompletedForBoost = _toInt(data['adsCompleted']);
// // // // // // //       }
// // // // // // //       if (data['adsRemaining'] != null) {
// // // // // // //         adsRemaining = _toInt(data['adsRemaining']);
// // // // // // //       }
// // // // // // //       if (!silent) errorMessage = null;
// // // // // // //       _safeNotify();
// // // // // // //       return;
// // // // // // //     }

// // // // // // //     if (!silent) {
// // // // // // //       errorMessage = (response['message'] ?? 'Unable to apply boost')
// // // // // // //           .toString();
// // // // // // //       _safeNotify();
// // // // // // //     }
// // // // // // //   }

// // // // // // //   // ── Internal helpers ───────────────────────────────────────────────────────

// // // // // // //   String _selectRewardedAdUnitId() {
// // // // // // //     final units = _activeRewardedAdUnitIds;
// // // // // // //     if (units.isEmpty) return _testRewardedAdUnitId;
// // // // // // //     return units[_rewardedAdUnitIndex % units.length];
// // // // // // //   }

// // // // // // //   void _advanceRewardedAdUnit(String reason) {
// // // // // // //     final units = _activeRewardedAdUnitIds;
// // // // // // //     if (units.isEmpty) return;
// // // // // // //     _rewardedAdUnitIndex = (_rewardedAdUnitIndex + 1) % units.length;
// // // // // // //     final nextUnit = units[_rewardedAdUnitIndex];
// // // // // // //     _logMining('Switching to next rewarded ad unit after $reason: $nextUnit');
// // // // // // //   }

// // // // // // //   void _scheduleAdRetry() {
// // // // // // //     _adRetryTimer?.cancel();
// // // // // // //     _adRetryTimer = Timer(_adRetryDelay, () {
// // // // // // //       if (_isDisposed || isRewardedAdReady || isRewardedAdLoading) return;
// // // // // // //       _logMining('Retrying rewarded ad load after delay.');
// // // // // // //       _rewardedAdAttempts.clear();
// // // // // // //       loadRewardedAd();
// // // // // // //     });
// // // // // // //   }

// // // // // // //   void _cancelAdRetryTimer() {
// // // // // // //     _adRetryTimer?.cancel();
// // // // // // //     _adRetryTimer = null;
// // // // // // //   }

// // // // // // //   void _logMining(String message) {
// // // // // // //     debugPrint('[MiningViewModel] $message');
// // // // // // //   }

// // // // // // //   Future<void> _applyMiningResponse(
// // // // // // //     Map<String, dynamic> response, {
// // // // // // //     bool silent = false,
// // // // // // //   }) async {
// // // // // // //     if (response['success'] != true) {
// // // // // // //       if (!silent) {
// // // // // // //         errorMessage = (response['message'] ?? 'Mining request failed')
// // // // // // //             .toString();
// // // // // // //         _safeNotify();
// // // // // // //       }
// // // // // // //       return;
// // // // // // //     }

// // // // // // //     final payload = _extractDataMap(response);
// // // // // // //     final data = payload['data'] is Map<String, dynamic>
// // // // // // //         ? Map<String, dynamic>.from(payload['data'] as Map<String, dynamic>)
// // // // // // //         : payload;

// // // // // // //     _applyConfig(
// // // // // // //       data['config'] is Map<String, dynamic>
// // // // // // //           ? Map<String, dynamic>.from(data['config'] as Map<String, dynamic>)
// // // // // // //           : payload,
// // // // // // //     );

// // // // // // //     progress = _toDouble(data['progress']).clamp(0, 1);
// // // // // // //     timeRemainingSeconds = _toInt(data['timeRemainingSeconds']);
// // // // // // //     // Only overwrite adsRemaining from server if the field is actually present,
// // // // // // //     // so a null-session response doesn't reset the count to 0.
// // // // // // //     if (data.containsKey('adsRemaining')) {
// // // // // // //       adsRemaining = _toInt(data['adsRemaining']);
// // // // // // //     }
// // // // // // //     tokenMined = _toBool(data['tokenMined']);
// // // // // // //     requiresRestart = _toBool(data['requiresRestart']);

// // // // // // //     final session = data['session'];
// // // // // // //     if (session is Map<String, dynamic>) {
// // // // // // //       sessionStatus = (session['status'] ?? sessionStatus).toString();
// // // // // // //       // Only update adsWatched from session if the value is present and
// // // // // // //       // greater-or-equal to what we already know, so a stale/null session
// // // // // // //       // doesn't erase locally tracked progress.
// // // // // // //       final serverAdsWatched = _toInt(session['adsWatched']);
// // // // // // //       if (serverAdsWatched >= adsWatched) adsWatched = serverAdsWatched;
// // // // // // //       boostActive = _toBool(session['boostActive']);
// // // // // // //       hoursPerToken = _toDouble(
// // // // // // //         session['hoursPerToken'],
// // // // // // //         fallback: hoursPerToken > 0 ? hoursPerToken : 24,
// // // // // // //       );
// // // // // // //       minedAmount = _toDouble(session['minedAmount']);
// // // // // // //       adsCompletedForBoost = adsWatched;
// // // // // // //     }

// // // // // // //     if (boostActive || adsWatched >= boostAdsThreshold) {
// // // // // // //       _boostSubmitted = true;
// // // // // // //     }

// // // // // // //     _startPingTimer();
// // // // // // //     _startLocalTicker();

// // // // // // //     if ((tokenMined || requiresRestart) && !_isAutoRestarting) {
// // // // // // //       lastMinedAt = DateTime.now();
// // // // // // //       _isAutoRestarting = true;

// // // // // // //       final restart = await MiningService.start();
// // // // // // //       _isAutoRestarting = false;

// // // // // // //       if (restart['success'] == true) {
// // // // // // //         final restartedPayload = _extractDataMap(restart);
// // // // // // //         final restartedData = restartedPayload['data'] is Map<String, dynamic>
// // // // // // //             ? Map<String, dynamic>.from(
// // // // // // //                 restartedPayload['data'] as Map<String, dynamic>,
// // // // // // //               )
// // // // // // //             : restartedPayload;

// // // // // // //         progress = _toDouble(restartedData['progress']).clamp(0, 1);
// // // // // // //         timeRemainingSeconds = _toInt(restartedData['timeRemainingSeconds']);
// // // // // // //         adsRemaining = _toInt(restartedData['adsRemaining']);
// // // // // // //         tokenMined = _toBool(restartedData['tokenMined']);
// // // // // // //         requiresRestart = _toBool(restartedData['requiresRestart']);

// // // // // // //         // Reset boost tracking for the new cycle
// // // // // // //         _boostSubmitted = false;
// // // // // // //         adsCompletedForBoost = 0;
// // // // // // //       }
// // // // // // //     }

// // // // // // //     _safeNotify();
// // // // // // //   }

// // // // // // //   Map<String, dynamic> _extractDataMap(Map<String, dynamic> response) {
// // // // // // //     final payload = response['data'];
// // // // // // //     if (payload is Map<String, dynamic>) {
// // // // // // //       return Map<String, dynamic>.from(payload);
// // // // // // //     }
// // // // // // //     return <String, dynamic>{};
// // // // // // //   }

// // // // // // //   void _applyConfig(Map<String, dynamic> map) {
// // // // // // //     if (map.isEmpty) return;
// // // // // // //     baseHoursPerToken = _toInt(
// // // // // // //       map['baseHoursPerToken'],
// // // // // // //       fallback: baseHoursPerToken,
// // // // // // //     );
// // // // // // //     boostHoursPerToken = _toInt(
// // // // // // //       map['boostHoursPerToken'],
// // // // // // //       fallback: boostHoursPerToken,
// // // // // // //     );
// // // // // // //     adsPerCycle = _toInt(map['adsPerCycle'], fallback: adsPerCycle);
// // // // // // //     boostAdsThreshold = _toInt(
// // // // // // //       map['boostAdsThreshold'],
// // // // // // //       fallback: boostAdsThreshold,
// // // // // // //     );
// // // // // // //     sessionIdleGraceSeconds = _toInt(
// // // // // // //       map['sessionIdleGraceSeconds'],
// // // // // // //       fallback: sessionIdleGraceSeconds,
// // // // // // //     );
// // // // // // //     isConfigActive = map['isActive'] is bool
// // // // // // //         ? map['isActive'] as bool
// // // // // // //         : isConfigActive;
// // // // // // //   }

// // // // // // //   // ── Debug helpers (no-ops in release) ─────────────────────────────────────

// // // // // // //   Future<void> debugSimulateAdCompleted() async {
// // // // // // //     if (!kDebugMode) return;
// // // // // // //     final fakeResponse = <String, dynamic>{
// // // // // // //       'success': true,
// // // // // // //       'message': 'Debug ad completed',
// // // // // // //       'data': {
// // // // // // //         'adsWatched': adsWatched + 1,
// // // // // // //         'adsRemaining': (adsRemaining - 1).clamp(0, adsPerCycle),
// // // // // // //         'boostActive': adsWatched + 1 >= boostAdsThreshold,
// // // // // // //         'hoursPerToken': (adsWatched + 1 >= boostAdsThreshold) ? 12 : 24,
// // // // // // //         'session': {
// // // // // // //           'status': sessionStatus,
// // // // // // //           'adsWatched': adsWatched + 1,
// // // // // // //           'boostActive': adsWatched + 1 >= boostAdsThreshold,
// // // // // // //           'hoursPerToken': (adsWatched + 1 >= boostAdsThreshold) ? 12 : 24,
// // // // // // //           'minedAmount': minedAmount,
// // // // // // //         },
// // // // // // //       },
// // // // // // //     };
// // // // // // //     await _handleVerifiedAdCompletion(fakeResponse, silent: false);
// // // // // // //   }

// // // // // // //   // ── Timers ─────────────────────────────────────────────────────────────────

// // // // // // //   void _startPingTimer() {
// // // // // // //     _pingTimer?.cancel();
// // // // // // //     _pingTimer = Timer.periodic(const Duration(seconds: 45), (_) => ping());
// // // // // // //   }

// // // // // // //   void _stopPingTimer() {
// // // // // // //     _pingTimer?.cancel();
// // // // // // //     _pingTimer = null;
// // // // // // //   }

// // // // // // //   void _startLocalTicker() {
// // // // // // //     _localTickTimer?.cancel();
// // // // // // //     _localTickTimer = Timer.periodic(const Duration(seconds: 1), (_) {
// // // // // // //       if (timeRemainingSeconds <= 0) return;
// // // // // // //       timeRemainingSeconds = (timeRemainingSeconds - 1).clamp(0, 1 << 30);
// // // // // // //       final cycleSeconds = (hoursPerToken * 3600).round();
// // // // // // //       if (cycleSeconds > 0) {
// // // // // // //         progress = (1 - (timeRemainingSeconds / cycleSeconds)).clamp(0, 1);
// // // // // // //       }
// // // // // // //       _safeNotify();
// // // // // // //     });
// // // // // // //   }

// // // // // // //   void _stopLocalTicker() {
// // // // // // //     _localTickTimer?.cancel();
// // // // // // //     _localTickTimer = null;
// // // // // // //   }

// // // // // // //   void _disposeRewardedAd() {
// // // // // // //     _rewardedAd?.dispose();
// // // // // // //     _rewardedAd = null;
// // // // // // //     isRewardedAdReady = false;
// // // // // // //   }

// // // // // // //   // ── Utilities ──────────────────────────────────────────────────────────────

// // // // // // //   String _generateUuidLikeId() {
// // // // // // //     final random = Random();
// // // // // // //     String block(int length) {
// // // // // // //       const chars = '0123456789abcdef';
// // // // // // //       return List<String>.generate(
// // // // // // //         length,
// // // // // // //         (_) => chars[random.nextInt(chars.length)],
// // // // // // //       ).join();
// // // // // // //     }

// // // // // // //     return '${block(8)}-${block(4)}-${block(4)}-${block(4)}-${block(12)}';
// // // // // // //   }

// // // // // // //   int _toInt(dynamic value, {int fallback = 0}) {
// // // // // // //     if (value is int) return value;
// // // // // // //     if (value is num) return value.toInt();
// // // // // // //     return int.tryParse(value?.toString() ?? '') ?? fallback;
// // // // // // //   }

// // // // // // //   double _toDouble(dynamic value, {double fallback = 0}) {
// // // // // // //     if (value is double) return value;
// // // // // // //     if (value is num) return value.toDouble();
// // // // // // //     return double.tryParse(value?.toString() ?? '') ?? fallback;
// // // // // // //   }

// // // // // // //   bool _toBool(dynamic value) {
// // // // // // //     if (value is bool) return value;
// // // // // // //     final text = value?.toString().toLowerCase();
// // // // // // //     return text == 'true' || text == '1';
// // // // // // //   }

// // // // // // //   String formatDuration() {
// // // // // // //     final hours = timeRemainingSeconds ~/ 3600;
// // // // // // //     final minutes = (timeRemainingSeconds % 3600) ~/ 60;
// // // // // // //     final seconds = timeRemainingSeconds % 60;
// // // // // // //     String two(int v) => v.toString().padLeft(2, '0');
// // // // // // //     return '${two(hours)}:${two(minutes)}:${two(seconds)}';
// // // // // // //   }

// // // // // // //   @override
// // // // // // //   void dispose() {
// // // // // // //     _isDisposed = true;
// // // // // // //     _stopPingTimer();
// // // // // // //     _stopLocalTicker();
// // // // // // //     _cancelAdRetryTimer();
// // // // // // //     _disposeRewardedAd();
// // // // // // //     super.dispose();
// // // // // // //   }

// // // // // // //   void _safeNotify() {
// // // // // // //     if (_isDisposed) return;
// // // // // // //     notifyListeners();
// // // // // // //   }
// // // // // // // }
// // // // // // import 'dart:async';
// // // // // // import 'dart:io';
// // // // // // import 'dart:math';

// // // // // // import 'package:apex_investment_project/services/api_client.dart';
// // // // // // import 'package:apex_investment_project/services/mining_service.dart';
// // // // // // import 'package:flutter/foundation.dart';
// // // // // // import 'package:flutter/material.dart';
// // // // // // import 'package:google_mobile_ads/google_mobile_ads.dart';

// // // // // // class MiningViewModel extends ChangeNotifier {
// // // // // //   // ── Ad Unit IDs ────────────────────────────────────────────────────────────
// // // // // //   static const List<String> _productionRewardedAdUnitIds = [
// // // // // //     'ca-app-pub-7142115583651872/9600992182',
// // // // // //     'ca-app-pub-7142115583651872/1389924706',
// // // // // //     'ca-app-pub-7142115583651872/1198353019',
// // // // // //     'ca-app-pub-7142115583651872/7228197444',
// // // // // //     'ca-app-pub-7142115583651872/4602034106',
// // // // // //   ];
// // // // // //   static const String _testRewardedAdUnitId =
// // // // // //       'ca-app-pub-3940256099942544/5224354917';

// // // // // //   // ── Always use production ads (even in debug/test builds) ─────────────────
// // // // // //   static const bool _useProductionRewardedAdsInDebug = true;

// // // // // //   // ── Ad rotation state ──────────────────────────────────────────────────────
// // // // // //   String? _currentRewardedAdUnitId;
// // // // // //   int _rewardedAdUnitIndex = 0;
// // // // // //   final Map<String, int> _rewardedAdAttempts = <String, int>{};
// // // // // //   static const int _maxAttemptsPerAdUnit = 3;
// // // // // //   // Exponential backoff: 60s → 2min → 5min → 10min after repeated no-fill
// // // // // //   static const List<Duration> _adRetryBackoff = [
// // // // // //     Duration(seconds: 60),
// // // // // //     Duration(minutes: 2),
// // // // // //     Duration(minutes: 5),
// // // // // //     Duration(minutes: 10),
// // // // // //   ];
// // // // // //   int _adRetryCount = 0;

// // // // // //   String get rewardedAdUnitId =>
// // // // // //       _currentRewardedAdUnitId ?? _selectRewardedAdUnitId();

// // // // // //   // ── Config (fetched from /api/mining/config) ───────────────────────────────
// // // // // //   int baseHoursPerToken = 24;
// // // // // //   int boostHoursPerToken = 12;
// // // // // //   int adsPerCycle = 5;
// // // // // //   int boostAdsThreshold = 5;
// // // // // //   int sessionIdleGraceSeconds = 120;
// // // // // //   bool isConfigActive = true;

// // // // // //   // ── Mining state ───────────────────────────────────────────────────────────
// // // // // //   double progress = 0;
// // // // // //   int timeRemainingSeconds = 0;
// // // // // //   int adsRemaining = 0;
// // // // // //   bool tokenMined = false;
// // // // // //   bool requiresRestart = false;

// // // // // //   bool boostActive = false;
// // // // // //   int adsWatched = 0;
// // // // // //   int adsCompletedForBoost = 0;
// // // // // //   double hoursPerToken = 24;
// // // // // //   double minedAmount = 0;
// // // // // //   String sessionStatus = 'idle';

// // // // // //   // ── UI state ───────────────────────────────────────────────────────────────
// // // // // //   bool isLoading = false;
// // // // // //   bool isWatchingAd = false;
// // // // // //   bool isRewardedAdLoading = false;
// // // // // //   bool isRewardedAdReady = false;
// // // // // //   String? errorMessage;

// // // // // //   DateTime? lastMinedAt;

// // // // // //   // ── Internal ───────────────────────────────────────────────────────────────
// // // // // //   Timer? _pingTimer;
// // // // // //   Timer? _localTickTimer;
// // // // // //   Timer? _adRetryTimer;
// // // // // //   RewardedAd? _rewardedAd;
// // // // // //   bool _isInitialized = false;
// // // // // //   bool _isDisposed = false;
// // // // // //   bool _isAutoRestarting = false;
// // // // // //   bool _isBoostRequestInFlight = false;
// // // // // //   bool _boostSubmitted = false;

// // // // // //   // Only set in dev/local testing — never set in production builds.
// // // // // //   String? admobDevSecret;

// // // // // //   // ── Computed ───────────────────────────────────────────────────────────────
// // // // // //   bool get canWatchAd => adsRemaining > 0 && isRewardedAdReady && !isWatchingAd;

// // // // // //   bool get canRetryAdLoad =>
// // // // // //       adsRemaining > 0 &&
// // // // // //       !isRewardedAdReady &&
// // // // // //       !isRewardedAdLoading &&
// // // // // //       !isWatchingAd;

// // // // // //   List<String> get _activeRewardedAdUnitIds {
// // // // // //     // Use production ad units always (flag set to true above).
// // // // // //     // The test unit is kept as fallback only if the production list is somehow empty.
// // // // // //     if (kDebugMode && !_useProductionRewardedAdsInDebug) {
// // // // // //       return <String>[_testRewardedAdUnitId];
// // // // // //     }
// // // // // //     return List<String>.from(_productionRewardedAdUnitIds);
// // // // // //   }

// // // // // //   // ── Lifecycle ──────────────────────────────────────────────────────────────

// // // // // //   Future<void> onScreenVisible() async {
// // // // // //     _rewardedAdAttempts.clear();
// // // // // //     _cancelAdRetryTimer();

// // // // // //     if (!_isInitialized) {
// // // // // //       _isInitialized = true;
// // // // // //       await fetchConfig();
// // // // // //       await startOrResumeMining();
// // // // // //       await loadRewardedAd();
// // // // // //       return;
// // // // // //     }

// // // // // //     await refreshStatus(silent: true);
// // // // // //     _startPingTimer();
// // // // // //     _startLocalTicker();

// // // // // //     if (!isRewardedAdReady) {
// // // // // //       await loadRewardedAd();
// // // // // //     }
// // // // // //   }

// // // // // //   Future<void> onScreenHidden() async {
// // // // // //     _stopPingTimer();
// // // // // //     _stopLocalTicker();
// // // // // //     _cancelAdRetryTimer();
// // // // // //     _disposeRewardedAd();
// // // // // //     await stopMining(silent: true);
// // // // // //   }

// // // // // //   Future<void> onAppLifecycleChanged(AppLifecycleState state) async {
// // // // // //     if (state == AppLifecycleState.resumed) {
// // // // // //       await refreshStatus(silent: true);
// // // // // //       _startPingTimer();
// // // // // //       _startLocalTicker();
// // // // // //       if (!isRewardedAdReady && !isRewardedAdLoading) {
// // // // // //         await loadRewardedAd();
// // // // // //       }
// // // // // //       return;
// // // // // //     }

// // // // // //     if (state == AppLifecycleState.inactive ||
// // // // // //         state == AppLifecycleState.paused ||
// // // // // //         state == AppLifecycleState.detached) {
// // // // // //       _stopPingTimer();
// // // // // //       _stopLocalTicker();
// // // // // //       await stopMining(silent: true);
// // // // // //     }
// // // // // //   }

// // // // // //   // ── API calls ──────────────────────────────────────────────────────────────

// // // // // //   Future<void> fetchConfig({bool silent = false}) async {
// // // // // //     if (!silent) {
// // // // // //       isLoading = true;
// // // // // //       errorMessage = null;
// // // // // //       _safeNotify();
// // // // // //     }

// // // // // //     final response = await MiningService.fetchConfig();
// // // // // //     if (response['success'] == true) {
// // // // // //       final payload = _extractDataMap(response);
// // // // // //       _applyConfig(payload);
// // // // // //       if (!silent) {
// // // // // //         isLoading = false;
// // // // // //         _safeNotify();
// // // // // //       }
// // // // // //       return;
// // // // // //     }

// // // // // //     if (!silent) {
// // // // // //       isLoading = false;
// // // // // //       errorMessage = (response['message'] ?? 'Unable to fetch mining config')
// // // // // //           .toString();
// // // // // //       _safeNotify();
// // // // // //     }
// // // // // //   }

// // // // // //   Future<void> startOrResumeMining({bool silent = false}) async {
// // // // // //     if (!silent) {
// // // // // //       isLoading = true;
// // // // // //       errorMessage = null;
// // // // // //       _safeNotify();
// // // // // //     }

// // // // // //     final response = await MiningService.start();
// // // // // //     await _applyMiningResponse(response);

// // // // // //     if (!silent) {
// // // // // //       isLoading = false;
// // // // // //       _safeNotify();
// // // // // //     }
// // // // // //   }

// // // // // //   Future<void> refreshStatus({bool silent = false}) async {
// // // // // //     if (!silent) {
// // // // // //       isLoading = true;
// // // // // //       errorMessage = null;
// // // // // //       _safeNotify();
// // // // // //     }

// // // // // //     final response = await MiningService.status();

// // // // // //     // If session is null/inactive, auto-restart instead of showing error.
// // // // // //     if (response['success'] == true) {
// // // // // //       final payload = response['data'];
// // // // // //       if (payload is Map<String, dynamic>) {
// // // // // //         final session = payload['session'];
// // // // // //         final isNullSession = session == null;
// // // // // //         final isInactiveSession =
// // // // // //             session is Map<String, dynamic> &&
// // // // // //             (session['status'] == 'ended' ||
// // // // // //                 session['status'] == 'expired' ||
// // // // // //                 session['status'] == 'idle');

// // // // // //         if (isNullSession || isInactiveSession) {
// // // // // //           if (!silent) {
// // // // // //             isLoading = false;
// // // // // //             _safeNotify();
// // // // // //           }
// // // // // //           await startOrResumeMining(silent: silent);
// // // // // //           return;
// // // // // //         }
// // // // // //       }
// // // // // //     }

// // // // // //     if (!silent) {
// // // // // //       isLoading = false;
// // // // // //       _safeNotify();
// // // // // //     }

// // // // // //     await _applyMiningResponse(response, silent: silent);
// // // // // //   }

// // // // // //   Future<void> ping() async {
// // // // // //     final response = await MiningService.ping();
// // // // // //     await _applyMiningResponse(response, silent: true);
// // // // // //   }

// // // // // //   Future<void> stopMining({bool silent = false}) async {
// // // // // //     if (!silent) {
// // // // // //       isLoading = true;
// // // // // //       errorMessage = null;
// // // // // //       _safeNotify();
// // // // // //     }

// // // // // //     final response = await MiningService.stop();

// // // // // //     if (!silent) isLoading = false;

// // // // // //     if (response['success'] == true) {
// // // // // //       sessionStatus = 'ended';
// // // // // //       tokenMined = false;
// // // // // //       _stopPingTimer();
// // // // // //       _stopLocalTicker();
// // // // // //       if (!silent) _safeNotify();
// // // // // //       return;
// // // // // //     }

// // // // // //     // Stop failed — still update UI so user isn't stuck
// // // // // //     if (!silent) {
// // // // // //       errorMessage = (response['message'] ?? 'Unable to stop mining')
// // // // // //           .toString();
// // // // // //       _safeNotify();
// // // // // //     }
// // // // // //   }

// // // // // //   // ── Ad handling ────────────────────────────────────────────────────────────

// // // // // //   Future<void> watchRewardedAd() async {
// // // // // //     if (!canWatchAd) {
// // // // // //       if (!isRewardedAdReady) await loadRewardedAd();
// // // // // //       return;
// // // // // //     }

// // // // // //     final ad = _rewardedAd;
// // // // // //     if (ad == null) {
// // // // // //       await loadRewardedAd();
// // // // // //       return;
// // // // // //     }

// // // // // //     final userId = await ApiClient.getUserId() ?? '';

// // // // // //     // Pass userId in SSV options so AdMob includes it in the SSV callback.
// // // // // //     // Do NOT generate a custom rewardId here — AdMob's SSV sends its own
// // // // // //     // reward_id which the backend stores. We read it from onUserEarnedReward.
// // // // // //     ad.setServerSideOptions(
// // // // // //       ServerSideVerificationOptions(
// // // // // //         userId: userId,
// // // // // //         customData: userId, // backend uses user_id param, customData is extra
// // // // // //       ),
// // // // // //     );

// // // // // //     final dismissCompleter = Completer<void>();
// // // // // //     bool earnedReward = false;

// // // // // //     isWatchingAd = true;
// // // // // //     errorMessage = null;
// // // // // //     _safeNotify();

// // // // // //     ad.fullScreenContentCallback = FullScreenContentCallback(
// // // // // //       onAdDismissedFullScreenContent: (ad) {
// // // // // //         ad.dispose();
// // // // // //         _rewardedAd = null;
// // // // // //         isRewardedAdReady = false;
// // // // // //         _advanceRewardedAdUnit('ad dismissed');
// // // // // //         if (!dismissCompleter.isCompleted) dismissCompleter.complete();
// // // // // //         loadRewardedAd();
// // // // // //       },
// // // // // //       onAdFailedToShowFullScreenContent: (ad, error) {
// // // // // //         ad.dispose();
// // // // // //         _rewardedAd = null;
// // // // // //         isRewardedAdReady = false;
// // // // // //         errorMessage = 'Failed to show ad. Please try again.';
// // // // // //         _advanceRewardedAdUnit('ad failed to show (${error.code})');
// // // // // //         if (!dismissCompleter.isCompleted) dismissCompleter.complete();
// // // // // //         loadRewardedAd();
// // // // // //       },
// // // // // //     );

// // // // // //     await ad.show(
// // // // // //       onUserEarnedReward: (ad, reward) async {
// // // // // //         earnedReward = true;
// // // // // //         // reward.type is the AdMob reward_id that SSV already sent to backend.
// // // // // //         // reward.amount is the reward quantity. Use reward.type as rewardId
// // // // // //         // so it matches what the backend stored from the SSV callback.
// // // // // //         final rewardId = reward.type.isNotEmpty
// // // // // //             ? reward.type
// // // // // //             : _generateUuidLikeId();
// // // // // //         final amount = reward.amount.toString();
// // // // // //         _logMining('Ad reward earned — rewardId: $rewardId amount: $amount');
// // // // // //         await _reportAdWatchedWithRetry(rewardId, amount);
// // // // // //       },
// // // // // //     );

// // // // // //     await dismissCompleter.future;

// // // // // //     isWatchingAd = false;
// // // // // //     if (!earnedReward) {
// // // // // //       errorMessage = 'Ad closed before reward was granted.';
// // // // // //     }
// // // // // //     _safeNotify();
// // // // // //   }

// // // // // //   Future<void> loadRewardedAd({bool resetAttempts = false}) async {
// // // // // //     if (!Platform.isAndroid) {
// // // // // //       errorMessage = 'Rewarded ads are only supported on Android.';
// // // // // //       _safeNotify();
// // // // // //       return;
// // // // // //     }

// // // // // //     if (isRewardedAdLoading) return;

// // // // // //     _cancelAdRetryTimer();
// // // // // //     if (resetAttempts) _rewardedAdAttempts.clear();

// // // // // //     isRewardedAdLoading = true;
// // // // // //     errorMessage = null;
// // // // // //     _safeNotify();

// // // // // //     final adUnitIds = _activeRewardedAdUnitIds;

// // // // // //     if (adUnitIds.isEmpty) {
// // // // // //       isRewardedAdLoading = false;
// // // // // //       errorMessage = 'No rewarded ad units configured.';
// // // // // //       _logMining('No rewarded ad units configured.');
// // // // // //       _safeNotify();
// // // // // //       return;
// // // // // //     }

// // // // // //     final startIndex = _rewardedAdUnitIndex % adUnitIds.length;

// // // // // //     for (var offset = 0; offset < adUnitIds.length; offset++) {
// // // // // //       final adUnitId = adUnitIds[(startIndex + offset) % adUnitIds.length];
// // // // // //       final attempts = _rewardedAdAttempts[adUnitId] ?? 0;

// // // // // //       if (attempts >= _maxAttemptsPerAdUnit) {
// // // // // //         _logMining('Skipping ad unit after $attempts attempts: $adUnitId');
// // // // // //         continue;
// // // // // //       }

// // // // // //       _logMining(
// // // // // //         'Loading rewarded ad from unit '
// // // // // //         '${adUnitIds.indexOf(adUnitId) + 1}/${adUnitIds.length}: '
// // // // // //         '$adUnitId (attempt ${attempts + 1}/$_maxAttemptsPerAdUnit)',
// // // // // //       );

// // // // // //       final loaded = await _tryLoadRewardedAd(adUnitId);
// // // // // //       if (loaded) {
// // // // // //         _rewardedAdAttempts[adUnitId] = 0;
// // // // // //         _adRetryCount = 0; // reset backoff on success
// // // // // //         _currentRewardedAdUnitId = adUnitId;
// // // // // //         _logMining('Rewarded ad loaded successfully from: $adUnitId');
// // // // // //         return;
// // // // // //       }

// // // // // //       _rewardedAdAttempts[adUnitId] = attempts + 1;
// // // // // //       _advanceRewardedAdUnit('load failed for $adUnitId');
// // // // // //     }

// // // // // //     isRewardedAdLoading = false;
// // // // // //     isRewardedAdReady = false;
// // // // // //     _logMining('All rewarded ad units failed to load.');
// // // // // //     errorMessage =
// // // // // //         'All rewarded ad units failed to load. Tap to retry or wait a moment.';
// // // // // //     _scheduleAdRetry();
// // // // // //     _safeNotify();
// // // // // //   }

// // // // // //   Future<bool> _tryLoadRewardedAd(String adUnitId) async {
// // // // // //     final completer = Completer<bool>();
// // // // // //     _currentRewardedAdUnitId = adUnitId;

// // // // // //     await RewardedAd.load(
// // // // // //       adUnitId: adUnitId,
// // // // // //       request: const AdRequest(),
// // // // // //       rewardedAdLoadCallback: RewardedAdLoadCallback(
// // // // // //         onAdLoaded: (ad) {
// // // // // //           _rewardedAd = ad;
// // // // // //           isRewardedAdReady = true;
// // // // // //           isRewardedAdLoading = false;
// // // // // //           _safeNotify();
// // // // // //           if (!completer.isCompleted) completer.complete(true);
// // // // // //         },
// // // // // //         onAdFailedToLoad: (error) {
// // // // // //           _rewardedAd = null;
// // // // // //           isRewardedAdReady = false;
// // // // // //           errorMessage =
// // // // // //               'Rewarded ad failed to load (${error.code}): ${error.message}';
// // // // // //           _logMining(
// // // // // //             'Load failed for $adUnitId — code ${error.code}: ${error.message}',
// // // // // //           );
// // // // // //           _safeNotify();
// // // // // //           if (!completer.isCompleted) completer.complete(false);
// // // // // //         },
// // // // // //       ),
// // // // // //     );

// // // // // //     return completer.future;
// // // // // //   }

// // // // // //   // SSV is server-to-server (AdMob → backend). Flutter only calls ad-watched
// // // // // //   // with the rewardId AdMob assigned. Backend matches it to the stored SSV
// // // // // //   // record and increments ads_watched. We retry because SSV can arrive at the
// // // // // //   // backend slightly after onUserEarnedReward fires on the client.
// // // // // //   Future<void> _reportAdWatchedWithRetry(
// // // // // //     String rewardId,
// // // // // //     String rewardAmount,
// // // // // //   ) async {
// // // // // //     Map<String, dynamic> lastResponse = const <String, dynamic>{};

// // // // // //     for (int attempt = 0; attempt < 5; attempt++) {
// // // // // //       final adResp = await MiningService.adWatched(
// // // // // //         rewardId: rewardId,
// // // // // //         adUnitId: rewardedAdUnitId,
// // // // // //         adNetwork: 'admob',
// // // // // //       );

// // // // // //       lastResponse = adResp;

// // // // // //       if (adResp['success'] == true) {
// // // // // //         _logMining('ad-watched success on attempt ${attempt + 1}');
// // // // // //         await _handleVerifiedAdCompletion(adResp, silent: true);
// // // // // //         return;
// // // // // //       }

// // // // // //       final code = (adResp['statusCode'] as int?) ?? 0;
// // // // // //       final msg = (adResp['message'] ?? '').toString().toLowerCase();

// // // // // //       // Retry if SSV hasn't arrived at the backend yet
// // // // // //       final ssvNotYetArrived =
// // // // // //           code == 404 ||
// // // // // //           code == 409 ||
// // // // // //           msg.contains('not arrived') ||
// // // // // //           msg.contains('ssv') ||
// // // // // //           msg.contains('not verified') ||
// // // // // //           msg.contains('not found');

// // // // // //       _logMining(
// // // // // //         'ad-watched attempt ${attempt + 1} — code: $code msg: $msg '
// // // // // //         '${ssvNotYetArrived ? "(will retry)" : "(giving up)"}',
// // // // // //       );

// // // // // //       if (!ssvNotYetArrived || attempt == 4) break;

// // // // // //       // Increasing delays: 3s, 5s, 8s, 12s
// // // // // //       const delays = [3, 5, 8, 12];
// // // // // //       await Future.delayed(Duration(seconds: delays[attempt]));
// // // // // //     }

// // // // // //     errorMessage = (lastResponse['message'] ?? 'Unable to verify ad reward.')
// // // // // //         .toString();
// // // // // //     _safeNotify();
// // // // // //   }

// // // // // //   Future<void> _handleVerifiedAdCompletion(
// // // // // //     Map<String, dynamic> response, {
// // // // // //     bool silent = false,
// // // // // //   }) async {
// // // // // //     final previousAdsWatched = adsWatched;
// // // // // //     if (response['success'] == true) {
// // // // // //       await refreshStatus(silent: true);
// // // // // //     } else {
// // // // // //       await _applyMiningResponse(response, silent: silent);
// // // // // //     }

// // // // // //     if (adsWatched > previousAdsWatched) {
// // // // // //       adsCompletedForBoost = adsWatched;
// // // // // //       await _maybeSendBoostRequest(silent: silent);
// // // // // //     }
// // // // // //   }

// // // // // //   Future<void> _maybeSendBoostRequest({bool silent = false}) async {
// // // // // //     if (_boostSubmitted || _isBoostRequestInFlight) return;
// // // // // //     if (adsCompletedForBoost < boostAdsThreshold) return;

// // // // // //     _isBoostRequestInFlight = true;
// // // // // //     _safeNotify();

// // // // // //     final userId = await ApiClient.getUserId() ?? '';
// // // // // //     final response = await MiningService.boost(
// // // // // //       userId: userId,
// // // // // //       adsCompleted: adsCompletedForBoost,
// // // // // //       boostActive: true,
// // // // // //       rewardType: 'coin',
// // // // // //       tokenMultiplier: 2,
// // // // // //     );

// // // // // //     _isBoostRequestInFlight = false;

// // // // // //     if (response['success'] == true) {
// // // // // //       _boostSubmitted = true;
// // // // // //       final payload = _extractDataMap(response);
// // // // // //       final data = payload['data'] is Map<String, dynamic>
// // // // // //           ? Map<String, dynamic>.from(payload['data'] as Map<String, dynamic>)
// // // // // //           : payload;

// // // // // //       boostActive = true;
// // // // // //       hoursPerToken = _toDouble(data['hoursPerToken'], fallback: 12);
// // // // // //       if (data['adsCompleted'] != null) {
// // // // // //         adsCompletedForBoost = _toInt(data['adsCompleted']);
// // // // // //       }
// // // // // //       if (data['adsRemaining'] != null) {
// // // // // //         adsRemaining = _toInt(data['adsRemaining']);
// // // // // //       }
// // // // // //       if (!silent) errorMessage = null;
// // // // // //       _safeNotify();
// // // // // //       return;
// // // // // //     }

// // // // // //     if (!silent) {
// // // // // //       errorMessage = (response['message'] ?? 'Unable to apply boost')
// // // // // //           .toString();
// // // // // //       _safeNotify();
// // // // // //     }
// // // // // //   }

// // // // // //   // ── Internal helpers ───────────────────────────────────────────────────────

// // // // // //   String _selectRewardedAdUnitId() {
// // // // // //     final units = _activeRewardedAdUnitIds;
// // // // // //     if (units.isEmpty) return _testRewardedAdUnitId;
// // // // // //     return units[_rewardedAdUnitIndex % units.length];
// // // // // //   }

// // // // // //   void _advanceRewardedAdUnit(String reason) {
// // // // // //     final units = _activeRewardedAdUnitIds;
// // // // // //     if (units.isEmpty) return;
// // // // // //     _rewardedAdUnitIndex = (_rewardedAdUnitIndex + 1) % units.length;
// // // // // //     final nextUnit = units[_rewardedAdUnitIndex];
// // // // // //     _logMining('Switching to next rewarded ad unit after $reason: $nextUnit');
// // // // // //   }

// // // // // //   void _scheduleAdRetry() {
// // // // // //     _adRetryTimer?.cancel();
// // // // // //     final delay =
// // // // // //         _adRetryBackoff[_adRetryCount.clamp(0, _adRetryBackoff.length - 1)];
// // // // // //     _adRetryCount++;
// // // // // //     _logMining('Scheduling ad retry #$_adRetryCount in ${delay.inSeconds}s');
// // // // // //     _adRetryTimer = Timer(delay, () {
// // // // // //       if (_isDisposed || isRewardedAdReady || isRewardedAdLoading) return;
// // // // // //       _logMining('Retrying rewarded ad load (attempt $_adRetryCount).');
// // // // // //       _rewardedAdAttempts.clear();
// // // // // //       loadRewardedAd();
// // // // // //     });
// // // // // //   }

// // // // // //   void _cancelAdRetryTimer() {
// // // // // //     _adRetryTimer?.cancel();
// // // // // //     _adRetryTimer = null;
// // // // // //   }

// // // // // //   void _logMining(String message) {
// // // // // //     debugPrint('[MiningViewModel] $message');
// // // // // //   }

// // // // // //   Future<void> _applyMiningResponse(
// // // // // //     Map<String, dynamic> response, {
// // // // // //     bool silent = false,
// // // // // //   }) async {
// // // // // //     if (response['success'] != true) {
// // // // // //       if (!silent) {
// // // // // //         errorMessage = (response['message'] ?? 'Mining request failed')
// // // // // //             .toString();
// // // // // //         _safeNotify();
// // // // // //       }
// // // // // //       return;
// // // // // //     }

// // // // // //     final payload = _extractDataMap(response);
// // // // // //     final data = payload['data'] is Map<String, dynamic>
// // // // // //         ? Map<String, dynamic>.from(payload['data'] as Map<String, dynamic>)
// // // // // //         : payload;

// // // // // //     _applyConfig(
// // // // // //       data['config'] is Map<String, dynamic>
// // // // // //           ? Map<String, dynamic>.from(data['config'] as Map<String, dynamic>)
// // // // // //           : payload,
// // // // // //     );

// // // // // //     progress = _toDouble(data['progress']).clamp(0, 1);
// // // // // //     timeRemainingSeconds = _toInt(data['timeRemainingSeconds']);
// // // // // //     // Only overwrite adsRemaining from server if the field is actually present,
// // // // // //     // so a null-session response doesn't reset the count to 0.
// // // // // //     if (data.containsKey('adsRemaining')) {
// // // // // //       adsRemaining = _toInt(data['adsRemaining']);
// // // // // //     }
// // // // // //     tokenMined = _toBool(data['tokenMined']);
// // // // // //     requiresRestart = _toBool(data['requiresRestart']);

// // // // // //     final session = data['session'];
// // // // // //     if (session is Map<String, dynamic>) {
// // // // // //       sessionStatus = (session['status'] ?? sessionStatus).toString();
// // // // // //       // Only update adsWatched from session if the value is present and
// // // // // //       // greater-or-equal to what we already know, so a stale/null session
// // // // // //       // doesn't erase locally tracked progress.
// // // // // //       final serverAdsWatched = _toInt(session['adsWatched']);
// // // // // //       if (serverAdsWatched >= adsWatched) adsWatched = serverAdsWatched;
// // // // // //       boostActive = _toBool(session['boostActive']);
// // // // // //       hoursPerToken = _toDouble(
// // // // // //         session['hoursPerToken'],
// // // // // //         fallback: hoursPerToken > 0 ? hoursPerToken : 24,
// // // // // //       );
// // // // // //       minedAmount = _toDouble(session['minedAmount']);
// // // // // //       adsCompletedForBoost = adsWatched;
// // // // // //     }

// // // // // //     if (boostActive || adsWatched >= boostAdsThreshold) {
// // // // // //       _boostSubmitted = true;
// // // // // //     }

// // // // // //     _startPingTimer();
// // // // // //     _startLocalTicker();

// // // // // //     if ((tokenMined || requiresRestart) && !_isAutoRestarting) {
// // // // // //       lastMinedAt = DateTime.now();
// // // // // //       _isAutoRestarting = true;

// // // // // //       final restart = await MiningService.start();
// // // // // //       _isAutoRestarting = false;

// // // // // //       if (restart['success'] == true) {
// // // // // //         final restartedPayload = _extractDataMap(restart);
// // // // // //         final restartedData = restartedPayload['data'] is Map<String, dynamic>
// // // // // //             ? Map<String, dynamic>.from(
// // // // // //                 restartedPayload['data'] as Map<String, dynamic>,
// // // // // //               )
// // // // // //             : restartedPayload;

// // // // // //         progress = _toDouble(restartedData['progress']).clamp(0, 1);
// // // // // //         timeRemainingSeconds = _toInt(restartedData['timeRemainingSeconds']);
// // // // // //         adsRemaining = _toInt(restartedData['adsRemaining']);
// // // // // //         tokenMined = _toBool(restartedData['tokenMined']);
// // // // // //         requiresRestart = _toBool(restartedData['requiresRestart']);

// // // // // //         // Reset boost tracking for the new cycle
// // // // // //         _boostSubmitted = false;
// // // // // //         adsCompletedForBoost = 0;
// // // // // //       }
// // // // // //     }

// // // // // //     _safeNotify();
// // // // // //   }

// // // // // //   Map<String, dynamic> _extractDataMap(Map<String, dynamic> response) {
// // // // // //     final payload = response['data'];
// // // // // //     if (payload is Map<String, dynamic>) {
// // // // // //       return Map<String, dynamic>.from(payload);
// // // // // //     }
// // // // // //     return <String, dynamic>{};
// // // // // //   }

// // // // // //   void _applyConfig(Map<String, dynamic> map) {
// // // // // //     if (map.isEmpty) return;
// // // // // //     baseHoursPerToken = _toInt(
// // // // // //       map['baseHoursPerToken'],
// // // // // //       fallback: baseHoursPerToken,
// // // // // //     );
// // // // // //     boostHoursPerToken = _toInt(
// // // // // //       map['boostHoursPerToken'],
// // // // // //       fallback: boostHoursPerToken,
// // // // // //     );
// // // // // //     adsPerCycle = _toInt(map['adsPerCycle'], fallback: adsPerCycle);
// // // // // //     boostAdsThreshold = _toInt(
// // // // // //       map['boostAdsThreshold'],
// // // // // //       fallback: boostAdsThreshold,
// // // // // //     );
// // // // // //     sessionIdleGraceSeconds = _toInt(
// // // // // //       map['sessionIdleGraceSeconds'],
// // // // // //       fallback: sessionIdleGraceSeconds,
// // // // // //     );
// // // // // //     isConfigActive = map['isActive'] is bool
// // // // // //         ? map['isActive'] as bool
// // // // // //         : isConfigActive;
// // // // // //   }

// // // // // //   // ── Debug helpers (no-ops in release) ─────────────────────────────────────

// // // // // //   Future<void> debugSimulateAdCompleted() async {
// // // // // //     if (!kDebugMode) return;
// // // // // //     final fakeResponse = <String, dynamic>{
// // // // // //       'success': true,
// // // // // //       'message': 'Debug ad completed',
// // // // // //       'data': {
// // // // // //         'adsWatched': adsWatched + 1,
// // // // // //         'adsRemaining': (adsRemaining - 1).clamp(0, adsPerCycle),
// // // // // //         'boostActive': adsWatched + 1 >= boostAdsThreshold,
// // // // // //         'hoursPerToken': (adsWatched + 1 >= boostAdsThreshold) ? 12 : 24,
// // // // // //         'session': {
// // // // // //           'status': sessionStatus,
// // // // // //           'adsWatched': adsWatched + 1,
// // // // // //           'boostActive': adsWatched + 1 >= boostAdsThreshold,
// // // // // //           'hoursPerToken': (adsWatched + 1 >= boostAdsThreshold) ? 12 : 24,
// // // // // //           'minedAmount': minedAmount,
// // // // // //         },
// // // // // //       },
// // // // // //     };
// // // // // //     await _handleVerifiedAdCompletion(fakeResponse, silent: false);
// // // // // //   }

// // // // // //   // ── Timers ─────────────────────────────────────────────────────────────────

// // // // // //   void _startPingTimer() {
// // // // // //     _pingTimer?.cancel();
// // // // // //     _pingTimer = Timer.periodic(const Duration(seconds: 45), (_) => ping());
// // // // // //   }

// // // // // //   void _stopPingTimer() {
// // // // // //     _pingTimer?.cancel();
// // // // // //     _pingTimer = null;
// // // // // //   }

// // // // // //   void _startLocalTicker() {
// // // // // //     _localTickTimer?.cancel();
// // // // // //     _localTickTimer = Timer.periodic(const Duration(seconds: 1), (_) {
// // // // // //       if (timeRemainingSeconds <= 0) return;
// // // // // //       timeRemainingSeconds = (timeRemainingSeconds - 1).clamp(0, 1 << 30);
// // // // // //       final cycleSeconds = (hoursPerToken * 3600).round();
// // // // // //       if (cycleSeconds > 0) {
// // // // // //         progress = (1 - (timeRemainingSeconds / cycleSeconds)).clamp(0, 1);
// // // // // //       }
// // // // // //       _safeNotify();
// // // // // //     });
// // // // // //   }

// // // // // //   void _stopLocalTicker() {
// // // // // //     _localTickTimer?.cancel();
// // // // // //     _localTickTimer = null;
// // // // // //   }

// // // // // //   void _disposeRewardedAd() {
// // // // // //     _rewardedAd?.dispose();
// // // // // //     _rewardedAd = null;
// // // // // //     isRewardedAdReady = false;
// // // // // //   }

// // // // // //   // ── Utilities ──────────────────────────────────────────────────────────────

// // // // // //   String _generateUuidLikeId() {
// // // // // //     final random = Random();
// // // // // //     String block(int length) {
// // // // // //       const chars = '0123456789abcdef';
// // // // // //       return List<String>.generate(
// // // // // //         length,
// // // // // //         (_) => chars[random.nextInt(chars.length)],
// // // // // //       ).join();
// // // // // //     }

// // // // // //     return '${block(8)}-${block(4)}-${block(4)}-${block(4)}-${block(12)}';
// // // // // //   }

// // // // // //   int _toInt(dynamic value, {int fallback = 0}) {
// // // // // //     if (value is int) return value;
// // // // // //     if (value is num) return value.toInt();
// // // // // //     return int.tryParse(value?.toString() ?? '') ?? fallback;
// // // // // //   }

// // // // // //   double _toDouble(dynamic value, {double fallback = 0}) {
// // // // // //     if (value is double) return value;
// // // // // //     if (value is num) return value.toDouble();
// // // // // //     return double.tryParse(value?.toString() ?? '') ?? fallback;
// // // // // //   }

// // // // // //   bool _toBool(dynamic value) {
// // // // // //     if (value is bool) return value;
// // // // // //     final text = value?.toString().toLowerCase();
// // // // // //     return text == 'true' || text == '1';
// // // // // //   }

// // // // // //   String formatDuration() {
// // // // // //     final hours = timeRemainingSeconds ~/ 3600;
// // // // // //     final minutes = (timeRemainingSeconds % 3600) ~/ 60;
// // // // // //     final seconds = timeRemainingSeconds % 60;
// // // // // //     String two(int v) => v.toString().padLeft(2, '0');
// // // // // //     return '${two(hours)}:${two(minutes)}:${two(seconds)}';
// // // // // //   }

// // // // // //   @override
// // // // // //   void dispose() {
// // // // // //     _isDisposed = true;
// // // // // //     _stopPingTimer();
// // // // // //     _stopLocalTicker();
// // // // // //     _cancelAdRetryTimer();
// // // // // //     _disposeRewardedAd();
// // // // // //     super.dispose();
// // // // // //   }

// // // // // //   void _safeNotify() {
// // // // // //     if (_isDisposed) return;
// // // // // //     notifyListeners();
// // // // // //   }
// // // // // // }
// // // // // import 'dart:async';
// // // // // import 'dart:io';
// // // // // import 'dart:math';

// // // // // import 'package:apex_investment_project/services/api_client.dart';
// // // // // import 'package:apex_investment_project/services/mining_service.dart';
// // // // // import 'package:flutter/foundation.dart';
// // // // // import 'package:flutter/material.dart';
// // // // // import 'package:google_mobile_ads/google_mobile_ads.dart';

// // // // // class MiningViewModel extends ChangeNotifier {
// // // // //   // ── Ad Unit IDs ────────────────────────────────────────────────────────────
// // // // //   static const List<String> _productionRewardedAdUnitIds = [
// // // // //     'ca-app-pub-7142115583651872/9600992182',
// // // // //     'ca-app-pub-7142115583651872/1389924706',
// // // // //     'ca-app-pub-7142115583651872/1198353019',
// // // // //     'ca-app-pub-7142115583651872/7228197444',
// // // // //     'ca-app-pub-7142115583651872/4602034106',
// // // // //   ];
// // // // //   static const String _testRewardedAdUnitId =
// // // // //       'ca-app-pub-3940256099942544/5224354917';

// // // // //   // ── Always use production ads (even in debug/test builds) ─────────────────
// // // // //   static const bool _useProductionRewardedAdsInDebug = true;

// // // // //   // ── Ad rotation state ──────────────────────────────────────────────────────
// // // // //   String? _currentRewardedAdUnitId;
// // // // //   int _rewardedAdUnitIndex = 0;
// // // // //   final Map<String, int> _rewardedAdAttempts = <String, int>{};
// // // // //   static const int _maxAttemptsPerAdUnit = 3;
// // // // //   // Exponential backoff: 60s → 2min → 5min → 10min after repeated no-fill
// // // // //   static const List<Duration> _adRetryBackoff = [
// // // // //     Duration(seconds: 60),
// // // // //     Duration(minutes: 2),
// // // // //     Duration(minutes: 5),
// // // // //     Duration(minutes: 10),
// // // // //   ];
// // // // //   int _adRetryCount = 0;

// // // // //   String get rewardedAdUnitId =>
// // // // //       _currentRewardedAdUnitId ?? _selectRewardedAdUnitId();

// // // // //   // ── Config (fetched from /api/mining/config) ───────────────────────────────
// // // // //   int baseHoursPerToken = 24;
// // // // //   int boostHoursPerToken = 12;
// // // // //   int adsPerCycle = 5;
// // // // //   int boostAdsThreshold = 5;
// // // // //   int sessionIdleGraceSeconds = 120;
// // // // //   bool isConfigActive = true;

// // // // //   // ── Mining state ───────────────────────────────────────────────────────────
// // // // //   double progress = 0;
// // // // //   int timeRemainingSeconds = 0;
// // // // //   int adsRemaining = 0;
// // // // //   bool tokenMined = false;
// // // // //   bool requiresRestart = false;

// // // // //   bool boostActive = false;
// // // // //   int adsWatched = 0;
// // // // //   int adsCompletedForBoost = 0;
// // // // //   double hoursPerToken = 24;
// // // // //   double minedAmount = 0;
// // // // //   String sessionStatus = 'idle';

// // // // //   // ── UI state ───────────────────────────────────────────────────────────────
// // // // //   bool isLoading = false;
// // // // //   bool isWatchingAd = false;
// // // // //   bool isRewardedAdLoading = false;
// // // // //   bool isRewardedAdReady = false;
// // // // //   String? errorMessage;

// // // // //   DateTime? lastMinedAt;

// // // // //   // ── Internal ───────────────────────────────────────────────────────────────
// // // // //   Timer? _pingTimer;
// // // // //   Timer? _localTickTimer;
// // // // //   Timer? _adRetryTimer;
// // // // //   RewardedAd? _rewardedAd;
// // // // //   bool _isInitialized = false;
// // // // //   bool _isDisposed = false;
// // // // //   bool _isAutoRestarting = false;
// // // // //   bool _isBoostRequestInFlight = false;
// // // // //   bool _boostSubmitted = false;

// // // // //   // Only set in dev/local testing — never set in production builds.
// // // // //   String? admobDevSecret;

// // // // //   // ── Computed ───────────────────────────────────────────────────────────────

// // // // //   /// True when the server session is actively running.
// // // // //   /// Drives Start button appearance: green "Mining Active" vs yellow "Start Mining".
// // // // //   bool get isMiningActive =>
// // // // //       sessionStatus == 'active' && !tokenMined && !requiresRestart;

// // // // //   bool get canWatchAd => adsRemaining > 0 && isRewardedAdReady && !isWatchingAd;

// // // // //   bool get canRetryAdLoad =>
// // // // //       adsRemaining > 0 &&
// // // // //       !isRewardedAdReady &&
// // // // //       !isRewardedAdLoading &&
// // // // //       !isWatchingAd;

// // // // //   List<String> get _activeRewardedAdUnitIds {
// // // // //     // Use production ad units always (flag set to true above).
// // // // //     // The test unit is kept as fallback only if the production list is somehow empty.
// // // // //     if (kDebugMode && !_useProductionRewardedAdsInDebug) {
// // // // //       return <String>[_testRewardedAdUnitId];
// // // // //     }
// // // // //     return List<String>.from(_productionRewardedAdUnitIds);
// // // // //   }

// // // // //   // ── Lifecycle ──────────────────────────────────────────────────────────────

// // // // //   Future<void> onScreenVisible() async {
// // // // //     _rewardedAdAttempts.clear();
// // // // //     _cancelAdRetryTimer();

// // // // //     if (!_isInitialized) {
// // // // //       _isInitialized = true;
// // // // //       await fetchConfig();
// // // // //       // Only check status — never auto-start. User must tap "Start Mining".
// // // // //       await refreshStatus(silent: true);
// // // // //       await loadRewardedAd();
// // // // //       return;
// // // // //     }

// // // // //     await refreshStatus(silent: true);
// // // // //     _startPingTimer();
// // // // //     _startLocalTicker();

// // // // //     if (!isRewardedAdReady) {
// // // // //       await loadRewardedAd();
// // // // //     }
// // // // //   }

// // // // //   Future<void> onScreenHidden() async {
// // // // //     _stopPingTimer();
// // // // //     _stopLocalTicker();
// // // // //     _cancelAdRetryTimer();
// // // // //     _disposeRewardedAd();
// // // // //     // Do not call stop — mining continues server-side.
// // // // //     // Progress is preserved; ping timer resumes on next screen open.
// // // // //   }

// // // // //   Future<void> onAppLifecycleChanged(AppLifecycleState state) async {
// // // // //     if (state == AppLifecycleState.resumed) {
// // // // //       await refreshStatus(silent: true);
// // // // //       _startPingTimer();
// // // // //       _startLocalTicker();
// // // // //       if (!isRewardedAdReady && !isRewardedAdLoading) {
// // // // //         await loadRewardedAd();
// // // // //       }
// // // // //       return;
// // // // //     }

// // // // //     if (state == AppLifecycleState.inactive ||
// // // // //         state == AppLifecycleState.paused ||
// // // // //         state == AppLifecycleState.detached) {
// // // // //       _stopPingTimer();
// // // // //       _stopLocalTicker();
// // // // //       // Mining continues on the server — don't auto-stop.
// // // // //     }
// // // // //   }

// // // // //   // ── API calls ──────────────────────────────────────────────────────────────

// // // // //   Future<void> fetchConfig({bool silent = false}) async {
// // // // //     if (!silent) {
// // // // //       isLoading = true;
// // // // //       errorMessage = null;
// // // // //       _safeNotify();
// // // // //     }

// // // // //     final response = await MiningService.fetchConfig();
// // // // //     if (response['success'] == true) {
// // // // //       final payload = _extractDataMap(response);
// // // // //       _applyConfig(payload);
// // // // //       if (!silent) {
// // // // //         isLoading = false;
// // // // //         _safeNotify();
// // // // //       }
// // // // //       return;
// // // // //     }

// // // // //     if (!silent) {
// // // // //       isLoading = false;
// // // // //       errorMessage = (response['message'] ?? 'Unable to fetch mining config')
// // // // //           .toString();
// // // // //       _safeNotify();
// // // // //     }
// // // // //   }

// // // // //   Future<void> startOrResumeMining({bool silent = false}) async {
// // // // //     if (!silent) {
// // // // //       isLoading = true;
// // // // //       errorMessage = null;
// // // // //       _safeNotify();
// // // // //     }

// // // // //     final response = await MiningService.start();
// // // // //     await _applyMiningResponse(response);

// // // // //     if (!silent) {
// // // // //       isLoading = false;
// // // // //       _safeNotify();
// // // // //     }
// // // // //   }

// // // // //   Future<void> refreshStatus({bool silent = false}) async {
// // // // //     if (!silent) {
// // // // //       isLoading = true;
// // // // //       errorMessage = null;
// // // // //       _safeNotify();
// // // // //     }

// // // // //     final response = await MiningService.status();

// // // // //     if (!silent) {
// // // // //       isLoading = false;
// // // // //       _safeNotify();
// // // // //     }

// // // // //     // Apply whatever the server says — inactive/null session just means
// // // // //     // isMiningActive becomes false and the UI shows the yellow Start button.
// // // // //     // Never auto-start here; the user must tap Start Mining explicitly.
// // // // //     await _applyMiningResponse(response, silent: silent);
// // // // //   }

// // // // //   Future<void> ping() async {
// // // // //     final response = await MiningService.ping();
// // // // //     await _applyMiningResponse(response, silent: true);
// // // // //   }

// // // // //   Future<void> stopMining({bool silent = false}) async {
// // // // //     if (!silent) {
// // // // //       isLoading = true;
// // // // //       errorMessage = null;
// // // // //       _safeNotify();
// // // // //     }

// // // // //     final response = await MiningService.stop();

// // // // //     if (!silent) isLoading = false;

// // // // //     if (response['success'] == true) {
// // // // //       sessionStatus = 'ended';
// // // // //       tokenMined = false;
// // // // //       _stopPingTimer();
// // // // //       _stopLocalTicker();
// // // // //       if (!silent) _safeNotify();
// // // // //       return;
// // // // //     }

// // // // //     // Stop failed — still update UI so user isn't stuck
// // // // //     if (!silent) {
// // // // //       errorMessage = (response['message'] ?? 'Unable to stop mining')
// // // // //           .toString();
// // // // //       _safeNotify();
// // // // //     }
// // // // //   }

// // // // //   // ── Ad handling ────────────────────────────────────────────────────────────

// // // // //   Future<void> watchRewardedAd() async {
// // // // //     if (!canWatchAd) {
// // // // //       if (!isRewardedAdReady) await loadRewardedAd();
// // // // //       return;
// // // // //     }

// // // // //     final ad = _rewardedAd;
// // // // //     if (ad == null) {
// // // // //       await loadRewardedAd();
// // // // //       return;
// // // // //     }

// // // // //     final userId = await ApiClient.getUserId() ?? '';

// // // // //     // Pass userId in SSV options so AdMob includes it in the SSV callback.
// // // // //     // Do NOT generate a custom rewardId here — AdMob's SSV sends its own
// // // // //     // reward_id which the backend stores. We read it from onUserEarnedReward.
// // // // //     ad.setServerSideOptions(
// // // // //       ServerSideVerificationOptions(
// // // // //         userId: userId,
// // // // //         customData: userId, // backend uses user_id param, customData is extra
// // // // //       ),
// // // // //     );

// // // // //     final dismissCompleter = Completer<void>();
// // // // //     bool earnedReward = false;

// // // // //     isWatchingAd = true;
// // // // //     errorMessage = null;
// // // // //     _safeNotify();

// // // // //     ad.fullScreenContentCallback = FullScreenContentCallback(
// // // // //       onAdDismissedFullScreenContent: (ad) {
// // // // //         ad.dispose();
// // // // //         _rewardedAd = null;
// // // // //         isRewardedAdReady = false;
// // // // //         _advanceRewardedAdUnit('ad dismissed');
// // // // //         if (!dismissCompleter.isCompleted) dismissCompleter.complete();
// // // // //         loadRewardedAd();
// // // // //       },
// // // // //       onAdFailedToShowFullScreenContent: (ad, error) {
// // // // //         ad.dispose();
// // // // //         _rewardedAd = null;
// // // // //         isRewardedAdReady = false;
// // // // //         errorMessage = 'Failed to show ad. Please try again.';
// // // // //         _advanceRewardedAdUnit('ad failed to show (${error.code})');
// // // // //         if (!dismissCompleter.isCompleted) dismissCompleter.complete();
// // // // //         loadRewardedAd();
// // // // //       },
// // // // //     );

// // // // //     await ad.show(
// // // // //       onUserEarnedReward: (ad, reward) async {
// // // // //         earnedReward = true;
// // // // //         // reward.type is the AdMob reward_id that SSV already sent to backend.
// // // // //         // reward.amount is the reward quantity. Use reward.type as rewardId
// // // // //         // so it matches what the backend stored from the SSV callback.
// // // // //         final rewardId = reward.type.isNotEmpty
// // // // //             ? reward.type
// // // // //             : _generateUuidLikeId();
// // // // //         final amount = reward.amount.toString();
// // // // //         _logMining('Ad reward earned — rewardId: $rewardId amount: $amount');
// // // // //         await _reportAdWatchedWithRetry(rewardId, amount);
// // // // //       },
// // // // //     );

// // // // //     await dismissCompleter.future;

// // // // //     isWatchingAd = false;
// // // // //     if (!earnedReward) {
// // // // //       errorMessage = 'Ad closed before reward was granted.';
// // // // //     }
// // // // //     _safeNotify();
// // // // //   }

// // // // //   Future<void> loadRewardedAd({bool resetAttempts = false}) async {
// // // // //     if (!Platform.isAndroid) {
// // // // //       errorMessage = 'Rewarded ads are only supported on Android.';
// // // // //       _safeNotify();
// // // // //       return;
// // // // //     }

// // // // //     if (isRewardedAdLoading) return;

// // // // //     _cancelAdRetryTimer();
// // // // //     if (resetAttempts) _rewardedAdAttempts.clear();

// // // // //     isRewardedAdLoading = true;
// // // // //     errorMessage = null;
// // // // //     _safeNotify();

// // // // //     final adUnitIds = _activeRewardedAdUnitIds;

// // // // //     if (adUnitIds.isEmpty) {
// // // // //       isRewardedAdLoading = false;
// // // // //       errorMessage = 'No rewarded ad units configured.';
// // // // //       _logMining('No rewarded ad units configured.');
// // // // //       _safeNotify();
// // // // //       return;
// // // // //     }

// // // // //     final startIndex = _rewardedAdUnitIndex % adUnitIds.length;

// // // // //     for (var offset = 0; offset < adUnitIds.length; offset++) {
// // // // //       final adUnitId = adUnitIds[(startIndex + offset) % adUnitIds.length];
// // // // //       final attempts = _rewardedAdAttempts[adUnitId] ?? 0;

// // // // //       if (attempts >= _maxAttemptsPerAdUnit) {
// // // // //         _logMining('Skipping ad unit after $attempts attempts: $adUnitId');
// // // // //         continue;
// // // // //       }

// // // // //       _logMining(
// // // // //         'Loading rewarded ad from unit '
// // // // //         '${adUnitIds.indexOf(adUnitId) + 1}/${adUnitIds.length}: '
// // // // //         '$adUnitId (attempt ${attempts + 1}/$_maxAttemptsPerAdUnit)',
// // // // //       );

// // // // //       final loaded = await _tryLoadRewardedAd(adUnitId);
// // // // //       if (loaded) {
// // // // //         _rewardedAdAttempts[adUnitId] = 0;
// // // // //         _adRetryCount = 0; // reset backoff on success
// // // // //         _currentRewardedAdUnitId = adUnitId;
// // // // //         _logMining('Rewarded ad loaded successfully from: $adUnitId');
// // // // //         return;
// // // // //       }

// // // // //       _rewardedAdAttempts[adUnitId] = attempts + 1;
// // // // //       _advanceRewardedAdUnit('load failed for $adUnitId');
// // // // //     }

// // // // //     isRewardedAdLoading = false;
// // // // //     isRewardedAdReady = false;
// // // // //     _logMining('All rewarded ad units failed to load.');
// // // // //     errorMessage =
// // // // //         'All rewarded ad units failed to load. Tap to retry or wait a moment.';
// // // // //     _scheduleAdRetry();
// // // // //     _safeNotify();
// // // // //   }

// // // // //   Future<bool> _tryLoadRewardedAd(String adUnitId) async {
// // // // //     final completer = Completer<bool>();
// // // // //     _currentRewardedAdUnitId = adUnitId;

// // // // //     await RewardedAd.load(
// // // // //       adUnitId: adUnitId,
// // // // //       request: const AdRequest(),
// // // // //       rewardedAdLoadCallback: RewardedAdLoadCallback(
// // // // //         onAdLoaded: (ad) {
// // // // //           _rewardedAd = ad;
// // // // //           isRewardedAdReady = true;
// // // // //           isRewardedAdLoading = false;
// // // // //           _safeNotify();
// // // // //           if (!completer.isCompleted) completer.complete(true);
// // // // //         },
// // // // //         onAdFailedToLoad: (error) {
// // // // //           _rewardedAd = null;
// // // // //           isRewardedAdReady = false;
// // // // //           errorMessage =
// // // // //               'Rewarded ad failed to load (${error.code}): ${error.message}';
// // // // //           _logMining(
// // // // //             'Load failed for $adUnitId — code ${error.code}: ${error.message}',
// // // // //           );
// // // // //           _safeNotify();
// // // // //           if (!completer.isCompleted) completer.complete(false);
// // // // //         },
// // // // //       ),
// // // // //     );

// // // // //     return completer.future;
// // // // //   }

// // // // //   // SSV is server-to-server (AdMob → backend). Flutter only calls ad-watched
// // // // //   // with the rewardId AdMob assigned. Backend matches it to the stored SSV
// // // // //   // record and increments ads_watched. We retry because SSV can arrive at the
// // // // //   // backend slightly after onUserEarnedReward fires on the client.
// // // // //   Future<void> _reportAdWatchedWithRetry(
// // // // //     String rewardId,
// // // // //     String rewardAmount,
// // // // //   ) async {
// // // // //     Map<String, dynamic> lastResponse = const <String, dynamic>{};

// // // // //     for (int attempt = 0; attempt < 5; attempt++) {
// // // // //       final adResp = await MiningService.adWatched(
// // // // //         rewardId: rewardId,
// // // // //         adUnitId: rewardedAdUnitId,
// // // // //         adNetwork: 'admob',
// // // // //       );

// // // // //       lastResponse = adResp;

// // // // //       if (adResp['success'] == true) {
// // // // //         _logMining('ad-watched success on attempt ${attempt + 1}');
// // // // //         await _handleVerifiedAdCompletion(adResp, silent: true);
// // // // //         return;
// // // // //       }

// // // // //       final code = (adResp['statusCode'] as int?) ?? 0;
// // // // //       final msg = (adResp['message'] ?? '').toString().toLowerCase();

// // // // //       // Retry if SSV hasn't arrived at the backend yet
// // // // //       final ssvNotYetArrived =
// // // // //           code == 404 ||
// // // // //           code == 409 ||
// // // // //           msg.contains('not arrived') ||
// // // // //           msg.contains('ssv') ||
// // // // //           msg.contains('not verified') ||
// // // // //           msg.contains('not found');

// // // // //       _logMining(
// // // // //         'ad-watched attempt ${attempt + 1} — code: $code msg: $msg '
// // // // //         '${ssvNotYetArrived ? "(will retry)" : "(giving up)"}',
// // // // //       );

// // // // //       if (!ssvNotYetArrived || attempt == 4) break;

// // // // //       // Increasing delays: 3s, 5s, 8s, 12s
// // // // //       const delays = [3, 5, 8, 12];
// // // // //       await Future.delayed(Duration(seconds: delays[attempt]));
// // // // //     }

// // // // //     errorMessage = (lastResponse['message'] ?? 'Unable to verify ad reward.')
// // // // //         .toString();
// // // // //     _safeNotify();
// // // // //   }

// // // // //   Future<void> _handleVerifiedAdCompletion(
// // // // //     Map<String, dynamic> response, {
// // // // //     bool silent = false,
// // // // //   }) async {
// // // // //     final previousAdsWatched = adsWatched;
// // // // //     if (response['success'] == true) {
// // // // //       await refreshStatus(silent: true);
// // // // //     } else {
// // // // //       await _applyMiningResponse(response, silent: silent);
// // // // //     }

// // // // //     if (adsWatched > previousAdsWatched) {
// // // // //       adsCompletedForBoost = adsWatched;
// // // // //       await _maybeSendBoostRequest(silent: silent);
// // // // //     }
// // // // //   }

// // // // //   Future<void> _maybeSendBoostRequest({bool silent = false}) async {
// // // // //     if (_boostSubmitted || _isBoostRequestInFlight) return;
// // // // //     if (adsCompletedForBoost < boostAdsThreshold) return;

// // // // //     _isBoostRequestInFlight = true;
// // // // //     _safeNotify();

// // // // //     final userId = await ApiClient.getUserId() ?? '';
// // // // //     final response = await MiningService.boost(
// // // // //       userId: userId,
// // // // //       adsCompleted: adsCompletedForBoost,
// // // // //       boostActive: true,
// // // // //       rewardType: 'coin',
// // // // //       tokenMultiplier: 2,
// // // // //     );

// // // // //     _isBoostRequestInFlight = false;

// // // // //     if (response['success'] == true) {
// // // // //       _boostSubmitted = true;
// // // // //       final payload = _extractDataMap(response);
// // // // //       final data = payload['data'] is Map<String, dynamic>
// // // // //           ? Map<String, dynamic>.from(payload['data'] as Map<String, dynamic>)
// // // // //           : payload;

// // // // //       boostActive = true;
// // // // //       hoursPerToken = _toDouble(data['hoursPerToken'], fallback: 12);
// // // // //       if (data['adsCompleted'] != null) {
// // // // //         adsCompletedForBoost = _toInt(data['adsCompleted']);
// // // // //       }
// // // // //       if (data['adsRemaining'] != null) {
// // // // //         adsRemaining = _toInt(data['adsRemaining']);
// // // // //       }
// // // // //       if (!silent) errorMessage = null;
// // // // //       _safeNotify();
// // // // //       return;
// // // // //     }

// // // // //     if (!silent) {
// // // // //       errorMessage = (response['message'] ?? 'Unable to apply boost')
// // // // //           .toString();
// // // // //       _safeNotify();
// // // // //     }
// // // // //   }

// // // // //   // ── Internal helpers ───────────────────────────────────────────────────────

// // // // //   String _selectRewardedAdUnitId() {
// // // // //     final units = _activeRewardedAdUnitIds;
// // // // //     if (units.isEmpty) return _testRewardedAdUnitId;
// // // // //     return units[_rewardedAdUnitIndex % units.length];
// // // // //   }

// // // // //   void _advanceRewardedAdUnit(String reason) {
// // // // //     final units = _activeRewardedAdUnitIds;
// // // // //     if (units.isEmpty) return;
// // // // //     _rewardedAdUnitIndex = (_rewardedAdUnitIndex + 1) % units.length;
// // // // //     final nextUnit = units[_rewardedAdUnitIndex];
// // // // //     _logMining('Switching to next rewarded ad unit after $reason: $nextUnit');
// // // // //   }

// // // // //   void _scheduleAdRetry() {
// // // // //     _adRetryTimer?.cancel();
// // // // //     final delay =
// // // // //         _adRetryBackoff[_adRetryCount.clamp(0, _adRetryBackoff.length - 1)];
// // // // //     _adRetryCount++;
// // // // //     _logMining('Scheduling ad retry #$_adRetryCount in ${delay.inSeconds}s');
// // // // //     _adRetryTimer = Timer(delay, () {
// // // // //       if (_isDisposed || isRewardedAdReady || isRewardedAdLoading) return;
// // // // //       _logMining('Retrying rewarded ad load (attempt $_adRetryCount).');
// // // // //       _rewardedAdAttempts.clear();
// // // // //       loadRewardedAd();
// // // // //     });
// // // // //   }

// // // // //   void _cancelAdRetryTimer() {
// // // // //     _adRetryTimer?.cancel();
// // // // //     _adRetryTimer = null;
// // // // //   }

// // // // //   void _logMining(String message) {
// // // // //     debugPrint('[MiningViewModel] $message');
// // // // //   }

// // // // //   Future<void> _applyMiningResponse(
// // // // //     Map<String, dynamic> response, {
// // // // //     bool silent = false,
// // // // //   }) async {
// // // // //     if (response['success'] != true) {
// // // // //       if (!silent) {
// // // // //         errorMessage = (response['message'] ?? 'Mining request failed')
// // // // //             .toString();
// // // // //         _safeNotify();
// // // // //       }
// // // // //       return;
// // // // //     }

// // // // //     final payload = _extractDataMap(response);
// // // // //     final data = payload['data'] is Map<String, dynamic>
// // // // //         ? Map<String, dynamic>.from(payload['data'] as Map<String, dynamic>)
// // // // //         : payload;

// // // // //     _applyConfig(
// // // // //       data['config'] is Map<String, dynamic>
// // // // //           ? Map<String, dynamic>.from(data['config'] as Map<String, dynamic>)
// // // // //           : payload,
// // // // //     );

// // // // //     progress = _toDouble(data['progress']).clamp(0, 1);
// // // // //     timeRemainingSeconds = _toInt(data['timeRemainingSeconds']);
// // // // //     // Only overwrite adsRemaining from server if the field is actually present,
// // // // //     // so a null-session response doesn't reset the count to 0.
// // // // //     if (data.containsKey('adsRemaining')) {
// // // // //       adsRemaining = _toInt(data['adsRemaining']);
// // // // //     }
// // // // //     tokenMined = _toBool(data['tokenMined']);
// // // // //     requiresRestart = _toBool(data['requiresRestart']);

// // // // //     final session = data['session'];
// // // // //     if (session is Map<String, dynamic>) {
// // // // //       sessionStatus = (session['status'] ?? sessionStatus).toString();
// // // // //       // Only update adsWatched from session if the value is present and
// // // // //       // greater-or-equal to what we already know, so a stale/null session
// // // // //       // doesn't erase locally tracked progress.
// // // // //       final serverAdsWatched = _toInt(session['adsWatched']);
// // // // //       if (serverAdsWatched >= adsWatched) adsWatched = serverAdsWatched;
// // // // //       boostActive = _toBool(session['boostActive']);
// // // // //       hoursPerToken = _toDouble(
// // // // //         session['hoursPerToken'],
// // // // //         fallback: hoursPerToken > 0 ? hoursPerToken : 24,
// // // // //       );
// // // // //       minedAmount = _toDouble(session['minedAmount']);
// // // // //       adsCompletedForBoost = adsWatched;
// // // // //     }

// // // // //     if (boostActive || adsWatched >= boostAdsThreshold) {
// // // // //       _boostSubmitted = true;
// // // // //     }

// // // // //     _startPingTimer();
// // // // //     _startLocalTicker();

// // // // //     if ((tokenMined || requiresRestart) && !_isAutoRestarting) {
// // // // //       lastMinedAt = DateTime.now();
// // // // //       _isAutoRestarting = true;

// // // // //       final restart = await MiningService.start();
// // // // //       _isAutoRestarting = false;

// // // // //       if (restart['success'] == true) {
// // // // //         final restartedPayload = _extractDataMap(restart);
// // // // //         final restartedData = restartedPayload['data'] is Map<String, dynamic>
// // // // //             ? Map<String, dynamic>.from(
// // // // //                 restartedPayload['data'] as Map<String, dynamic>,
// // // // //               )
// // // // //             : restartedPayload;

// // // // //         progress = _toDouble(restartedData['progress']).clamp(0, 1);
// // // // //         timeRemainingSeconds = _toInt(restartedData['timeRemainingSeconds']);
// // // // //         adsRemaining = _toInt(restartedData['adsRemaining']);
// // // // //         tokenMined = _toBool(restartedData['tokenMined']);
// // // // //         requiresRestart = _toBool(restartedData['requiresRestart']);

// // // // //         // Reset boost tracking for the new cycle
// // // // //         _boostSubmitted = false;
// // // // //         adsCompletedForBoost = 0;
// // // // //       }
// // // // //     }

// // // // //     _safeNotify();
// // // // //   }

// // // // //   Map<String, dynamic> _extractDataMap(Map<String, dynamic> response) {
// // // // //     final payload = response['data'];
// // // // //     if (payload is Map<String, dynamic>) {
// // // // //       return Map<String, dynamic>.from(payload);
// // // // //     }
// // // // //     return <String, dynamic>{};
// // // // //   }

// // // // //   void _applyConfig(Map<String, dynamic> map) {
// // // // //     if (map.isEmpty) return;
// // // // //     baseHoursPerToken = _toInt(
// // // // //       map['baseHoursPerToken'],
// // // // //       fallback: baseHoursPerToken,
// // // // //     );
// // // // //     boostHoursPerToken = _toInt(
// // // // //       map['boostHoursPerToken'],
// // // // //       fallback: boostHoursPerToken,
// // // // //     );
// // // // //     adsPerCycle = _toInt(map['adsPerCycle'], fallback: adsPerCycle);
// // // // //     boostAdsThreshold = _toInt(
// // // // //       map['boostAdsThreshold'],
// // // // //       fallback: boostAdsThreshold,
// // // // //     );
// // // // //     sessionIdleGraceSeconds = _toInt(
// // // // //       map['sessionIdleGraceSeconds'],
// // // // //       fallback: sessionIdleGraceSeconds,
// // // // //     );
// // // // //     isConfigActive = map['isActive'] is bool
// // // // //         ? map['isActive'] as bool
// // // // //         : isConfigActive;
// // // // //   }

// // // // //   // ── Debug helpers (no-ops in release) ─────────────────────────────────────

// // // // //   Future<void> debugSimulateAdCompleted() async {
// // // // //     if (!kDebugMode) return;
// // // // //     final fakeResponse = <String, dynamic>{
// // // // //       'success': true,
// // // // //       'message': 'Debug ad completed',
// // // // //       'data': {
// // // // //         'adsWatched': adsWatched + 1,
// // // // //         'adsRemaining': (adsRemaining - 1).clamp(0, adsPerCycle),
// // // // //         'boostActive': adsWatched + 1 >= boostAdsThreshold,
// // // // //         'hoursPerToken': (adsWatched + 1 >= boostAdsThreshold) ? 12 : 24,
// // // // //         'session': {
// // // // //           'status': sessionStatus,
// // // // //           'adsWatched': adsWatched + 1,
// // // // //           'boostActive': adsWatched + 1 >= boostAdsThreshold,
// // // // //           'hoursPerToken': (adsWatched + 1 >= boostAdsThreshold) ? 12 : 24,
// // // // //           'minedAmount': minedAmount,
// // // // //         },
// // // // //       },
// // // // //     };
// // // // //     await _handleVerifiedAdCompletion(fakeResponse, silent: false);
// // // // //   }

// // // // //   // ── Timers ─────────────────────────────────────────────────────────────────

// // // // //   void _startPingTimer() {
// // // // //     _pingTimer?.cancel();
// // // // //     _pingTimer = Timer.periodic(const Duration(seconds: 45), (_) => ping());
// // // // //   }

// // // // //   void _stopPingTimer() {
// // // // //     _pingTimer?.cancel();
// // // // //     _pingTimer = null;
// // // // //   }

// // // // //   void _startLocalTicker() {
// // // // //     _localTickTimer?.cancel();
// // // // //     _localTickTimer = Timer.periodic(const Duration(seconds: 1), (_) {
// // // // //       if (timeRemainingSeconds <= 0) return;
// // // // //       timeRemainingSeconds = (timeRemainingSeconds - 1).clamp(0, 1 << 30);
// // // // //       final cycleSeconds = (hoursPerToken * 3600).round();
// // // // //       if (cycleSeconds > 0) {
// // // // //         progress = (1 - (timeRemainingSeconds / cycleSeconds)).clamp(0, 1);
// // // // //       }
// // // // //       _safeNotify();
// // // // //     });
// // // // //   }

// // // // //   void _stopLocalTicker() {
// // // // //     _localTickTimer?.cancel();
// // // // //     _localTickTimer = null;
// // // // //   }

// // // // //   void _disposeRewardedAd() {
// // // // //     _rewardedAd?.dispose();
// // // // //     _rewardedAd = null;
// // // // //     isRewardedAdReady = false;
// // // // //   }

// // // // //   // ── Utilities ──────────────────────────────────────────────────────────────

// // // // //   String _generateUuidLikeId() {
// // // // //     final random = Random();
// // // // //     String block(int length) {
// // // // //       const chars = '0123456789abcdef';
// // // // //       return List<String>.generate(
// // // // //         length,
// // // // //         (_) => chars[random.nextInt(chars.length)],
// // // // //       ).join();
// // // // //     }

// // // // //     return '${block(8)}-${block(4)}-${block(4)}-${block(4)}-${block(12)}';
// // // // //   }

// // // // //   int _toInt(dynamic value, {int fallback = 0}) {
// // // // //     if (value is int) return value;
// // // // //     if (value is num) return value.toInt();
// // // // //     return int.tryParse(value?.toString() ?? '') ?? fallback;
// // // // //   }

// // // // //   double _toDouble(dynamic value, {double fallback = 0}) {
// // // // //     if (value is double) return value;
// // // // //     if (value is num) return value.toDouble();
// // // // //     return double.tryParse(value?.toString() ?? '') ?? fallback;
// // // // //   }

// // // // //   bool _toBool(dynamic value) {
// // // // //     if (value is bool) return value;
// // // // //     final text = value?.toString().toLowerCase();
// // // // //     return text == 'true' || text == '1';
// // // // //   }

// // // // //   String formatDuration() {
// // // // //     final hours = timeRemainingSeconds ~/ 3600;
// // // // //     final minutes = (timeRemainingSeconds % 3600) ~/ 60;
// // // // //     final seconds = timeRemainingSeconds % 60;
// // // // //     String two(int v) => v.toString().padLeft(2, '0');
// // // // //     return '${two(hours)}:${two(minutes)}:${two(seconds)}';
// // // // //   }

// // // // //   @override
// // // // //   void dispose() {
// // // // //     _isDisposed = true;
// // // // //     _stopPingTimer();
// // // // //     _stopLocalTicker();
// // // // //     _cancelAdRetryTimer();
// // // // //     _disposeRewardedAd();
// // // // //     super.dispose();
// // // // //   }

// // // // //   void _safeNotify() {
// // // // //     if (_isDisposed) return;
// // // // //     notifyListeners();
// // // // //   }
// // // // // }
// // // // import 'dart:async';
// // // // import 'dart:io';
// // // // import 'dart:math';

// // // // import 'package:apex_investment_project/services/api_client.dart';
// // // // import 'package:apex_investment_project/services/mining_service.dart';
// // // // import 'package:flutter/foundation.dart';
// // // // import 'package:flutter/material.dart';
// // // // import 'package:google_mobile_ads/google_mobile_ads.dart';

// // // // class MiningViewModel extends ChangeNotifier {
// // // //   // ── Ad Unit IDs ────────────────────────────────────────────────────────────
// // // //   static const List<String> _productionRewardedAdUnitIds = [
// // // //     'ca-app-pub-7142115583651872/9600992182',
// // // //     'ca-app-pub-7142115583651872/1389924706',
// // // //     'ca-app-pub-7142115583651872/1198353019',
// // // //     'ca-app-pub-7142115583651872/7228197444',
// // // //     'ca-app-pub-7142115583651872/4602034106',
// // // //   ];
// // // //   static const String _testRewardedAdUnitId =
// // // //       'ca-app-pub-3940256099942544/5224354917';

// // // //   // ── Always use production ads (even in debug/test builds) ─────────────────
// // // //   static const bool _useProductionRewardedAdsInDebug = true;

// // // //   // ── Ad rotation state ──────────────────────────────────────────────────────
// // // //   String? _currentRewardedAdUnitId;
// // // //   int _rewardedAdUnitIndex = 0;
// // // //   final Map<String, int> _rewardedAdAttempts = <String, int>{};
// // // //   static const int _maxAttemptsPerAdUnit = 3;
// // // //   // Exponential backoff: 60s → 2min → 5min → 10min after repeated no-fill
// // // //   static const List<Duration> _adRetryBackoff = [
// // // //     Duration(seconds: 60),
// // // //     Duration(minutes: 2),
// // // //     Duration(minutes: 5),
// // // //     Duration(minutes: 10),
// // // //   ];
// // // //   int _adRetryCount = 0;

// // // //   String get rewardedAdUnitId =>
// // // //       _currentRewardedAdUnitId ?? _selectRewardedAdUnitId();

// // // //   // ── Config (fetched from /api/mining/config) ───────────────────────────────
// // // //   int baseHoursPerToken = 24;
// // // //   int boostHoursPerToken = 12;
// // // //   int adsPerCycle = 5;
// // // //   int boostAdsThreshold = 5;
// // // //   int sessionIdleGraceSeconds = 120;
// // // //   bool isConfigActive = true;

// // // //   // ── Mining state ───────────────────────────────────────────────────────────
// // // //   double progress = 0;
// // // //   int timeRemainingSeconds = 0;
// // // //   int adsRemaining = 0;
// // // //   bool tokenMined = false;
// // // //   bool requiresRestart = false;

// // // //   bool boostActive = false;
// // // //   int adsWatched = 0;
// // // //   int adsCompletedForBoost = 0;
// // // //   double hoursPerToken = 24;
// // // //   double minedAmount = 0;
// // // //   String sessionStatus = 'idle';

// // // //   // ── UI state ───────────────────────────────────────────────────────────────
// // // //   bool isLoading = false;
// // // //   bool isWatchingAd = false;
// // // //   bool isRewardedAdLoading = false;
// // // //   bool isRewardedAdReady = false;
// // // //   String? errorMessage;

// // // //   DateTime? lastMinedAt;

// // // //   // ── Internal ───────────────────────────────────────────────────────────────
// // // //   Timer? _pingTimer;
// // // //   Timer? _localTickTimer;
// // // //   Timer? _adRetryTimer;
// // // //   RewardedAd? _rewardedAd;
// // // //   bool _isInitialized = false;
// // // //   bool _isDisposed = false;
// // // //   bool _isAutoRestarting = false;
// // // //   bool _isBoostRequestInFlight = false;
// // // //   bool _boostSubmitted = false;

// // // //   // Only set in dev/local testing — never set in production builds.
// // // //   String? admobDevSecret;

// // // //   // ── Computed ───────────────────────────────────────────────────────────────

// // // //   /// True when the server session is actively running.
// // // //   /// Drives Start button appearance: green "Mining Active" vs yellow "Start Mining".
// // // //   bool get isMiningActive =>
// // // //       sessionStatus == 'active' && !tokenMined && !requiresRestart;

// // // //   bool get canWatchAd => adsRemaining > 0 && isRewardedAdReady && !isWatchingAd;

// // // //   bool get canRetryAdLoad =>
// // // //       adsRemaining > 0 &&
// // // //       !isRewardedAdReady &&
// // // //       !isRewardedAdLoading &&
// // // //       !isWatchingAd;

// // // //   List<String> get _activeRewardedAdUnitIds {
// // // //     // Use production ad units always (flag set to true above).
// // // //     // The test unit is kept as fallback only if the production list is somehow empty.
// // // //     if (kDebugMode && !_useProductionRewardedAdsInDebug) {
// // // //       return <String>[_testRewardedAdUnitId];
// // // //     }
// // // //     return List<String>.from(_productionRewardedAdUnitIds);
// // // //   }

// // // //   // ── Lifecycle ──────────────────────────────────────────────────────────────

// // // //   Future<void> onScreenVisible() async {
// // // //     _rewardedAdAttempts.clear();
// // // //     _cancelAdRetryTimer();

// // // //     if (!_isInitialized) {
// // // //       _isInitialized = true;
// // // //       await fetchConfig();
// // // //       // Only check status — never auto-start. User must tap "Start Mining".
// // // //       await refreshStatus(silent: true);
// // // //       await loadRewardedAd();
// // // //       return;
// // // //     }

// // // //     await refreshStatus(silent: true);
// // // //     _startPingTimer();
// // // //     _startLocalTicker();

// // // //     if (!isRewardedAdReady) {
// // // //       await loadRewardedAd();
// // // //     }
// // // //   }

// // // //   Future<void> onScreenHidden() async {
// // // //     _stopPingTimer();
// // // //     _stopLocalTicker();
// // // //     _cancelAdRetryTimer();
// // // //     _disposeRewardedAd();
// // // //     // Do not call stop — mining continues server-side.
// // // //     // Progress is preserved; ping timer resumes on next screen open.
// // // //   }

// // // //   Future<void> onAppLifecycleChanged(AppLifecycleState state) async {
// // // //     if (state == AppLifecycleState.resumed) {
// // // //       await refreshStatus(silent: true);
// // // //       _startPingTimer();
// // // //       _startLocalTicker();
// // // //       if (!isRewardedAdReady && !isRewardedAdLoading) {
// // // //         await loadRewardedAd();
// // // //       }
// // // //       return;
// // // //     }

// // // //     if (state == AppLifecycleState.inactive ||
// // // //         state == AppLifecycleState.paused ||
// // // //         state == AppLifecycleState.detached) {
// // // //       _stopPingTimer();
// // // //       _stopLocalTicker();
// // // //       // Mining continues on the server — don't auto-stop.
// // // //     }
// // // //   }

// // // //   // ── API calls ──────────────────────────────────────────────────────────────

// // // //   Future<void> fetchConfig({bool silent = false}) async {
// // // //     if (!silent) {
// // // //       isLoading = true;
// // // //       errorMessage = null;
// // // //       _safeNotify();
// // // //     }

// // // //     final response = await MiningService.fetchConfig();
// // // //     if (response['success'] == true) {
// // // //       final payload = _extractDataMap(response);
// // // //       _applyConfig(payload);
// // // //       if (!silent) {
// // // //         isLoading = false;
// // // //         _safeNotify();
// // // //       }
// // // //       return;
// // // //     }

// // // //     if (!silent) {
// // // //       isLoading = false;
// // // //       errorMessage = (response['message'] ?? 'Unable to fetch mining config')
// // // //           .toString();
// // // //       _safeNotify();
// // // //     }
// // // //   }

// // // //   Future<void> startOrResumeMining({bool silent = false}) async {
// // // //     if (!silent) {
// // // //       isLoading = true;
// // // //       errorMessage = null;
// // // //       _safeNotify();
// // // //     }

// // // //     final response = await MiningService.start();

// // // //     if (response['success'] == true) {
// // // //       // Reset boost tracking for a fresh cycle
// // // //       _boostSubmitted = false;
// // // //       adsCompletedForBoost = 0;
// // // //     }

// // // //     await _applyMiningResponse(response, silent: silent);

// // // //     // Explicitly start timers — _applyMiningResponse only starts them
// // // //     // when sessionStatus == 'active', which is set during applyMiningResponse.
// // // //     // Calling again here is safe (they cancel-and-restart).
// // // //     if (sessionStatus == 'active') {
// // // //       _startPingTimer();
// // // //       _startLocalTicker();
// // // //     }

// // // //     if (!silent) {
// // // //       isLoading = false;
// // // //       _safeNotify();
// // // //     }
// // // //   }

// // // //   Future<void> refreshStatus({bool silent = false}) async {
// // // //     if (!silent) {
// // // //       isLoading = true;
// // // //       errorMessage = null;
// // // //       _safeNotify();
// // // //     }

// // // //     final response = await MiningService.status();

// // // //     if (!silent) {
// // // //       isLoading = false;
// // // //       _safeNotify();
// // // //     }

// // // //     // Apply whatever the server says — inactive/null session just means
// // // //     // isMiningActive becomes false and the UI shows the yellow Start button.
// // // //     // Never auto-start here; the user must tap Start Mining explicitly.
// // // //     await _applyMiningResponse(response, silent: silent);
// // // //   }

// // // //   Future<void> ping() async {
// // // //     final response = await MiningService.ping();
// // // //     await _applyMiningResponse(response, silent: true);
// // // //   }

// // // //   Future<void> stopMining({bool silent = false}) async {
// // // //     if (!silent) {
// // // //       isLoading = true;
// // // //       errorMessage = null;
// // // //       _safeNotify();
// // // //     }

// // // //     final response = await MiningService.stop();

// // // //     if (!silent) isLoading = false;

// // // //     if (response['success'] == true) {
// // // //       sessionStatus = 'ended';
// // // //       tokenMined = false;
// // // //       requiresRestart = false;
// // // //       // Reset boost so next cycle starts clean
// // // //       _boostSubmitted = false;
// // // //       adsCompletedForBoost = 0;
// // // //       adsWatched = 0;
// // // //       adsRemaining = adsPerCycle;
// // // //       _stopPingTimer();
// // // //       _stopLocalTicker();
// // // //       if (!silent) _safeNotify();
// // // //       return;
// // // //     }

// // // //     // Stop failed — still update UI so user isn't stuck
// // // //     if (!silent) {
// // // //       errorMessage = (response['message'] ?? 'Unable to stop mining')
// // // //           .toString();
// // // //       _safeNotify();
// // // //     }
// // // //   }

// // // //   // ── Ad handling ────────────────────────────────────────────────────────────

// // // //   Future<void> watchRewardedAd() async {
// // // //     if (!canWatchAd) {
// // // //       if (!isRewardedAdReady) await loadRewardedAd();
// // // //       return;
// // // //     }

// // // //     final ad = _rewardedAd;
// // // //     if (ad == null) {
// // // //       await loadRewardedAd();
// // // //       return;
// // // //     }

// // // //     final userId = await ApiClient.getUserId() ?? '';

// // // //     // Pass userId in SSV options so AdMob includes it in the SSV callback.
// // // //     // Do NOT generate a custom rewardId here — AdMob's SSV sends its own
// // // //     // reward_id which the backend stores. We read it from onUserEarnedReward.
// // // //     ad.setServerSideOptions(
// // // //       ServerSideVerificationOptions(
// // // //         userId: userId,
// // // //         customData: userId, // backend uses user_id param, customData is extra
// // // //       ),
// // // //     );

// // // //     final dismissCompleter = Completer<void>();
// // // //     bool earnedReward = false;

// // // //     isWatchingAd = true;
// // // //     errorMessage = null;
// // // //     _safeNotify();

// // // //     ad.fullScreenContentCallback = FullScreenContentCallback(
// // // //       onAdDismissedFullScreenContent: (ad) {
// // // //         ad.dispose();
// // // //         _rewardedAd = null;
// // // //         isRewardedAdReady = false;
// // // //         _advanceRewardedAdUnit('ad dismissed');
// // // //         if (!dismissCompleter.isCompleted) dismissCompleter.complete();
// // // //         loadRewardedAd();
// // // //       },
// // // //       onAdFailedToShowFullScreenContent: (ad, error) {
// // // //         ad.dispose();
// // // //         _rewardedAd = null;
// // // //         isRewardedAdReady = false;
// // // //         errorMessage = 'Failed to show ad. Please try again.';
// // // //         _advanceRewardedAdUnit('ad failed to show (${error.code})');
// // // //         if (!dismissCompleter.isCompleted) dismissCompleter.complete();
// // // //         loadRewardedAd();
// // // //       },
// // // //     );

// // // //     await ad.show(
// // // //       onUserEarnedReward: (ad, reward) async {
// // // //         earnedReward = true;
// // // //         // reward.type is the AdMob reward_id that SSV already sent to backend.
// // // //         // reward.amount is the reward quantity. Use reward.type as rewardId
// // // //         // so it matches what the backend stored from the SSV callback.
// // // //         final rewardId = reward.type.isNotEmpty
// // // //             ? reward.type
// // // //             : _generateUuidLikeId();
// // // //         final amount = reward.amount.toString();
// // // //         _logMining('Ad reward earned — rewardId: $rewardId amount: $amount');
// // // //         await _reportAdWatchedWithRetry(rewardId, amount);
// // // //       },
// // // //     );

// // // //     await dismissCompleter.future;

// // // //     isWatchingAd = false;
// // // //     if (!earnedReward) {
// // // //       errorMessage = 'Ad closed before reward was granted.';
// // // //     }
// // // //     _safeNotify();
// // // //   }

// // // //   Future<void> loadRewardedAd({bool resetAttempts = false}) async {
// // // //     if (!Platform.isAndroid) {
// // // //       errorMessage = 'Rewarded ads are only supported on Android.';
// // // //       _safeNotify();
// // // //       return;
// // // //     }

// // // //     if (isRewardedAdLoading) return;

// // // //     _cancelAdRetryTimer();
// // // //     if (resetAttempts) _rewardedAdAttempts.clear();

// // // //     isRewardedAdLoading = true;
// // // //     errorMessage = null;
// // // //     _safeNotify();

// // // //     final adUnitIds = _activeRewardedAdUnitIds;

// // // //     if (adUnitIds.isEmpty) {
// // // //       isRewardedAdLoading = false;
// // // //       errorMessage = 'No rewarded ad units configured.';
// // // //       _logMining('No rewarded ad units configured.');
// // // //       _safeNotify();
// // // //       return;
// // // //     }

// // // //     final startIndex = _rewardedAdUnitIndex % adUnitIds.length;

// // // //     for (var offset = 0; offset < adUnitIds.length; offset++) {
// // // //       final adUnitId = adUnitIds[(startIndex + offset) % adUnitIds.length];
// // // //       final attempts = _rewardedAdAttempts[adUnitId] ?? 0;

// // // //       if (attempts >= _maxAttemptsPerAdUnit) {
// // // //         _logMining('Skipping ad unit after $attempts attempts: $adUnitId');
// // // //         continue;
// // // //       }

// // // //       _logMining(
// // // //         'Loading rewarded ad from unit '
// // // //         '${adUnitIds.indexOf(adUnitId) + 1}/${adUnitIds.length}: '
// // // //         '$adUnitId (attempt ${attempts + 1}/$_maxAttemptsPerAdUnit)',
// // // //       );

// // // //       final loaded = await _tryLoadRewardedAd(adUnitId);
// // // //       if (loaded) {
// // // //         _rewardedAdAttempts[adUnitId] = 0;
// // // //         _adRetryCount = 0; // reset backoff on success
// // // //         _currentRewardedAdUnitId = adUnitId;
// // // //         _logMining('Rewarded ad loaded successfully from: $adUnitId');
// // // //         return;
// // // //       }

// // // //       _rewardedAdAttempts[adUnitId] = attempts + 1;
// // // //       _advanceRewardedAdUnit('load failed for $adUnitId');
// // // //     }

// // // //     isRewardedAdLoading = false;
// // // //     isRewardedAdReady = false;
// // // //     _logMining('All rewarded ad units failed to load.');
// // // //     errorMessage =
// // // //         'All rewarded ad units failed to load. Tap to retry or wait a moment.';
// // // //     _scheduleAdRetry();
// // // //     _safeNotify();
// // // //   }

// // // //   Future<bool> _tryLoadRewardedAd(String adUnitId) async {
// // // //     final completer = Completer<bool>();
// // // //     _currentRewardedAdUnitId = adUnitId;

// // // //     await RewardedAd.load(
// // // //       adUnitId: adUnitId,
// // // //       request: const AdRequest(),
// // // //       rewardedAdLoadCallback: RewardedAdLoadCallback(
// // // //         onAdLoaded: (ad) {
// // // //           _rewardedAd = ad;
// // // //           isRewardedAdReady = true;
// // // //           isRewardedAdLoading = false;
// // // //           _safeNotify();
// // // //           if (!completer.isCompleted) completer.complete(true);
// // // //         },
// // // //         onAdFailedToLoad: (error) {
// // // //           _rewardedAd = null;
// // // //           isRewardedAdReady = false;
// // // //           errorMessage =
// // // //               'Rewarded ad failed to load (${error.code}): ${error.message}';
// // // //           _logMining(
// // // //             'Load failed for $adUnitId — code ${error.code}: ${error.message}',
// // // //           );
// // // //           _safeNotify();
// // // //           if (!completer.isCompleted) completer.complete(false);
// // // //         },
// // // //       ),
// // // //     );

// // // //     return completer.future;
// // // //   }

// // // //   // SSV is server-to-server (AdMob → backend). Flutter only calls ad-watched
// // // //   // with the rewardId AdMob assigned. Backend matches it to the stored SSV
// // // //   // record and increments ads_watched. We retry because SSV can arrive at the
// // // //   // backend slightly after onUserEarnedReward fires on the client.
// // // //   Future<void> _reportAdWatchedWithRetry(
// // // //     String rewardId,
// // // //     String rewardAmount,
// // // //   ) async {
// // // //     Map<String, dynamic> lastResponse = const <String, dynamic>{};

// // // //     for (int attempt = 0; attempt < 5; attempt++) {
// // // //       final adResp = await MiningService.adWatched(
// // // //         rewardId: rewardId,
// // // //         adUnitId: rewardedAdUnitId,
// // // //         adNetwork: 'admob',
// // // //       );

// // // //       lastResponse = adResp;

// // // //       if (adResp['success'] == true) {
// // // //         _logMining('ad-watched success on attempt ${attempt + 1}');
// // // //         await _handleVerifiedAdCompletion(adResp, silent: true);
// // // //         return;
// // // //       }

// // // //       final code = (adResp['statusCode'] as int?) ?? 0;
// // // //       final msg = (adResp['message'] ?? '').toString().toLowerCase();

// // // //       // Retry if SSV hasn't arrived at the backend yet
// // // //       final ssvNotYetArrived =
// // // //           code == 404 ||
// // // //           code == 409 ||
// // // //           msg.contains('not arrived') ||
// // // //           msg.contains('ssv') ||
// // // //           msg.contains('not verified') ||
// // // //           msg.contains('not found');

// // // //       _logMining(
// // // //         'ad-watched attempt ${attempt + 1} — code: $code msg: $msg '
// // // //         '${ssvNotYetArrived ? "(will retry)" : "(giving up)"}',
// // // //       );

// // // //       if (!ssvNotYetArrived || attempt == 4) break;

// // // //       // Increasing delays: 3s, 5s, 8s, 12s
// // // //       const delays = [3, 5, 8, 12];
// // // //       await Future.delayed(Duration(seconds: delays[attempt]));
// // // //     }

// // // //     errorMessage = (lastResponse['message'] ?? 'Unable to verify ad reward.')
// // // //         .toString();
// // // //     _safeNotify();
// // // //   }

// // // //   Future<void> _handleVerifiedAdCompletion(
// // // //     Map<String, dynamic> response, {
// // // //     bool silent = false,
// // // //   }) async {
// // // //     final previousAdsWatched = adsWatched;
// // // //     if (response['success'] == true) {
// // // //       await refreshStatus(silent: true);
// // // //     } else {
// // // //       await _applyMiningResponse(response, silent: silent);
// // // //     }

// // // //     if (adsWatched > previousAdsWatched) {
// // // //       adsCompletedForBoost = adsWatched;
// // // //       await _maybeSendBoostRequest(silent: silent);
// // // //     }
// // // //   }

// // // //   Future<void> _maybeSendBoostRequest({bool silent = false}) async {
// // // //     if (_boostSubmitted || _isBoostRequestInFlight) return;
// // // //     if (adsCompletedForBoost < boostAdsThreshold) return;

// // // //     _isBoostRequestInFlight = true;
// // // //     _safeNotify();

// // // //     final userId = await ApiClient.getUserId() ?? '';
// // // //     final response = await MiningService.boost(
// // // //       userId: userId,
// // // //       adsCompleted: adsCompletedForBoost,
// // // //       boostActive: true,
// // // //       rewardType: 'coin',
// // // //       tokenMultiplier: 2,
// // // //     );

// // // //     _isBoostRequestInFlight = false;

// // // //     if (response['success'] == true) {
// // // //       _boostSubmitted = true;
// // // //       final payload = _extractDataMap(response);
// // // //       final data = payload['data'] is Map<String, dynamic>
// // // //           ? Map<String, dynamic>.from(payload['data'] as Map<String, dynamic>)
// // // //           : payload;

// // // //       boostActive = true;
// // // //       hoursPerToken = _toDouble(data['hoursPerToken'], fallback: 12);
// // // //       if (data['adsCompleted'] != null) {
// // // //         adsCompletedForBoost = _toInt(data['adsCompleted']);
// // // //       }
// // // //       if (data['adsRemaining'] != null) {
// // // //         adsRemaining = _toInt(data['adsRemaining']);
// // // //       }
// // // //       if (!silent) errorMessage = null;
// // // //       _safeNotify();
// // // //       return;
// // // //     }

// // // //     if (!silent) {
// // // //       errorMessage = (response['message'] ?? 'Unable to apply boost')
// // // //           .toString();
// // // //       _safeNotify();
// // // //     }
// // // //   }

// // // //   // ── Internal helpers ───────────────────────────────────────────────────────

// // // //   String _selectRewardedAdUnitId() {
// // // //     final units = _activeRewardedAdUnitIds;
// // // //     if (units.isEmpty) return _testRewardedAdUnitId;
// // // //     return units[_rewardedAdUnitIndex % units.length];
// // // //   }

// // // //   void _advanceRewardedAdUnit(String reason) {
// // // //     final units = _activeRewardedAdUnitIds;
// // // //     if (units.isEmpty) return;
// // // //     _rewardedAdUnitIndex = (_rewardedAdUnitIndex + 1) % units.length;
// // // //     final nextUnit = units[_rewardedAdUnitIndex];
// // // //     _logMining('Switching to next rewarded ad unit after $reason: $nextUnit');
// // // //   }

// // // //   void _scheduleAdRetry() {
// // // //     _adRetryTimer?.cancel();
// // // //     final delay =
// // // //         _adRetryBackoff[_adRetryCount.clamp(0, _adRetryBackoff.length - 1)];
// // // //     _adRetryCount++;
// // // //     _logMining('Scheduling ad retry #$_adRetryCount in ${delay.inSeconds}s');
// // // //     _adRetryTimer = Timer(delay, () {
// // // //       if (_isDisposed || isRewardedAdReady || isRewardedAdLoading) return;
// // // //       _logMining('Retrying rewarded ad load (attempt $_adRetryCount).');
// // // //       _rewardedAdAttempts.clear();
// // // //       loadRewardedAd();
// // // //     });
// // // //   }

// // // //   void _cancelAdRetryTimer() {
// // // //     _adRetryTimer?.cancel();
// // // //     _adRetryTimer = null;
// // // //   }

// // // //   void _logMining(String message) {
// // // //     debugPrint('[MiningViewModel] $message');
// // // //   }

// // // //   Future<void> _applyMiningResponse(
// // // //     Map<String, dynamic> response, {
// // // //     bool silent = false,
// // // //   }) async {
// // // //     if (response['success'] != true) {
// // // //       if (!silent) {
// // // //         errorMessage = (response['message'] ?? 'Mining request failed')
// // // //             .toString();
// // // //         _safeNotify();
// // // //       }
// // // //       return;
// // // //     }

// // // //     final payload = _extractDataMap(response);
// // // //     final data = payload['data'] is Map<String, dynamic>
// // // //         ? Map<String, dynamic>.from(payload['data'] as Map<String, dynamic>)
// // // //         : payload;

// // // //     _applyConfig(
// // // //       data['config'] is Map<String, dynamic>
// // // //           ? Map<String, dynamic>.from(data['config'] as Map<String, dynamic>)
// // // //           : payload,
// // // //     );

// // // //     progress = _toDouble(data['progress']).clamp(0, 1);
// // // //     timeRemainingSeconds = _toInt(data['timeRemainingSeconds']);
// // // //     // Only overwrite adsRemaining from server if the field is actually present,
// // // //     // so a null-session response doesn't reset the count to 0.
// // // //     if (data.containsKey('adsRemaining')) {
// // // //       adsRemaining = _toInt(data['adsRemaining']);
// // // //     }
// // // //     tokenMined = _toBool(data['tokenMined']);
// // // //     requiresRestart = _toBool(data['requiresRestart']);

// // // //     final session = data['session'];
// // // //     if (session is Map<String, dynamic>) {
// // // //       sessionStatus = (session['status'] ?? sessionStatus).toString();
// // // //       // Only update adsWatched from session if the value is present and
// // // //       // greater-or-equal to what we already know, so a stale/null session
// // // //       // doesn't erase locally tracked progress.
// // // //       final serverAdsWatched = _toInt(session['adsWatched']);
// // // //       if (serverAdsWatched >= adsWatched) adsWatched = serverAdsWatched;
// // // //       boostActive = _toBool(session['boostActive']);
// // // //       hoursPerToken = _toDouble(
// // // //         session['hoursPerToken'],
// // // //         fallback: hoursPerToken > 0 ? hoursPerToken : 24,
// // // //       );
// // // //       minedAmount = _toDouble(session['minedAmount']);
// // // //       adsCompletedForBoost = adsWatched;
// // // //     }

// // // //     if (boostActive || adsWatched >= boostAdsThreshold) {
// // // //       _boostSubmitted = true;
// // // //     }

// // // //     // Only run timers when the session is actually active.
// // // //     // Never start them on a plain status check or when mining is stopped.
// // // //     if (sessionStatus == 'active') {
// // // //       _startPingTimer();
// // // //       _startLocalTicker();
// // // //     } else {
// // // //       _stopPingTimer();
// // // //       _stopLocalTicker();
// // // //     }

// // // //     // Token mined: record it for the UI banner but do NOT auto-restart.
// // // //     // The user must tap Start Mining again to begin a new cycle.
// // // //     if (tokenMined || requiresRestart) {
// // // //       lastMinedAt = DateTime.now();
// // // //       _stopPingTimer();
// // // //       _stopLocalTicker();
// // // //     }

// // // //     _safeNotify();
// // // //   }

// // // //   Map<String, dynamic> _extractDataMap(Map<String, dynamic> response) {
// // // //     final payload = response['data'];
// // // //     if (payload is Map<String, dynamic>) {
// // // //       return Map<String, dynamic>.from(payload);
// // // //     }
// // // //     return <String, dynamic>{};
// // // //   }

// // // //   void _applyConfig(Map<String, dynamic> map) {
// // // //     if (map.isEmpty) return;
// // // //     baseHoursPerToken = _toInt(
// // // //       map['baseHoursPerToken'],
// // // //       fallback: baseHoursPerToken,
// // // //     );
// // // //     boostHoursPerToken = _toInt(
// // // //       map['boostHoursPerToken'],
// // // //       fallback: boostHoursPerToken,
// // // //     );
// // // //     adsPerCycle = _toInt(map['adsPerCycle'], fallback: adsPerCycle);
// // // //     boostAdsThreshold = _toInt(
// // // //       map['boostAdsThreshold'],
// // // //       fallback: boostAdsThreshold,
// // // //     );
// // // //     sessionIdleGraceSeconds = _toInt(
// // // //       map['sessionIdleGraceSeconds'],
// // // //       fallback: sessionIdleGraceSeconds,
// // // //     );
// // // //     isConfigActive = map['isActive'] is bool
// // // //         ? map['isActive'] as bool
// // // //         : isConfigActive;
// // // //   }

// // // //   // ── Debug helpers (no-ops in release) ─────────────────────────────────────

// // // //   Future<void> debugSimulateAdCompleted() async {
// // // //     if (!kDebugMode) return;
// // // //     final fakeResponse = <String, dynamic>{
// // // //       'success': true,
// // // //       'message': 'Debug ad completed',
// // // //       'data': {
// // // //         'adsWatched': adsWatched + 1,
// // // //         'adsRemaining': (adsRemaining - 1).clamp(0, adsPerCycle),
// // // //         'boostActive': adsWatched + 1 >= boostAdsThreshold,
// // // //         'hoursPerToken': (adsWatched + 1 >= boostAdsThreshold) ? 12 : 24,
// // // //         'session': {
// // // //           'status': sessionStatus,
// // // //           'adsWatched': adsWatched + 1,
// // // //           'boostActive': adsWatched + 1 >= boostAdsThreshold,
// // // //           'hoursPerToken': (adsWatched + 1 >= boostAdsThreshold) ? 12 : 24,
// // // //           'minedAmount': minedAmount,
// // // //         },
// // // //       },
// // // //     };
// // // //     await _handleVerifiedAdCompletion(fakeResponse, silent: false);
// // // //   }

// // // //   // ── Timers ─────────────────────────────────────────────────────────────────

// // // //   void _startPingTimer() {
// // // //     _pingTimer?.cancel();
// // // //     _pingTimer = Timer.periodic(const Duration(seconds: 45), (_) => ping());
// // // //   }

// // // //   void _stopPingTimer() {
// // // //     _pingTimer?.cancel();
// // // //     _pingTimer = null;
// // // //   }

// // // //   void _startLocalTicker() {
// // // //     _localTickTimer?.cancel();
// // // //     _localTickTimer = Timer.periodic(const Duration(seconds: 1), (_) {
// // // //       if (timeRemainingSeconds <= 0) return;
// // // //       timeRemainingSeconds = (timeRemainingSeconds - 1).clamp(0, 1 << 30);
// // // //       final cycleSeconds = (hoursPerToken * 3600).round();
// // // //       if (cycleSeconds > 0) {
// // // //         progress = (1 - (timeRemainingSeconds / cycleSeconds)).clamp(0, 1);
// // // //       }
// // // //       _safeNotify();
// // // //     });
// // // //   }

// // // //   void _stopLocalTicker() {
// // // //     _localTickTimer?.cancel();
// // // //     _localTickTimer = null;
// // // //   }

// // // //   void _disposeRewardedAd() {
// // // //     _rewardedAd?.dispose();
// // // //     _rewardedAd = null;
// // // //     isRewardedAdReady = false;
// // // //   }

// // // //   // ── Utilities ──────────────────────────────────────────────────────────────

// // // //   String _generateUuidLikeId() {
// // // //     final random = Random();
// // // //     String block(int length) {
// // // //       const chars = '0123456789abcdef';
// // // //       return List<String>.generate(
// // // //         length,
// // // //         (_) => chars[random.nextInt(chars.length)],
// // // //       ).join();
// // // //     }

// // // //     return '${block(8)}-${block(4)}-${block(4)}-${block(4)}-${block(12)}';
// // // //   }

// // // //   int _toInt(dynamic value, {int fallback = 0}) {
// // // //     if (value is int) return value;
// // // //     if (value is num) return value.toInt();
// // // //     return int.tryParse(value?.toString() ?? '') ?? fallback;
// // // //   }

// // // //   double _toDouble(dynamic value, {double fallback = 0}) {
// // // //     if (value is double) return value;
// // // //     if (value is num) return value.toDouble();
// // // //     return double.tryParse(value?.toString() ?? '') ?? fallback;
// // // //   }

// // // //   bool _toBool(dynamic value) {
// // // //     if (value is bool) return value;
// // // //     final text = value?.toString().toLowerCase();
// // // //     return text == 'true' || text == '1';
// // // //   }

// // // //   String formatDuration() {
// // // //     final hours = timeRemainingSeconds ~/ 3600;
// // // //     final minutes = (timeRemainingSeconds % 3600) ~/ 60;
// // // //     final seconds = timeRemainingSeconds % 60;
// // // //     String two(int v) => v.toString().padLeft(2, '0');
// // // //     return '${two(hours)}:${two(minutes)}:${two(seconds)}';
// // // //   }

// // // //   @override
// // // //   void dispose() {
// // // //     _isDisposed = true;
// // // //     _stopPingTimer();
// // // //     _stopLocalTicker();
// // // //     _cancelAdRetryTimer();
// // // //     _disposeRewardedAd();
// // // //     super.dispose();
// // // //   }

// // // //   void _safeNotify() {
// // // //     if (_isDisposed) return;
// // // //     notifyListeners();
// // // //   }
// // // // }
// // // import 'dart:async';
// // // import 'dart:io';
// // // import 'dart:math';

// // // import 'package:apex_investment_project/services/api_client.dart';
// // // import 'package:apex_investment_project/services/mining_service.dart';
// // // import 'package:flutter/foundation.dart';
// // // import 'package:flutter/material.dart';
// // // import 'package:google_mobile_ads/google_mobile_ads.dart';

// // // class MiningViewModel extends ChangeNotifier {
// // //   // ── Ad Unit IDs ────────────────────────────────────────────────────────────
// // //   static const List<String> _productionRewardedAdUnitIds = [
// // //     'ca-app-pub-7142115583651872/9600992182',
// // //     'ca-app-pub-7142115583651872/1389924706',
// // //     'ca-app-pub-7142115583651872/1198353019',
// // //     'ca-app-pub-7142115583651872/7228197444',
// // //     'ca-app-pub-7142115583651872/4602034106',
// // //   ];
// // //   static const String _testRewardedAdUnitId =
// // //       'ca-app-pub-3940256099942544/5224354917';

// // //   // ── Always use production ads (even in debug/test builds) ─────────────────
// // //   static const bool _useProductionRewardedAdsInDebug = true;

// // //   // ── Ad rotation state ──────────────────────────────────────────────────────
// // //   String? _currentRewardedAdUnitId;
// // //   int _rewardedAdUnitIndex = 0;
// // //   final Map<String, int> _rewardedAdAttempts = <String, int>{};
// // //   static const int _maxAttemptsPerAdUnit = 3;
// // //   // Exponential backoff: 60s → 2min → 5min → 10min after repeated no-fill
// // //   static const List<Duration> _adRetryBackoff = [
// // //     Duration(seconds: 60),
// // //     Duration(minutes: 2),
// // //     Duration(minutes: 5),
// // //     Duration(minutes: 10),
// // //   ];
// // //   int _adRetryCount = 0;

// // //   String get rewardedAdUnitId =>
// // //       _currentRewardedAdUnitId ?? _selectRewardedAdUnitId();

// // //   // ── Config (fetched from /api/mining/config) ───────────────────────────────
// // //   int baseHoursPerToken = 24;
// // //   int boostHoursPerToken = 12;
// // //   int adsPerCycle = 5;
// // //   int boostAdsThreshold = 5;
// // //   int sessionIdleGraceSeconds = 120;
// // //   bool isConfigActive = true;

// // //   // ── Mining state ───────────────────────────────────────────────────────────
// // //   double progress = 0;
// // //   int timeRemainingSeconds = 0;
// // //   int adsRemaining = 0;
// // //   bool tokenMined = false;
// // //   bool requiresRestart = false;

// // //   bool boostActive = false;
// // //   int adsWatched = 0;
// // //   int adsCompletedForBoost = 0;
// // //   double hoursPerToken = 24;
// // //   double minedAmount = 0;
// // //   String sessionStatus = 'idle';

// // //   // ── UI state ───────────────────────────────────────────────────────────────
// // //   bool isLoading = false;
// // //   bool isWatchingAd = false;
// // //   bool isRewardedAdLoading = false;
// // //   bool isRewardedAdReady = false;
// // //   String? errorMessage;

// // //   DateTime? lastMinedAt;

// // //   // ── Internal ───────────────────────────────────────────────────────────────
// // //   Timer? _pingTimer;
// // //   Timer? _localTickTimer;
// // //   Timer? _adRetryTimer;
// // //   RewardedAd? _rewardedAd;
// // //   bool _isInitialized = false;
// // //   bool _isDisposed = false;
// // //   bool _isAutoRestarting = false;
// // //   bool _isBoostRequestInFlight = false;
// // //   bool _boostSubmitted = false;
// // //   // Tracks whether the USER explicitly stopped mining this session.
// // //   // Prevents the screen returning and auto-resuming timers.
// // //   bool _userStoppedMining = false;

// // //   // Only set in dev/local testing — never set in production builds.
// // //   String? admobDevSecret;

// // //   // ── Computed ───────────────────────────────────────────────────────────────

// // //   /// True when the server session is actively running.
// // //   /// Drives Start button appearance: green "Mining Active" vs yellow "Start Mining".
// // //   bool get isMiningActive =>
// // //       sessionStatus == 'active' && !tokenMined && !requiresRestart;

// // //   bool get canWatchAd => adsRemaining > 0 && isRewardedAdReady && !isWatchingAd;

// // //   bool get canRetryAdLoad =>
// // //       adsRemaining > 0 &&
// // //       !isRewardedAdReady &&
// // //       !isRewardedAdLoading &&
// // //       !isWatchingAd;

// // //   List<String> get _activeRewardedAdUnitIds {
// // //     // Use production ad units always (flag set to true above).
// // //     // The test unit is kept as fallback only if the production list is somehow empty.
// // //     if (kDebugMode && !_useProductionRewardedAdsInDebug) {
// // //       return <String>[_testRewardedAdUnitId];
// // //     }
// // //     return List<String>.from(_productionRewardedAdUnitIds);
// // //   }

// // //   // ── Lifecycle ──────────────────────────────────────────────────────────────

// // //   Future<void> onScreenVisible() async {
// // //     _rewardedAdAttempts.clear();
// // //     _cancelAdRetryTimer();

// // //     if (!_isInitialized) {
// // //       _isInitialized = true;
// // //       await fetchConfig();
// // //       // Only check status — never auto-start. User must tap "Start Mining".
// // //       await refreshStatus(silent: true);
// // //       await loadRewardedAd();
// // //       return;
// // //     }

// // //     // Always refresh to show latest server state.
// // //     await refreshStatus(silent: true);

// // //     // Only resume timers if the user did NOT explicitly stop mining.
// // //     // _applyMiningResponse also guards this via sessionStatus == 'active',
// // //     // but _userStoppedMining ensures we respect the user's intent even if
// // //     // the server still reports 'active' (e.g. stop API lag).
// // //     if (!_userStoppedMining && sessionStatus == 'active') {
// // //       _startPingTimer();
// // //       _startLocalTicker();
// // //     }

// // //     if (!isRewardedAdReady) {
// // //       await loadRewardedAd();
// // //     }
// // //   }

// // //   Future<void> onScreenHidden() async {
// // //     _stopPingTimer();
// // //     _stopLocalTicker();
// // //     _cancelAdRetryTimer();
// // //     _disposeRewardedAd();
// // //     // Do not call stop — mining continues server-side.
// // //     // Progress is preserved; ping timer resumes on next screen open.
// // //   }

// // //   Future<void> onAppLifecycleChanged(AppLifecycleState state) async {
// // //     if (state == AppLifecycleState.resumed) {
// // //       await refreshStatus(silent: true);
// // //       // Only resume timers if user hasn't explicitly stopped mining.
// // //       if (!_userStoppedMining && sessionStatus == 'active') {
// // //         _startPingTimer();
// // //         _startLocalTicker();
// // //       }
// // //       if (!isRewardedAdReady && !isRewardedAdLoading) {
// // //         await loadRewardedAd();
// // //       }
// // //       return;
// // //     }

// // //     if (state == AppLifecycleState.inactive ||
// // //         state == AppLifecycleState.paused ||
// // //         state == AppLifecycleState.detached) {
// // //       _stopPingTimer();
// // //       _stopLocalTicker();
// // //       // Mining continues on the server — don't auto-stop.
// // //     }
// // //   }

// // //   // ── API calls ──────────────────────────────────────────────────────────────

// // //   Future<void> fetchConfig({bool silent = false}) async {
// // //     if (!silent) {
// // //       isLoading = true;
// // //       errorMessage = null;
// // //       _safeNotify();
// // //     }

// // //     final response = await MiningService.fetchConfig();
// // //     if (response['success'] == true) {
// // //       final payload = _extractDataMap(response);
// // //       _applyConfig(payload);
// // //       if (!silent) {
// // //         isLoading = false;
// // //         _safeNotify();
// // //       }
// // //       return;
// // //     }

// // //     if (!silent) {
// // //       isLoading = false;
// // //       errorMessage = (response['message'] ?? 'Unable to fetch mining config')
// // //           .toString();
// // //       _safeNotify();
// // //     }
// // //   }

// // //   Future<void> startOrResumeMining({bool silent = false}) async {
// // //     if (!silent) {
// // //       isLoading = true;
// // //       errorMessage = null;
// // //       _safeNotify();
// // //     }

// // //     final response = await MiningService.start();

// // //     if (response['success'] == true) {
// // //       _userStoppedMining = false; // user chose to start — clear the stop flag
// // //       _boostSubmitted = false;
// // //       adsCompletedForBoost = 0;
// // //     }

// // //     await _applyMiningResponse(response, silent: silent);

// // //     // Guarantee timers run after a successful start
// // //     if (sessionStatus == 'active') {
// // //       _startPingTimer();
// // //       _startLocalTicker();
// // //     }

// // //     if (!silent) {
// // //       isLoading = false;
// // //       _safeNotify();
// // //     }
// // //   }

// // //   Future<void> refreshStatus({bool silent = false}) async {
// // //     if (!silent) {
// // //       isLoading = true;
// // //       errorMessage = null;
// // //       _safeNotify();
// // //     }

// // //     final response = await MiningService.status();

// // //     if (!silent) {
// // //       isLoading = false;
// // //       _safeNotify();
// // //     }

// // //     // Apply whatever the server says — inactive/null session just means
// // //     // isMiningActive becomes false and the UI shows the yellow Start button.
// // //     // Never auto-start here; the user must tap Start Mining explicitly.
// // //     await _applyMiningResponse(response, silent: silent);
// // //   }

// // //   Future<void> ping() async {
// // //     final response = await MiningService.ping();
// // //     await _applyMiningResponse(response, silent: true);
// // //   }

// // //   Future<void> stopMining({bool silent = false}) async {
// // //     if (!silent) {
// // //       isLoading = true;
// // //       errorMessage = null;
// // //       _safeNotify();
// // //     }

// // //     final response = await MiningService.stop();

// // //     if (!silent) isLoading = false;

// // //     if (response['success'] == true) {
// // //       _userStoppedMining = true; // remember user's intent across screen changes
// // //       sessionStatus = 'ended';
// // //       tokenMined = false;
// // //       requiresRestart = false;
// // //       _boostSubmitted = false;
// // //       adsCompletedForBoost = 0;
// // //       adsWatched = 0;
// // //       adsRemaining = adsPerCycle;
// // //       _stopPingTimer();
// // //       _stopLocalTicker();
// // //       if (!silent) _safeNotify();
// // //       return;
// // //     }

// // //     // Stop failed — still update UI so user isn't stuck
// // //     if (!silent) {
// // //       errorMessage = (response['message'] ?? 'Unable to stop mining')
// // //           .toString();
// // //       _safeNotify();
// // //     }
// // //   }

// // //   // ── Ad handling ────────────────────────────────────────────────────────────

// // //   Future<void> watchRewardedAd() async {
// // //     if (!canWatchAd) {
// // //       if (!isRewardedAdReady) await loadRewardedAd();
// // //       return;
// // //     }

// // //     final ad = _rewardedAd;
// // //     if (ad == null) {
// // //       await loadRewardedAd();
// // //       return;
// // //     }

// // //     final userId = await ApiClient.getUserId() ?? '';

// // //     // Pass userId in SSV options so AdMob includes it in the SSV callback.
// // //     // Do NOT generate a custom rewardId here — AdMob's SSV sends its own
// // //     // reward_id which the backend stores. We read it from onUserEarnedReward.
// // //     ad.setServerSideOptions(
// // //       ServerSideVerificationOptions(
// // //         userId: userId,
// // //         customData: userId, // backend uses user_id param, customData is extra
// // //       ),
// // //     );

// // //     final dismissCompleter = Completer<void>();
// // //     bool earnedReward = false;

// // //     isWatchingAd = true;
// // //     errorMessage = null;
// // //     _safeNotify();

// // //     ad.fullScreenContentCallback = FullScreenContentCallback(
// // //       onAdDismissedFullScreenContent: (ad) {
// // //         ad.dispose();
// // //         _rewardedAd = null;
// // //         isRewardedAdReady = false;
// // //         _advanceRewardedAdUnit('ad dismissed');
// // //         if (!dismissCompleter.isCompleted) dismissCompleter.complete();
// // //         loadRewardedAd();
// // //       },
// // //       onAdFailedToShowFullScreenContent: (ad, error) {
// // //         ad.dispose();
// // //         _rewardedAd = null;
// // //         isRewardedAdReady = false;
// // //         errorMessage = 'Failed to show ad. Please try again.';
// // //         _advanceRewardedAdUnit('ad failed to show (${error.code})');
// // //         if (!dismissCompleter.isCompleted) dismissCompleter.complete();
// // //         loadRewardedAd();
// // //       },
// // //     );

// // //     await ad.show(
// // //       onUserEarnedReward: (ad, reward) async {
// // //         earnedReward = true;
// // //         // reward.type is the AdMob reward_id that SSV already sent to backend.
// // //         // reward.amount is the reward quantity. Use reward.type as rewardId
// // //         // so it matches what the backend stored from the SSV callback.
// // //         final rewardId = reward.type.isNotEmpty
// // //             ? reward.type
// // //             : _generateUuidLikeId();
// // //         final amount = reward.amount.toString();
// // //         _logMining('Ad reward earned — rewardId: $rewardId amount: $amount');
// // //         await _reportAdWatchedWithRetry(rewardId, amount);
// // //       },
// // //     );

// // //     await dismissCompleter.future;

// // //     isWatchingAd = false;
// // //     if (!earnedReward) {
// // //       errorMessage = 'Ad closed before reward was granted.';
// // //     }
// // //     _safeNotify();
// // //   }

// // //   Future<void> loadRewardedAd({bool resetAttempts = false}) async {
// // //     if (!Platform.isAndroid) {
// // //       errorMessage = 'Rewarded ads are only supported on Android.';
// // //       _safeNotify();
// // //       return;
// // //     }

// // //     if (isRewardedAdLoading) return;

// // //     _cancelAdRetryTimer();
// // //     if (resetAttempts) _rewardedAdAttempts.clear();

// // //     isRewardedAdLoading = true;
// // //     errorMessage = null;
// // //     _safeNotify();

// // //     final adUnitIds = _activeRewardedAdUnitIds;

// // //     if (adUnitIds.isEmpty) {
// // //       isRewardedAdLoading = false;
// // //       errorMessage = 'No rewarded ad units configured.';
// // //       _logMining('No rewarded ad units configured.');
// // //       _safeNotify();
// // //       return;
// // //     }

// // //     final startIndex = _rewardedAdUnitIndex % adUnitIds.length;

// // //     for (var offset = 0; offset < adUnitIds.length; offset++) {
// // //       final adUnitId = adUnitIds[(startIndex + offset) % adUnitIds.length];
// // //       final attempts = _rewardedAdAttempts[adUnitId] ?? 0;

// // //       if (attempts >= _maxAttemptsPerAdUnit) {
// // //         _logMining('Skipping ad unit after $attempts attempts: $adUnitId');
// // //         continue;
// // //       }

// // //       _logMining(
// // //         'Loading rewarded ad from unit '
// // //         '${adUnitIds.indexOf(adUnitId) + 1}/${adUnitIds.length}: '
// // //         '$adUnitId (attempt ${attempts + 1}/$_maxAttemptsPerAdUnit)',
// // //       );

// // //       final loaded = await _tryLoadRewardedAd(adUnitId);
// // //       if (loaded) {
// // //         _rewardedAdAttempts[adUnitId] = 0;
// // //         _adRetryCount = 0; // reset backoff on success
// // //         _currentRewardedAdUnitId = adUnitId;
// // //         _logMining('Rewarded ad loaded successfully from: $adUnitId');
// // //         return;
// // //       }

// // //       _rewardedAdAttempts[adUnitId] = attempts + 1;
// // //       _advanceRewardedAdUnit('load failed for $adUnitId');
// // //     }

// // //     isRewardedAdLoading = false;
// // //     isRewardedAdReady = false;
// // //     _logMining('All rewarded ad units failed to load.');
// // //     errorMessage =
// // //         'All rewarded ad units failed to load. Tap to retry or wait a moment.';
// // //     _scheduleAdRetry();
// // //     _safeNotify();
// // //   }

// // //   Future<bool> _tryLoadRewardedAd(String adUnitId) async {
// // //     final completer = Completer<bool>();
// // //     _currentRewardedAdUnitId = adUnitId;

// // //     await RewardedAd.load(
// // //       adUnitId: adUnitId,
// // //       request: const AdRequest(),
// // //       rewardedAdLoadCallback: RewardedAdLoadCallback(
// // //         onAdLoaded: (ad) {
// // //           _rewardedAd = ad;
// // //           isRewardedAdReady = true;
// // //           isRewardedAdLoading = false;
// // //           _safeNotify();
// // //           if (!completer.isCompleted) completer.complete(true);
// // //         },
// // //         onAdFailedToLoad: (error) {
// // //           _rewardedAd = null;
// // //           isRewardedAdReady = false;
// // //           errorMessage =
// // //               'Rewarded ad failed to load (${error.code}): ${error.message}';
// // //           _logMining(
// // //             'Load failed for $adUnitId — code ${error.code}: ${error.message}',
// // //           );
// // //           _safeNotify();
// // //           if (!completer.isCompleted) completer.complete(false);
// // //         },
// // //       ),
// // //     );

// // //     return completer.future;
// // //   }

// // //   // SSV is server-to-server (AdMob → backend). Flutter only calls ad-watched
// // //   // with the rewardId AdMob assigned. Backend matches it to the stored SSV
// // //   // record and increments ads_watched. We retry because SSV can arrive at the
// // //   // backend slightly after onUserEarnedReward fires on the client.
// // //   Future<void> _reportAdWatchedWithRetry(
// // //     String rewardId,
// // //     String rewardAmount,
// // //   ) async {
// // //     Map<String, dynamic> lastResponse = const <String, dynamic>{};

// // //     for (int attempt = 0; attempt < 5; attempt++) {
// // //       final adResp = await MiningService.adWatched(
// // //         rewardId: rewardId,
// // //         adUnitId: rewardedAdUnitId,
// // //         adNetwork: 'admob',
// // //       );

// // //       lastResponse = adResp;

// // //       if (adResp['success'] == true) {
// // //         _logMining('ad-watched success on attempt ${attempt + 1}');
// // //         await _handleVerifiedAdCompletion(adResp, silent: true);
// // //         return;
// // //       }

// // //       final code = (adResp['statusCode'] as int?) ?? 0;
// // //       final msg = (adResp['message'] ?? '').toString().toLowerCase();

// // //       // Retry if SSV hasn't arrived at the backend yet
// // //       final ssvNotYetArrived =
// // //           code == 404 ||
// // //           code == 409 ||
// // //           msg.contains('not arrived') ||
// // //           msg.contains('ssv') ||
// // //           msg.contains('not verified') ||
// // //           msg.contains('not found');

// // //       _logMining(
// // //         'ad-watched attempt ${attempt + 1} — code: $code msg: $msg '
// // //         '${ssvNotYetArrived ? "(will retry)" : "(giving up)"}',
// // //       );

// // //       if (!ssvNotYetArrived || attempt == 4) break;

// // //       // Increasing delays: 3s, 5s, 8s, 12s
// // //       const delays = [3, 5, 8, 12];
// // //       await Future.delayed(Duration(seconds: delays[attempt]));
// // //     }

// // //     errorMessage = (lastResponse['message'] ?? 'Unable to verify ad reward.')
// // //         .toString();
// // //     _safeNotify();
// // //   }

// // //   Future<void> _handleVerifiedAdCompletion(
// // //     Map<String, dynamic> response, {
// // //     bool silent = false,
// // //   }) async {
// // //     final previousAdsWatched = adsWatched;
// // //     if (response['success'] == true) {
// // //       await refreshStatus(silent: true);
// // //     } else {
// // //       await _applyMiningResponse(response, silent: silent);
// // //     }

// // //     if (adsWatched > previousAdsWatched) {
// // //       adsCompletedForBoost = adsWatched;
// // //       await _maybeSendBoostRequest(silent: silent);
// // //     }
// // //   }

// // //   Future<void> _maybeSendBoostRequest({bool silent = false}) async {
// // //     if (_boostSubmitted || _isBoostRequestInFlight) return;
// // //     if (adsCompletedForBoost < boostAdsThreshold) return;

// // //     _isBoostRequestInFlight = true;
// // //     _safeNotify();

// // //     final userId = await ApiClient.getUserId() ?? '';
// // //     final response = await MiningService.boost(
// // //       userId: userId,
// // //       adsCompleted: adsCompletedForBoost,
// // //       boostActive: true,
// // //       rewardType: 'coin',
// // //       tokenMultiplier: 2,
// // //     );

// // //     _isBoostRequestInFlight = false;

// // //     if (response['success'] == true) {
// // //       _boostSubmitted = true;
// // //       final payload = _extractDataMap(response);
// // //       final data = payload['data'] is Map<String, dynamic>
// // //           ? Map<String, dynamic>.from(payload['data'] as Map<String, dynamic>)
// // //           : payload;

// // //       boostActive = true;
// // //       hoursPerToken = _toDouble(data['hoursPerToken'], fallback: 12);
// // //       if (data['adsCompleted'] != null) {
// // //         adsCompletedForBoost = _toInt(data['adsCompleted']);
// // //       }
// // //       if (data['adsRemaining'] != null) {
// // //         adsRemaining = _toInt(data['adsRemaining']);
// // //       }
// // //       if (!silent) errorMessage = null;
// // //       _safeNotify();
// // //       return;
// // //     }

// // //     if (!silent) {
// // //       errorMessage = (response['message'] ?? 'Unable to apply boost')
// // //           .toString();
// // //       _safeNotify();
// // //     }
// // //   }

// // //   // ── Internal helpers ───────────────────────────────────────────────────────

// // //   String _selectRewardedAdUnitId() {
// // //     final units = _activeRewardedAdUnitIds;
// // //     if (units.isEmpty) return _testRewardedAdUnitId;
// // //     return units[_rewardedAdUnitIndex % units.length];
// // //   }

// // //   void _advanceRewardedAdUnit(String reason) {
// // //     final units = _activeRewardedAdUnitIds;
// // //     if (units.isEmpty) return;
// // //     _rewardedAdUnitIndex = (_rewardedAdUnitIndex + 1) % units.length;
// // //     final nextUnit = units[_rewardedAdUnitIndex];
// // //     _logMining('Switching to next rewarded ad unit after $reason: $nextUnit');
// // //   }

// // //   void _scheduleAdRetry() {
// // //     _adRetryTimer?.cancel();
// // //     final delay =
// // //         _adRetryBackoff[_adRetryCount.clamp(0, _adRetryBackoff.length - 1)];
// // //     _adRetryCount++;
// // //     _logMining('Scheduling ad retry #$_adRetryCount in ${delay.inSeconds}s');
// // //     _adRetryTimer = Timer(delay, () {
// // //       if (_isDisposed || isRewardedAdReady || isRewardedAdLoading) return;
// // //       _logMining('Retrying rewarded ad load (attempt $_adRetryCount).');
// // //       _rewardedAdAttempts.clear();
// // //       loadRewardedAd();
// // //     });
// // //   }

// // //   void _cancelAdRetryTimer() {
// // //     _adRetryTimer?.cancel();
// // //     _adRetryTimer = null;
// // //   }

// // //   void _logMining(String message) {
// // //     debugPrint('[MiningViewModel] $message');
// // //   }

// // //   Future<void> _applyMiningResponse(
// // //     Map<String, dynamic> response, {
// // //     bool silent = false,
// // //   }) async {
// // //     if (response['success'] != true) {
// // //       if (!silent) {
// // //         errorMessage = (response['message'] ?? 'Mining request failed')
// // //             .toString();
// // //         _safeNotify();
// // //       }
// // //       return;
// // //     }

// // //     final payload = _extractDataMap(response);
// // //     final data = payload['data'] is Map<String, dynamic>
// // //         ? Map<String, dynamic>.from(payload['data'] as Map<String, dynamic>)
// // //         : payload;

// // //     _applyConfig(
// // //       data['config'] is Map<String, dynamic>
// // //           ? Map<String, dynamic>.from(data['config'] as Map<String, dynamic>)
// // //           : payload,
// // //     );

// // //     progress = _toDouble(data['progress']).clamp(0, 1);
// // //     timeRemainingSeconds = _toInt(data['timeRemainingSeconds']);
// // //     // Only overwrite adsRemaining from server if the field is actually present,
// // //     // so a null-session response doesn't reset the count to 0.
// // //     if (data.containsKey('adsRemaining')) {
// // //       adsRemaining = _toInt(data['adsRemaining']);
// // //     }
// // //     tokenMined = _toBool(data['tokenMined']);
// // //     requiresRestart = _toBool(data['requiresRestart']);

// // //     final session = data['session'];
// // //     if (session is Map<String, dynamic>) {
// // //       sessionStatus = (session['status'] ?? sessionStatus).toString();
// // //       // Only update adsWatched from session if the value is present and
// // //       // greater-or-equal to what we already know, so a stale/null session
// // //       // doesn't erase locally tracked progress.
// // //       final serverAdsWatched = _toInt(session['adsWatched']);
// // //       if (serverAdsWatched >= adsWatched) adsWatched = serverAdsWatched;
// // //       boostActive = _toBool(session['boostActive']);
// // //       hoursPerToken = _toDouble(
// // //         session['hoursPerToken'],
// // //         fallback: hoursPerToken > 0 ? hoursPerToken : 24,
// // //       );
// // //       minedAmount = _toDouble(session['minedAmount']);
// // //       adsCompletedForBoost = adsWatched;
// // //     }

// // //     if (boostActive || adsWatched >= boostAdsThreshold) {
// // //       _boostSubmitted = true;
// // //     }

// // //     // Only run timers when the session is actually active.
// // //     // Never start them on a plain status check or when mining is stopped.
// // //     if (sessionStatus == 'active') {
// // //       _startPingTimer();
// // //       _startLocalTicker();
// // //     } else {
// // //       _stopPingTimer();
// // //       _stopLocalTicker();
// // //     }

// // //     // Token mined: record it for the UI banner but do NOT auto-restart.
// // //     // The user must tap Start Mining again to begin a new cycle.
// // //     if (tokenMined || requiresRestart) {
// // //       lastMinedAt = DateTime.now();
// // //       _stopPingTimer();
// // //       _stopLocalTicker();
// // //     }

// // //     _safeNotify();
// // //   }

// // //   Map<String, dynamic> _extractDataMap(Map<String, dynamic> response) {
// // //     final payload = response['data'];
// // //     if (payload is Map<String, dynamic>) {
// // //       return Map<String, dynamic>.from(payload);
// // //     }
// // //     return <String, dynamic>{};
// // //   }

// // //   void _applyConfig(Map<String, dynamic> map) {
// // //     if (map.isEmpty) return;
// // //     baseHoursPerToken = _toInt(
// // //       map['baseHoursPerToken'],
// // //       fallback: baseHoursPerToken,
// // //     );
// // //     boostHoursPerToken = _toInt(
// // //       map['boostHoursPerToken'],
// // //       fallback: boostHoursPerToken,
// // //     );
// // //     adsPerCycle = _toInt(map['adsPerCycle'], fallback: adsPerCycle);
// // //     boostAdsThreshold = _toInt(
// // //       map['boostAdsThreshold'],
// // //       fallback: boostAdsThreshold,
// // //     );
// // //     sessionIdleGraceSeconds = _toInt(
// // //       map['sessionIdleGraceSeconds'],
// // //       fallback: sessionIdleGraceSeconds,
// // //     );
// // //     isConfigActive = map['isActive'] is bool
// // //         ? map['isActive'] as bool
// // //         : isConfigActive;
// // //   }

// // //   // ── Debug helpers (no-ops in release) ─────────────────────────────────────

// // //   Future<void> debugSimulateAdCompleted() async {
// // //     if (!kDebugMode) return;
// // //     final fakeResponse = <String, dynamic>{
// // //       'success': true,
// // //       'message': 'Debug ad completed',
// // //       'data': {
// // //         'adsWatched': adsWatched + 1,
// // //         'adsRemaining': (adsRemaining - 1).clamp(0, adsPerCycle),
// // //         'boostActive': adsWatched + 1 >= boostAdsThreshold,
// // //         'hoursPerToken': (adsWatched + 1 >= boostAdsThreshold) ? 12 : 24,
// // //         'session': {
// // //           'status': sessionStatus,
// // //           'adsWatched': adsWatched + 1,
// // //           'boostActive': adsWatched + 1 >= boostAdsThreshold,
// // //           'hoursPerToken': (adsWatched + 1 >= boostAdsThreshold) ? 12 : 24,
// // //           'minedAmount': minedAmount,
// // //         },
// // //       },
// // //     };
// // //     await _handleVerifiedAdCompletion(fakeResponse, silent: false);
// // //   }

// // //   // ── Timers ─────────────────────────────────────────────────────────────────

// // //   void _startPingTimer() {
// // //     _pingTimer?.cancel();
// // //     _pingTimer = Timer.periodic(const Duration(seconds: 45), (_) => ping());
// // //   }

// // //   void _stopPingTimer() {
// // //     _pingTimer?.cancel();
// // //     _pingTimer = null;
// // //   }

// // //   void _startLocalTicker() {
// // //     _localTickTimer?.cancel();
// // //     _localTickTimer = Timer.periodic(const Duration(seconds: 1), (_) {
// // //       if (timeRemainingSeconds <= 0) return;
// // //       timeRemainingSeconds = (timeRemainingSeconds - 1).clamp(0, 1 << 30);
// // //       final cycleSeconds = (hoursPerToken * 3600).round();
// // //       if (cycleSeconds > 0) {
// // //         progress = (1 - (timeRemainingSeconds / cycleSeconds)).clamp(0, 1);
// // //       }
// // //       _safeNotify();
// // //     });
// // //   }

// // //   void _stopLocalTicker() {
// // //     _localTickTimer?.cancel();
// // //     _localTickTimer = null;
// // //   }

// // //   void _disposeRewardedAd() {
// // //     _rewardedAd?.dispose();
// // //     _rewardedAd = null;
// // //     isRewardedAdReady = false;
// // //   }

// // //   // ── Utilities ──────────────────────────────────────────────────────────────

// // //   String _generateUuidLikeId() {
// // //     final random = Random();
// // //     String block(int length) {
// // //       const chars = '0123456789abcdef';
// // //       return List<String>.generate(
// // //         length,
// // //         (_) => chars[random.nextInt(chars.length)],
// // //       ).join();
// // //     }

// // //     return '${block(8)}-${block(4)}-${block(4)}-${block(4)}-${block(12)}';
// // //   }

// // //   int _toInt(dynamic value, {int fallback = 0}) {
// // //     if (value is int) return value;
// // //     if (value is num) return value.toInt();
// // //     return int.tryParse(value?.toString() ?? '') ?? fallback;
// // //   }

// // //   double _toDouble(dynamic value, {double fallback = 0}) {
// // //     if (value is double) return value;
// // //     if (value is num) return value.toDouble();
// // //     return double.tryParse(value?.toString() ?? '') ?? fallback;
// // //   }

// // //   bool _toBool(dynamic value) {
// // //     if (value is bool) return value;
// // //     final text = value?.toString().toLowerCase();
// // //     return text == 'true' || text == '1';
// // //   }

// // //   String formatDuration() {
// // //     final hours = timeRemainingSeconds ~/ 3600;
// // //     final minutes = (timeRemainingSeconds % 3600) ~/ 60;
// // //     final seconds = timeRemainingSeconds % 60;
// // //     String two(int v) => v.toString().padLeft(2, '0');
// // //     return '${two(hours)}:${two(minutes)}:${two(seconds)}';
// // //   }

// // //   @override
// // //   void dispose() {
// // //     _isDisposed = true;
// // //     _stopPingTimer();
// // //     _stopLocalTicker();
// // //     _cancelAdRetryTimer();
// // //     _disposeRewardedAd();
// // //     super.dispose();
// // //   }

// // //   void _safeNotify() {
// // //     if (_isDisposed) return;
// // //     notifyListeners();
// // //   }
// // // }
// // // Mining View Model

// // import 'dart:async';
// // import 'dart:convert';
// // import 'dart:io';
// // import 'dart:math';

// // import 'package:apex_investment_project/services/api_client.dart';
// // import 'package:apex_investment_project/services/mining_service.dart';
// // import 'package:flutter/foundation.dart';
// // import 'package:flutter/material.dart';
// // import 'package:google_mobile_ads/google_mobile_ads.dart';

// // class MiningViewModel extends ChangeNotifier {
// //   // ── Ad Unit IDs ────────────────────────────────────────────────────────────
// //   static const List<String> _productionRewardedAdUnitIds = [
// //     'ca-app-pub-7142115583651872/9600992182',
// //     'ca-app-pub-7142115583651872/1389924706',
// //     'ca-app-pub-7142115583651872/1198353019',
// //     'ca-app-pub-7142115583651872/7228197444',
// //     'ca-app-pub-7142115583651872/4602034106',
// //   ];
// //   static const String _testRewardedAdUnitId =
// //       'ca-app-pub-3940256099942544/5224354917';

// //   // ── Always use production ads (even in debug/test builds) ─────────────────
// //   static const bool _useProductionRewardedAdsInDebug = true;

// //   // ── Ad rotation state ──────────────────────────────────────────────────────
// //   String? _currentRewardedAdUnitId;
// //   int _rewardedAdUnitIndex = 0;
// //   final Map<String, int> _rewardedAdAttempts = <String, int>{};
// //   static const int _maxAttemptsPerAdUnit = 3;
// //   static const List<Duration> _adRetryBackoff = [
// //     Duration(seconds: 60),
// //     Duration(minutes: 2),
// //     Duration(minutes: 5),
// //     Duration(minutes: 10),
// //   ];
// //   int _adRetryCount = 0;

// //   String get rewardedAdUnitId =>
// //       _currentRewardedAdUnitId ?? _selectRewardedAdUnitId();

// //   // ── Config (fetched from /api/mining/config) ───────────────────────────────
// //   double baseHoursPerToken = 24;
// //   double boostHoursPerToken = 12;
// //   int adsPerCycle = 5;
// //   int sessionIdleGraceSeconds = 60;
// //   bool isConfigActive = true;

// //   // ── Mining state ───────────────────────────────────────────────────────────
// //   double progress = 0;
// //   int timeRemainingSeconds = 0;
// //   int adsRemaining = 0;
// //   bool tokenMined = false;
// //   bool requiresRestart = false;

// //   bool boostActive = false;
// //   int adsWatched = 0;
// //   double hoursPerToken = 24;
// //   double minedAmount = 0;
// //   String sessionStatus = 'idle';

// //   // ── UI state ───────────────────────────────────────────────────────────────
// //   bool isLoading = false;
// //   bool isWatchingAd = false;
// //   bool isRewardedAdLoading = false;
// //   bool isRewardedAdReady = false;
// //   String? errorMessage;

// //   DateTime? lastMinedAt;

// //   // ── Internal ───────────────────────────────────────────────────────────────
// //   Timer? _pingTimer;
// //   Timer? _localTickTimer;
// //   Timer? _adRetryTimer;
// //   RewardedAd? _rewardedAd;
// //   bool _isInitialized = false;
// //   bool _isDisposed = false;
// //   bool _userStoppedMining = false;
// //   // ── Migration state ────────────────────────────────────────────────────────
// //   bool migrationUnlocked = false;
// //   double migrationDeductionPercentage = 0;
// //   double miningWallet = 0;

// //   // latest migration request
// //   String migrationStatus = ''; // '', 'pending', 'approved', 'rejected'
// //   double migrationTotalCoins = 0;
// //   double migrationFinalAmount = 0;
// //   double migrationDeductionAmount = 0;
// //   String migrationRejectionReason = '';
// //   String migrationRequestedAt = '';
// //   bool isMigrationLoading = false;
// //   bool isSubmittingMigration = false;
// //   Timer? _migrationPollTimer;

// //   /// Current active session ID from the server, used in SSV customData.
// //   String? _currentSessionId;

// //   // ── Computed ───────────────────────────────────────────────────────────────

// //   bool get isMiningActive =>
// //       sessionStatus == 'active' && !tokenMined && !requiresRestart;

// //   bool get canWatchAd => adsRemaining > 0 && isRewardedAdReady && !isWatchingAd;

// //   bool get canRetryAdLoad =>
// //       adsRemaining > 0 &&
// //       !isRewardedAdReady &&
// //       !isRewardedAdLoading &&
// //       !isWatchingAd;

// //   List<String> get _activeRewardedAdUnitIds {
// //     if (kDebugMode && !_useProductionRewardedAdsInDebug) {
// //       return <String>[_testRewardedAdUnitId];
// //     }
// //     return List<String>.from(_productionRewardedAdUnitIds);
// //   }

// //   Future<void> fetchMigrationRequests({bool silent = false}) async {
// //     if (!silent) {
// //       isMigrationLoading = true;
// //       _safeNotify();
// //     }

// //     final res = await MiningService.getMyMigrationRequests();

// //     if (res['success'] == true) {
// //       final list = (res['data'] as List?) ?? [];
// //       if (list.isNotEmpty) {
// //         final latest = list.first as Map<String, dynamic>;
// //         migrationStatus = (latest['status'] ?? '').toString();
// //         migrationTotalCoins = _toDouble(latest['totalMinedCoins']);
// //         migrationDeductionAmount = _toDouble(latest['deductionAmount']);
// //         migrationFinalAmount = _toDouble(latest['finalAmount']);
// //         migrationRejectionReason = (latest['rejectionReason'] ?? '').toString();
// //         migrationRequestedAt = (latest['requestedAt'] ?? '').toString();
// //       } else {
// //         migrationStatus = '';
// //       }
// //     }

// //     if (!silent) {
// //       isMigrationLoading = false;
// //     }
// //     _safeNotify();
// //   }

// //   Future<Map<String, dynamic>> submitMigrationRequest() async {
// //     isSubmittingMigration = true;
// //     _safeNotify();

// //     final res = await MiningService.submitMigrationRequest();

// //     if (res['success'] == true) {
// //       final data = (res['data'] as Map<String, dynamic>?) ?? {};
// //       migrationStatus = 'pending';
// //       migrationTotalCoins = _toDouble(data['totalMinedCoins']);
// //       migrationDeductionAmount = _toDouble(data['deductionAmount']);
// //       migrationFinalAmount = _toDouble(data['finalAmount']);
// //       migrationRequestedAt = (data['requestedAt'] ?? '').toString();
// //       _startMigrationPollTimer();
// //     }

// //     isSubmittingMigration = false;
// //     _safeNotify();
// //     return res;
// //   }

// //   void _startMigrationPollTimer() {
// //     _migrationPollTimer?.cancel();
// //     _migrationPollTimer = Timer.periodic(const Duration(seconds: 45), (_) {
// //       if (_isDisposed) return;
// //       fetchMigrationRequests(silent: true);
// //     });
// //   }

// //   void _stopMigrationPollTimer() {
// //     _migrationPollTimer?.cancel();
// //     _migrationPollTimer = null;
// //   }
// //   // ── Lifecycle ──────────────────────────────────────────────────────────────

// //   Future<void> onScreenVisible() async {
// //     _rewardedAdAttempts.clear();
// //     _cancelAdRetryTimer();

// //     if (!_isInitialized) {
// //       _isInitialized = true;
// //       await fetchConfig();
// //       await refreshStatus(silent: true);
// //       await loadRewardedAd();
// //       return;
// //     }

// //     await refreshStatus(silent: true);

// //     if (!_userStoppedMining && sessionStatus == 'active') {
// //       _startPingTimer();
// //       _startLocalTicker();
// //     }

// //     if (!isRewardedAdReady) {
// //       await loadRewardedAd();
// //     }
// //   }

// //   Future<void> onScreenHidden() async {
// //     _stopPingTimer();
// //     _stopLocalTicker();
// //     _cancelAdRetryTimer();
// //     _disposeRewardedAd();
// //   }

// //   Future<void> onAppLifecycleChanged(AppLifecycleState state) async {
// //     if (state == AppLifecycleState.resumed) {
// //       await refreshStatus(silent: true);
// //       if (!_userStoppedMining && sessionStatus == 'active') {
// //         _startPingTimer();
// //         _startLocalTicker();
// //       }
// //       if (!isRewardedAdReady && !isRewardedAdLoading) {
// //         await loadRewardedAd();
// //       }
// //       return;
// //     }

// //     if (state == AppLifecycleState.inactive ||
// //         state == AppLifecycleState.paused ||
// //         state == AppLifecycleState.detached) {
// //       _stopPingTimer();
// //       _stopLocalTicker();
// //     }
// //   }

// //   // ── API calls ──────────────────────────────────────────────────────────────

// //   Future<void> fetchConfig({bool silent = false}) async {
// //     if (!silent) {
// //       isLoading = true;
// //       errorMessage = null;
// //       _safeNotify();
// //     }

// //     final response = await MiningService.fetchConfig();
// //     if (response['success'] == true) {
// //       final payload = _extractDataMap(response);
// //       _applyConfig(payload);
// //       if (!silent) {
// //         isLoading = false;
// //         _safeNotify();
// //       }
// //       return;
// //     }

// //     if (!silent) {
// //       isLoading = false;
// //       errorMessage = (response['message'] ?? 'Unable to fetch mining config')
// //           .toString();
// //       _safeNotify();
// //     }
// //   }

// //   Future<void> startOrResumeMining({bool silent = false}) async {
// //     if (!silent) {
// //       isLoading = true;
// //       errorMessage = null;
// //       _safeNotify();
// //     }

// //     final response = await MiningService.start();

// //     if (response['success'] == true) {
// //       _userStoppedMining = false;
// //     }

// //     await _applyMiningResponse(response, silent: silent);

// //     if (!silent) {
// //       isLoading = false;
// //       _safeNotify();
// //     }
// //   }

// //   Future<void> refreshStatus({bool silent = false}) async {
// //     if (!silent) {
// //       isLoading = true;
// //       errorMessage = null;
// //       _safeNotify();
// //     }

// //     final response = await MiningService.status();

// //     if (!silent) {
// //       isLoading = false;
// //       _safeNotify();
// //     }

// //     await _applyMiningResponse(response, silent: silent);
// //   }

// //   Future<void> ping() async {
// //     final response = await MiningService.ping();
// //     await _applyMiningResponse(response, silent: true);
// //   }

// //   Future<void> stopMining({bool silent = false}) async {
// //     if (!silent) {
// //       isLoading = true;
// //       errorMessage = null;
// //       _safeNotify();
// //     }

// //     final response = await MiningService.stop();

// //     if (response['success'] == true) {
// //       _userStoppedMining = true;
// //     }

// //     if (!silent) {
// //       isLoading = false;
// //     }

// //     await _applyMiningResponse(response, silent: silent);
// //   }

// //   // ── Ad handling ────────────────────────────────────────────────────────────

// //   Future<void> watchRewardedAd() async {
// //     if (!canWatchAd) {
// //       if (!isRewardedAdReady) await loadRewardedAd();
// //       return;
// //     }

// //     final ad = _rewardedAd;
// //     if (ad == null) {
// //       await loadRewardedAd();
// //       return;
// //     }

// //     final userId = await ApiClient.getUserId() ?? '';

// //     // Generate a unique rewardId BEFORE showing the ad.
// //     // Pass it in customData as JSON so the AdMob SSV callback delivers it
// //     // to the backend, which stores it in MiningAdReward.reward_id.
// //     // We then use the same rewardId when calling /ad-watched so the backend
// //     // can match and consume the verified reward.
// //     final rewardId = _generateUuidLikeId();

// //     ad.setServerSideOptions(
// //       ServerSideVerificationOptions(
// //         userId: userId,
// //         customData: jsonEncode({
// //           'rewardId': rewardId,
// //           'sessionId': _currentSessionId,
// //         }),
// //       ),
// //     );

// //     final dismissCompleter = Completer<void>();
// //     bool earnedReward = false;

// //     isWatchingAd = true;
// //     errorMessage = null;
// //     _safeNotify();

// //     ad.fullScreenContentCallback = FullScreenContentCallback(
// //       onAdDismissedFullScreenContent: (ad) {
// //         ad.dispose();
// //         _rewardedAd = null;
// //         isRewardedAdReady = false;
// //         _advanceRewardedAdUnit('ad dismissed');
// //         if (!dismissCompleter.isCompleted) dismissCompleter.complete();
// //         loadRewardedAd();
// //       },
// //       onAdFailedToShowFullScreenContent: (ad, error) {
// //         ad.dispose();
// //         _rewardedAd = null;
// //         isRewardedAdReady = false;
// //         errorMessage = 'Failed to show ad. Please try again.';
// //         _advanceRewardedAdUnit('ad failed to show (${error.code})');
// //         if (!dismissCompleter.isCompleted) dismissCompleter.complete();
// //         loadRewardedAd();
// //       },
// //     );

// //     await ad.show(
// //       onUserEarnedReward: (ad, reward) async {
// //         earnedReward = true;
// //         _logMining(
// //           'Ad reward earned — rewardId: $rewardId '
// //           'type: ${reward.type} amount: ${reward.amount}',
// //         );
// //         await _reportAdWatchedWithRetry(rewardId);
// //       },
// //     );

// //     await dismissCompleter.future;

// //     isWatchingAd = false;
// //     if (!earnedReward) {
// //       errorMessage = 'Ad closed before reward was granted.';
// //     }
// //     _safeNotify();
// //   }

// //   Future<void> loadRewardedAd({bool resetAttempts = false}) async {
// //     if (!Platform.isAndroid) {
// //       errorMessage = 'Rewarded ads are only supported on Android.';
// //       _safeNotify();
// //       return;
// //     }

// //     if (isRewardedAdLoading) return;

// //     _cancelAdRetryTimer();
// //     if (resetAttempts) _rewardedAdAttempts.clear();

// //     isRewardedAdLoading = true;
// //     errorMessage = null;
// //     _safeNotify();

// //     final adUnitIds = _activeRewardedAdUnitIds;

// //     if (adUnitIds.isEmpty) {
// //       isRewardedAdLoading = false;
// //       errorMessage = 'No rewarded ad units configured.';
// //       _logMining('No rewarded ad units configured.');
// //       _safeNotify();
// //       return;
// //     }

// //     final startIndex = _rewardedAdUnitIndex % adUnitIds.length;

// //     for (var offset = 0; offset < adUnitIds.length; offset++) {
// //       final adUnitId = adUnitIds[(startIndex + offset) % adUnitIds.length];
// //       final attempts = _rewardedAdAttempts[adUnitId] ?? 0;

// //       if (attempts >= _maxAttemptsPerAdUnit) {
// //         _logMining('Skipping ad unit after $attempts attempts: $adUnitId');
// //         continue;
// //       }

// //       _logMining(
// //         'Loading rewarded ad from unit '
// //         '${adUnitIds.indexOf(adUnitId) + 1}/${adUnitIds.length}: '
// //         '$adUnitId (attempt ${attempts + 1}/$_maxAttemptsPerAdUnit)',
// //       );

// //       final loaded = await _tryLoadRewardedAd(adUnitId);
// //       if (loaded) {
// //         _rewardedAdAttempts[adUnitId] = 0;
// //         _adRetryCount = 0;
// //         _currentRewardedAdUnitId = adUnitId;
// //         _logMining('Rewarded ad loaded successfully from: $adUnitId');
// //         return;
// //       }

// //       _rewardedAdAttempts[adUnitId] = attempts + 1;
// //       _advanceRewardedAdUnit('load failed for $adUnitId');
// //     }

// //     isRewardedAdLoading = false;
// //     isRewardedAdReady = false;
// //     _logMining('All rewarded ad units failed to load.');
// //     errorMessage =
// //         'All rewarded ad units failed to load. Tap to retry or wait a moment.';
// //     _scheduleAdRetry();
// //     _safeNotify();
// //   }

// //   Future<bool> _tryLoadRewardedAd(String adUnitId) async {
// //     final completer = Completer<bool>();
// //     _currentRewardedAdUnitId = adUnitId;

// //     await RewardedAd.load(
// //       adUnitId: adUnitId,
// //       request: const AdRequest(),
// //       rewardedAdLoadCallback: RewardedAdLoadCallback(
// //         onAdLoaded: (ad) {
// //           _rewardedAd = ad;
// //           isRewardedAdReady = true;
// //           isRewardedAdLoading = false;
// //           _safeNotify();
// //           if (!completer.isCompleted) completer.complete(true);
// //         },
// //         onAdFailedToLoad: (error) {
// //           _rewardedAd = null;
// //           isRewardedAdReady = false;
// //           errorMessage =
// //               'Rewarded ad failed to load (${error.code}): ${error.message}';
// //           _logMining(
// //             'Load failed for $adUnitId — code ${error.code}: ${error.message}',
// //           );
// //           _safeNotify();
// //           if (!completer.isCompleted) completer.complete(false);
// //         },
// //       ),
// //     );

// //     return completer.future;
// //   }

// //   /// Report a verified ad to the backend. Retries because the AdMob SSV
// //   /// (server-to-server) callback may arrive at the backend slightly after
// //   /// onUserEarnedReward fires on the client.
// //   Future<void> _reportAdWatchedWithRetry(String rewardId) async {
// //     Map<String, dynamic> lastResponse = const <String, dynamic>{};

// //     for (int attempt = 0; attempt < 5; attempt++) {
// //       final adResp = await MiningService.adWatched(
// //         rewardId: rewardId,
// //         adUnitId: rewardedAdUnitId,
// //         adNetwork: 'admob',
// //       );

// //       lastResponse = adResp;

// //       if (adResp['success'] == true) {
// //         _logMining('ad-watched success on attempt ${attempt + 1}');
// //         // The response contains the full mining status payload — apply it.
// //         await _applyMiningResponse(adResp, silent: true);
// //         return;
// //       }

// //       final code = (adResp['statusCode'] as int?) ?? 0;
// //       final msg = (adResp['message'] ?? '').toString().toLowerCase();

// //       final ssvNotYetArrived =
// //           code == 400 ||
// //           code == 404 ||
// //           code == 409 ||
// //           msg.contains('not arrived') ||
// //           msg.contains('ssv') ||
// //           msg.contains('not verified') ||
// //           msg.contains('not found');

// //       _logMining(
// //         'ad-watched attempt ${attempt + 1} — code: $code msg: $msg '
// //         '${ssvNotYetArrived ? "(will retry)" : "(giving up)"}',
// //       );

// //       if (!ssvNotYetArrived || attempt == 4) break;

// //       const delays = [3, 5, 8, 12];
// //       await Future.delayed(Duration(seconds: delays[attempt]));
// //     }

// //     errorMessage = (lastResponse['message'] ?? 'Unable to verify ad reward.')
// //         .toString();
// //     _safeNotify();
// //   }

// //   // ── Internal helpers ───────────────────────────────────────────────────────

// //   String _selectRewardedAdUnitId() {
// //     final units = _activeRewardedAdUnitIds;
// //     if (units.isEmpty) return _testRewardedAdUnitId;
// //     return units[_rewardedAdUnitIndex % units.length];
// //   }

// //   void _advanceRewardedAdUnit(String reason) {
// //     final units = _activeRewardedAdUnitIds;
// //     if (units.isEmpty) return;
// //     _rewardedAdUnitIndex = (_rewardedAdUnitIndex + 1) % units.length;
// //     final nextUnit = units[_rewardedAdUnitIndex];
// //     _logMining('Switching to next rewarded ad unit after $reason: $nextUnit');
// //   }

// //   void _scheduleAdRetry() {
// //     _adRetryTimer?.cancel();
// //     final delay =
// //         _adRetryBackoff[_adRetryCount.clamp(0, _adRetryBackoff.length - 1)];
// //     _adRetryCount++;
// //     _logMining('Scheduling ad retry #$_adRetryCount in ${delay.inSeconds}s');
// //     _adRetryTimer = Timer(delay, () {
// //       if (_isDisposed || isRewardedAdReady || isRewardedAdLoading) return;
// //       _logMining('Retrying rewarded ad load (attempt $_adRetryCount).');
// //       _rewardedAdAttempts.clear();
// //       loadRewardedAd();
// //     });
// //   }

// //   void _cancelAdRetryTimer() {
// //     _adRetryTimer?.cancel();
// //     _adRetryTimer = null;
// //   }

// //   void _logMining(String message) {
// //     debugPrint('[MiningViewModel] $message');
// //   }

// //   Future<void> _applyMiningResponse(
// //     Map<String, dynamic> response, {
// //     bool silent = false,
// //   }) async {
// //     if (response['success'] != true) {
// //       if (!silent) {
// //         errorMessage = (response['message'] ?? 'Mining request failed')
// //             .toString();
// //         _safeNotify();
// //       }
// //       return;
// //     }

// //     final payload = _extractDataMap(response);
// //     final data = payload['data'] is Map<String, dynamic>
// //         ? Map<String, dynamic>.from(payload['data'] as Map<String, dynamic>)
// //         : payload;

// //     _applyConfig(
// //       data['config'] is Map<String, dynamic>
// //           ? Map<String, dynamic>.from(data['config'] as Map<String, dynamic>)
// //           : payload,
// //     );

// //     progress = _toDouble(data['progress']).clamp(0, 1);
// //     timeRemainingSeconds = _toInt(data['timeRemainingSeconds']);
// //     if (data.containsKey('adsRemaining')) {
// //       adsRemaining = _toInt(data['adsRemaining']);
// //     }
// //     tokenMined = _toBool(data['tokenMined']);
// //     requiresRestart = _toBool(data['requiresRestart']);

// //     final session = data['session'];
// //     if (session is Map<String, dynamic>) {
// //       _currentSessionId = session['id']?.toString();
// //       sessionStatus = (session['status'] ?? sessionStatus).toString();
// //       final serverAdsWatched = _toInt(session['adsWatched']);
// //       if (serverAdsWatched >= adsWatched) adsWatched = serverAdsWatched;
// //       boostActive = _toBool(session['boostActive']);
// //       hoursPerToken = _toDouble(
// //         session['hoursPerToken'],
// //         fallback: hoursPerToken > 0 ? hoursPerToken : 24,
// //       );
// //       minedAmount = _toDouble(session['minedAmount']);
// //     } else {
// //       // No session in response — mining is not active.
// //       _currentSessionId = null;
// //     }

// //     if (sessionStatus == 'active') {
// //       _startPingTimer();
// //       _startLocalTicker();
// //     } else {
// //       _stopPingTimer();
// //       _stopLocalTicker();
// //     }

// //     if (tokenMined || requiresRestart) {
// //       lastMinedAt = DateTime.now();
// //       _stopPingTimer();
// //       _stopLocalTicker();
// //     }

// //     _safeNotify();
// //   }

// //   Map<String, dynamic> _extractDataMap(Map<String, dynamic> response) {
// //     final payload = response['data'];
// //     if (payload is Map<String, dynamic>) {
// //       return Map<String, dynamic>.from(payload);
// //     }
// //     return <String, dynamic>{};
// //   }

// //   void _applyConfig(Map<String, dynamic> map) {
// //     if (map.isEmpty) return;
// //     baseHoursPerToken = _toDouble(
// //       map['baseHoursPerToken'],
// //       fallback: baseHoursPerToken,
// //     );
// //     boostHoursPerToken = _toDouble(
// //       map['boostHoursPerToken'],
// //       fallback: boostHoursPerToken,
// //     );
// //     adsPerCycle = _toInt(map['adsPerCycle'], fallback: adsPerCycle);
// //     sessionIdleGraceSeconds = _toInt(
// //       map['sessionIdleGraceSeconds'],
// //       fallback: sessionIdleGraceSeconds,
// //     );
// //     isConfigActive = map['isActive'] is bool
// //         ? map['isActive'] as bool
// //         : isConfigActive;
// //     migrationUnlocked = map['migrationUnlocked'] is bool
// //         ? map['migrationUnlocked'] as bool
// //         : migrationUnlocked;
// //     migrationDeductionPercentage = _toDouble(
// //       map['migrationDeductionPercentage'],
// //       fallback: migrationDeductionPercentage,
// //     );
// //   }

// //   // ── Timers ─────────────────────────────────────────────────────────────────

// //   void _startPingTimer() {
// //     _pingTimer?.cancel();
// //     _pingTimer = Timer.periodic(const Duration(seconds: 45), (_) => ping());
// //   }

// //   void _stopPingTimer() {
// //     _pingTimer?.cancel();
// //     _pingTimer = null;
// //   }

// //   void _startLocalTicker() {
// //     _localTickTimer?.cancel();
// //     _localTickTimer = Timer.periodic(const Duration(seconds: 1), (_) {
// //       if (timeRemainingSeconds <= 0) return;
// //       timeRemainingSeconds = (timeRemainingSeconds - 1).clamp(0, 1 << 30);
// //       final cycleSeconds = (hoursPerToken * 3600).round();
// //       if (cycleSeconds > 0) {
// //         progress = (1 - (timeRemainingSeconds / cycleSeconds)).clamp(0, 1);
// //       }
// //       _safeNotify();
// //     });
// //   }

// //   void _stopLocalTicker() {
// //     _localTickTimer?.cancel();
// //     _localTickTimer = null;
// //   }

// //   void _disposeRewardedAd() {
// //     _rewardedAd?.dispose();
// //     _rewardedAd = null;
// //     isRewardedAdReady = false;
// //   }

// //   // ── Utilities ──────────────────────────────────────────────────────────────

// //   String _generateUuidLikeId() {
// //     final random = Random();
// //     String block(int length) {
// //       const chars = '0123456789abcdef';
// //       return List<String>.generate(
// //         length,
// //         (_) => chars[random.nextInt(chars.length)],
// //       ).join();
// //     }

// //     return '${block(8)}-${block(4)}-${block(4)}-${block(4)}-${block(12)}';
// //   }

// //   int _toInt(dynamic value, {int fallback = 0}) {
// //     if (value is int) return value;
// //     if (value is num) return value.toInt();
// //     return int.tryParse(value?.toString() ?? '') ?? fallback;
// //   }

// //   double _toDouble(dynamic value, {double fallback = 0}) {
// //     if (value is double) return value;
// //     if (value is num) return value.toDouble();
// //     return double.tryParse(value?.toString() ?? '') ?? fallback;
// //   }

// //   bool _toBool(dynamic value) {
// //     if (value is bool) return value;
// //     final text = value?.toString().toLowerCase();
// //     return text == 'true' || text == '1';
// //   }

// //   String formatDuration() {
// //     final hours = timeRemainingSeconds ~/ 3600;
// //     final minutes = (timeRemainingSeconds % 3600) ~/ 60;
// //     final seconds = timeRemainingSeconds % 60;
// //     String two(int v) => v.toString().padLeft(2, '0');
// //     return '${two(hours)}:${two(minutes)}:${two(seconds)}';
// //   }

// //   @override
// //   void dispose() {
// //     _isDisposed = true;
// //     _stopPingTimer();
// //     _stopLocalTicker();
// //     _cancelAdRetryTimer();
// //     _disposeRewardedAd();
// //     super.dispose();
// //   }

// //   void _safeNotify() {
// //     if (_isDisposed) return;
// //     notifyListeners();
// //   }
// // }
// // Mining View Model

// import 'dart:async';
// import 'dart:convert';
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
//   static const List<Duration> _adRetryBackoff = [
//     Duration(seconds: 60),
//     Duration(minutes: 2),
//     Duration(minutes: 5),
//     Duration(minutes: 10),
//   ];
//   int _adRetryCount = 0;

//   String get rewardedAdUnitId =>
//       _currentRewardedAdUnitId ?? _selectRewardedAdUnitId();

//   // ── Config (fetched from /api/mining/config) ───────────────────────────────
//   double baseHoursPerToken = 24;
//   double boostHoursPerToken = 12;
//   int adsPerCycle = 5;
//   int sessionIdleGraceSeconds = 60;
//   bool isConfigActive = true;

//   // ── Migration config (from /api/mining/config) ─────────────────────────────
//   bool migrationUnlocked = false;
//   double migrationDeductionPercentage = 0;

//   // ── Balances ───────────────────────────────────────────────────────────────
//   double miningWallet = 0;
//   double accountBalance = 0;

//   // ── Latest migration request state ─────────────────────────────────────────
//   String? migrationStatus; // pending | approved | rejected | null
//   String? migrationRejectionReason;
//   DateTime? migrationRequestedAt;
//   DateTime? migrationReviewedAt;

//   bool isSubmittingMigration = false;

//   // ── Mining state ───────────────────────────────────────────────────────────
//   double progress = 0;
//   int timeRemainingSeconds = 0;
//   int adsRemaining = 0;
//   bool tokenMined = false;
//   bool requiresRestart = false;

//   bool boostActive = false;
//   int adsWatched = 0;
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
//   bool _userStoppedMining = false;

//   /// Current active session ID from the server, used in SSV customData.
//   String? _currentSessionId;

//   // ── Computed ───────────────────────────────────────────────────────────────

//   bool get isMiningActive =>
//       sessionStatus == 'active' && !tokenMined && !requiresRestart;

//   bool get canWatchAd => adsRemaining > 0 && isRewardedAdReady && !isWatchingAd;

//   bool get canRetryAdLoad =>
//       adsRemaining > 0 &&
//       !isRewardedAdReady &&
//       !isRewardedAdLoading &&
//       !isWatchingAd;

//   bool get hasPendingMigration => migrationStatus == 'pending';

//   bool get canMigrateCoins =>
//       migrationUnlocked &&
//       miningWallet > 0 &&
//       !hasPendingMigration &&
//       !isSubmittingMigration &&
//       !isLoading;

//   double get migrationDeductionAmount =>
//       (miningWallet * migrationDeductionPercentage) / 100;

//   double get migrationFinalAmount => miningWallet - migrationDeductionAmount;

//   List<String> get _activeRewardedAdUnitIds {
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
//       await refreshStatus(silent: true);
//       await refreshMigrationState(silent: true);
//       await loadRewardedAd();
//       return;
//     }

//     await refreshStatus(silent: true);
//     await refreshMigrationState(silent: true);

//     if (!_userStoppedMining && sessionStatus == 'active') {
//       _startPingTimer();
//       _startLocalTicker();
//     }

//     if (!isRewardedAdReady) {
//       await loadRewardedAd();
//     }
//   }

//   Future<void> onScreenHidden() async {
//     _stopPingTimer();
//     _stopLocalTicker();
//     _cancelAdRetryTimer();
//     _disposeRewardedAd();
//   }

//   Future<void> onAppLifecycleChanged(AppLifecycleState state) async {
//     if (state == AppLifecycleState.resumed) {
//       await refreshStatus(silent: true);
//       await refreshMigrationState(silent: true);
//       if (!_userStoppedMining && sessionStatus == 'active') {
//         _startPingTimer();
//         _startLocalTicker();
//       }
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

//     if (response['success'] == true) {
//       _userStoppedMining = false;
//     }

//     await _applyMiningResponse(response, silent: silent);

//     if (!silent) {
//       isLoading = false;
//       _safeNotify();
//     }
//   }

//   Future<void> refreshStatus({bool silent = false}) async {
//     if (!silent) {
//       isLoading = true;
//       errorMessage = null;
//       _safeNotify();
//     }

//     final response = await MiningService.status();

//     if (!silent) {
//       isLoading = false;
//       _safeNotify();
//     }

//     await _applyMiningResponse(response, silent: silent);
//   }

//   Future<void> ping() async {
//     final response = await MiningService.ping();
//     await _applyMiningResponse(response, silent: true);
//   }

//   Future<void> stopMining({bool silent = false}) async {
//     if (!silent) {
//       isLoading = true;
//       errorMessage = null;
//       _safeNotify();
//     }

//     final response = await MiningService.stop();

//     if (response['success'] == true) {
//       _userStoppedMining = true;
//     }

//     if (!silent) {
//       isLoading = false;
//     }

//     await _applyMiningResponse(response, silent: silent);
//   }

//   // ── Migration API calls ────────────────────────────────────────────────────

//   Future<void> refreshMigrationState({bool silent = false}) async {
//     if (!silent) {
//       isLoading = true;
//       errorMessage = null;
//       _safeNotify();
//     }

//     final response = await MiningService.myMigrationRequests();

//     if (!silent) {
//       isLoading = false;
//     }

//     if (response['success'] != true) {
//       if (!silent) {
//         errorMessage =
//             (response['message'] ?? 'Unable to fetch migration status')
//                 .toString();
//         _safeNotify();
//       }
//       return;
//     }

//     final payload = _extractDataMap(response);
//     final listRaw = payload['data'];

//     if (listRaw is List) {
//       final requests = listRaw
//           .whereType<Map>()
//           .map((e) => Map<String, dynamic>.from(e as Map))
//           .toList();

//       if (requests.isEmpty) {
//         migrationStatus = null;
//         migrationRejectionReason = null;
//         migrationRequestedAt = null;
//         migrationReviewedAt = null;
//         _safeNotify();
//         return;
//       }

//       requests.sort((a, b) {
//         final aDate =
//             DateTime.tryParse((a['requestedAt'] ?? '').toString()) ??
//             DateTime.fromMillisecondsSinceEpoch(0);
//         final bDate =
//             DateTime.tryParse((b['requestedAt'] ?? '').toString()) ??
//             DateTime.fromMillisecondsSinceEpoch(0);
//         return bDate.compareTo(aDate);
//       });

//       _applyMigrationRequestMap(requests.first);
//       _safeNotify();
//       return;
//     }

//     _safeNotify();
//   }

//   Future<bool> submitMigrationRequest() async {
//     if (!canMigrateCoins) return false;

//     isSubmittingMigration = true;
//     errorMessage = null;
//     _safeNotify();

//     final response = await MiningService.createMigrationRequest();

//     isSubmittingMigration = false;

//     if (response['success'] != true) {
//       errorMessage =
//           (response['message'] ?? 'Unable to submit migration request')
//               .toString();
//       _safeNotify();
//       return false;
//     }

//     final payload = _extractDataMap(response);
//     final reqData = payload['data'];
//     if (reqData is Map<String, dynamic>) {
//       _applyMigrationRequestMap(reqData);
//       final user = reqData['user'];
//       if (user is Map<String, dynamic>) {
//         miningWallet = _toDouble(user['miningWallet'], fallback: miningWallet);
//         accountBalance = _toDouble(
//           user['accountBalance'],
//           fallback: accountBalance,
//         );
//       }
//     } else {
//       migrationStatus = 'pending';
//       migrationRejectionReason = null;
//       migrationRequestedAt = DateTime.now();
//       migrationReviewedAt = null;
//     }

//     _safeNotify();
//     return true;
//   }

//   void _applyMigrationRequestMap(Map<String, dynamic> request) {
//     migrationStatus = (request['status'] ?? '').toString().toLowerCase();
//     migrationRejectionReason = request['rejectionReason']?.toString();

//     final requestedAtRaw = request['requestedAt']?.toString();
//     final reviewedAtRaw = request['reviewedAt']?.toString();

//     migrationRequestedAt = requestedAtRaw == null
//         ? null
//         : DateTime.tryParse(requestedAtRaw);
//     migrationReviewedAt = reviewedAtRaw == null
//         ? null
//         : DateTime.tryParse(reviewedAtRaw);

//     if (request.containsKey('totalMinedCoins')) {
//       miningWallet = _toDouble(
//         request['totalMinedCoins'],
//         fallback: miningWallet,
//       );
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

//     final userId = await ApiClient.getUserId() ?? '';
//     final rewardId = _generateUuidLikeId();

//     ad.setServerSideOptions(
//       ServerSideVerificationOptions(
//         userId: userId,
//         customData: jsonEncode({
//           'rewardId': rewardId,
//           'sessionId': _currentSessionId,
//         }),
//       ),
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
//         _logMining(
//           'Ad reward earned — rewardId: $rewardId '
//           'type: ${reward.type} amount: ${reward.amount}',
//         );
//         await _reportAdWatchedWithRetry(rewardId);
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
//         _adRetryCount = 0;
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

//   Future<void> _reportAdWatchedWithRetry(String rewardId) async {
//     Map<String, dynamic> lastResponse = const <String, dynamic>{};

//     for (int attempt = 0; attempt < 5; attempt++) {
//       final adResp = await MiningService.adWatched(
//         rewardId: rewardId,
//         adUnitId: rewardedAdUnitId,
//         adNetwork: 'admob',
//       );

//       lastResponse = adResp;

//       if (adResp['success'] == true) {
//         _logMining('ad-watched success on attempt ${attempt + 1}');
//         await _applyMiningResponse(adResp, silent: true);
//         return;
//       }

//       final code = (adResp['statusCode'] as int?) ?? 0;
//       final msg = (adResp['message'] ?? '').toString().toLowerCase();

//       final ssvNotYetArrived =
//           code == 400 ||
//           code == 404 ||
//           code == 409 ||
//           msg.contains('not arrived') ||
//           msg.contains('ssv') ||
//           msg.contains('not verified') ||
//           msg.contains('not found');

//       _logMining(
//         'ad-watched attempt ${attempt + 1} — code: $code msg: $msg '
//         '${ssvNotYetArrived ? "(will retry)" : "(giving up)"}',
//       );

//       if (!ssvNotYetArrived || attempt == 4) break;

//       const delays = [3, 5, 8, 12];
//       await Future.delayed(Duration(seconds: delays[attempt]));
//     }

//     errorMessage = (lastResponse['message'] ?? 'Unable to verify ad reward.')
//         .toString();
//     _safeNotify();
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
//     final delay =
//         _adRetryBackoff[_adRetryCount.clamp(0, _adRetryBackoff.length - 1)];
//     _adRetryCount++;
//     _logMining('Scheduling ad retry #$_adRetryCount in ${delay.inSeconds}s');
//     _adRetryTimer = Timer(delay, () {
//       if (_isDisposed || isRewardedAdReady || isRewardedAdLoading) return;
//       _logMining('Retrying rewarded ad load (attempt $_adRetryCount).');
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
//     if (data.containsKey('adsRemaining')) {
//       adsRemaining = _toInt(data['adsRemaining']);
//     }
//     tokenMined = _toBool(data['tokenMined']);
//     requiresRestart = _toBool(data['requiresRestart']);

//     if (data.containsKey('miningWallet')) {
//       miningWallet = _toDouble(data['miningWallet'], fallback: miningWallet);
//     }

//     if (data.containsKey('accountBalance')) {
//       accountBalance = _toDouble(
//         data['accountBalance'],
//         fallback: accountBalance,
//       );
//     }

//     final session = data['session'];
//     if (session is Map<String, dynamic>) {
//       _currentSessionId = session['id']?.toString();
//       sessionStatus = (session['status'] ?? sessionStatus).toString();
//       final serverAdsWatched = _toInt(session['adsWatched']);
//       if (serverAdsWatched >= adsWatched) adsWatched = serverAdsWatched;
//       boostActive = _toBool(session['boostActive']);
//       hoursPerToken = _toDouble(
//         session['hoursPerToken'],
//         fallback: hoursPerToken > 0 ? hoursPerToken : 24,
//       );
//       minedAmount = _toDouble(session['minedAmount']);
//     } else {
//       _currentSessionId = null;
//     }

//     if (sessionStatus == 'active') {
//       _startPingTimer();
//       _startLocalTicker();
//     } else {
//       _stopPingTimer();
//       _stopLocalTicker();
//     }

//     if (tokenMined || requiresRestart) {
//       lastMinedAt = DateTime.now();
//       _stopPingTimer();
//       _stopLocalTicker();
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
//     baseHoursPerToken = _toDouble(
//       map['baseHoursPerToken'],
//       fallback: baseHoursPerToken,
//     );
//     boostHoursPerToken = _toDouble(
//       map['boostHoursPerToken'],
//       fallback: boostHoursPerToken,
//     );
//     adsPerCycle = _toInt(map['adsPerCycle'], fallback: adsPerCycle);
//     sessionIdleGraceSeconds = _toInt(
//       map['sessionIdleGraceSeconds'],
//       fallback: sessionIdleGraceSeconds,
//     );
//     isConfigActive = map['isActive'] is bool
//         ? map['isActive'] as bool
//         : isConfigActive;

//     migrationUnlocked = map['migrationUnlocked'] is bool
//         ? map['migrationUnlocked'] as bool
//         : migrationUnlocked;

//     migrationDeductionPercentage = _toDouble(
//       map['migrationDeductionPercentage'],
//       fallback: migrationDeductionPercentage,
//     ).clamp(0, 100).toDouble();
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

// Mining View Model

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:apex_investment_project/services/api_client.dart';
import 'package:apex_investment_project/services/mining_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class MiningViewModel extends ChangeNotifier {
  // ── Ad Unit IDs ────────────────────────────────────────────────────────────
  static const List<String> _productionRewardedAdUnitIds = [
    'ca-app-pub-7142115583651872/9600992182',
    'ca-app-pub-7142115583651872/1389924706',
    'ca-app-pub-7142115583651872/1198353019',
    'ca-app-pub-7142115583651872/7228197444',
    'ca-app-pub-7142115583651872/4602034106',
  ];
  static const String _testRewardedAdUnitId =
      'ca-app-pub-3940256099942544/5224354917';

  // ── Always use production ads (even in debug/test builds) ─────────────────
  static const bool _useProductionRewardedAdsInDebug = true;

  // ── Ad rotation state ──────────────────────────────────────────────────────
  String? _currentRewardedAdUnitId;
  int _rewardedAdUnitIndex = 0;
  final Map<String, int> _rewardedAdAttempts = <String, int>{};
  static const int _maxAttemptsPerAdUnit = 3;
  static const List<Duration> _adRetryBackoff = [
    Duration(seconds: 60),
    Duration(minutes: 2),
    Duration(minutes: 5),
    Duration(minutes: 10),
  ];
  int _adRetryCount = 0;

  String get rewardedAdUnitId =>
      _currentRewardedAdUnitId ?? _selectRewardedAdUnitId();

  // ── Config (fetched from /api/mining/config) ───────────────────────────────
  double baseHoursPerToken = 24;
  double boostHoursPerToken = 12;
  int adsPerCycle = 5;
  int sessionIdleGraceSeconds = 60;
  bool isConfigActive = true;

  // ── Migration config (from /api/mining/config) ─────────────────────────────
  bool migrationUnlocked = false;
  double migrationDeductionPercentage = 0;

  // ── Balances ───────────────────────────────────────────────────────────────
  double miningWallet = 0;
  double accountBalance = 0;

  // ── Latest migration request state ─────────────────────────────────────────
  String? migrationStatus; // pending | approved | rejected | null
  String? migrationRejectionReason;
  DateTime? migrationRequestedAt;
  DateTime? migrationReviewedAt;

  bool isSubmittingMigration = false;

  // ── Mining state ───────────────────────────────────────────────────────────
  double progress = 0;
  int timeRemainingSeconds = 0;
  int adsRemaining = 0;
  bool tokenMined = false;
  bool requiresRestart = false;

  bool boostActive = false;
  int adsWatched = 0;
  double hoursPerToken = 24;
  double minedAmount = 0;
  String sessionStatus = 'idle';

  // ── UI state ───────────────────────────────────────────────────────────────
  bool isLoading = false;
  bool isWatchingAd = false;
  bool isRewardedAdLoading = false;
  bool isRewardedAdReady = false;
  String? errorMessage;

  DateTime? lastMinedAt;

  // ── Internal ───────────────────────────────────────────────────────────────
  Timer? _pingTimer;
  Timer? _localTickTimer;
  Timer? _adRetryTimer;
  Timer? _migrationPollTimer;
  RewardedAd? _rewardedAd;
  bool _isInitialized = false;
  bool _isDisposed = false;
  bool _userStoppedMining = false;

  /// Current active session ID from the server, used in SSV customData.
  String? _currentSessionId;

  // ── Computed ───────────────────────────────────────────────────────────────

  bool get isMiningActive =>
      sessionStatus == 'active' && !tokenMined && !requiresRestart;

  bool get canWatchAd => adsRemaining > 0 && isRewardedAdReady && !isWatchingAd;

  bool get canRetryAdLoad =>
      adsRemaining > 0 &&
      !isRewardedAdReady &&
      !isRewardedAdLoading &&
      !isWatchingAd;

  bool get hasPendingMigration => migrationStatus == 'pending';

  bool get canMigrateCoins =>
      migrationUnlocked &&
      miningWallet > 0 &&
      !hasPendingMigration &&
      !isSubmittingMigration &&
      !isLoading;

  double get migrationDeductionAmount =>
      (miningWallet * migrationDeductionPercentage) / 100;

  double get migrationFinalAmount => miningWallet - migrationDeductionAmount;

  List<String> get _activeRewardedAdUnitIds {
    if (kDebugMode && !_useProductionRewardedAdsInDebug) {
      return <String>[_testRewardedAdUnitId];
    }
    return List<String>.from(_productionRewardedAdUnitIds);
  }

  // ── Lifecycle ──────────────────────────────────────────────────────────────

  Future<void> onScreenVisible() async {
    _rewardedAdAttempts.clear();
    _cancelAdRetryTimer();

    if (!_isInitialized) {
      _isInitialized = true;
      await fetchConfig();
      await refreshStatus(silent: true);
      await refreshMigrationState(silent: true);
      await loadRewardedAd();
      return;
    }

    await refreshStatus(silent: true);
    await refreshMigrationState(silent: true);

    if (!_userStoppedMining && sessionStatus == 'active') {
      _startPingTimer();
      _startLocalTicker();
    }

    if (!isRewardedAdReady) {
      await loadRewardedAd();
    }
  }

  Future<void> onScreenHidden() async {
    _stopPingTimer();
    _stopLocalTicker();
    _cancelAdRetryTimer();
    _stopMigrationPollTimer();
    _disposeRewardedAd();
  }

  Future<void> onAppLifecycleChanged(AppLifecycleState state) async {
    if (state == AppLifecycleState.resumed) {
      await refreshStatus(silent: true);
      await refreshMigrationState(silent: true);
      if (!_userStoppedMining && sessionStatus == 'active') {
        _startPingTimer();
        _startLocalTicker();
      }
      if (!isRewardedAdReady && !isRewardedAdLoading) {
        await loadRewardedAd();
      }
      return;
    }

    if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      _stopPingTimer();
      _stopLocalTicker();
      _stopMigrationPollTimer();
    }
  }

  // ── API calls ──────────────────────────────────────────────────────────────

  Future<void> fetchConfig({bool silent = false}) async {
    if (!silent) {
      isLoading = true;
      errorMessage = null;
      _safeNotify();
    }

    final response = await MiningService.fetchConfig();
    if (response['success'] == true) {
      final payload = _extractDataMap(response);
      _applyConfig(payload);
      if (!silent) {
        isLoading = false;
        _safeNotify();
      }
      return;
    }

    if (!silent) {
      isLoading = false;
      errorMessage = (response['message'] ?? 'Unable to fetch mining config')
          .toString();
      _safeNotify();
    }
  }

  Future<void> startOrResumeMining({bool silent = false}) async {
    if (!silent) {
      isLoading = true;
      errorMessage = null;
      _safeNotify();
    }

    final response = await MiningService.start();

    if (response['success'] == true) {
      _userStoppedMining = false;
    }

    await _applyMiningResponse(response, silent: silent);

    if (!silent) {
      isLoading = false;
      _safeNotify();
    }
  }

  Future<void> refreshStatus({bool silent = false}) async {
    if (!silent) {
      isLoading = true;
      errorMessage = null;
      _safeNotify();
    }

    final response = await MiningService.status();

    if (!silent) {
      isLoading = false;
      _safeNotify();
    }

    await _applyMiningResponse(response, silent: silent);
  }

  Future<void> ping() async {
    final response = await MiningService.ping();
    await _applyMiningResponse(response, silent: true);
  }

  Future<void> stopMining({bool silent = false}) async {
    if (!silent) {
      isLoading = true;
      errorMessage = null;
      _safeNotify();
    }

    final response = await MiningService.stop();

    if (response['success'] == true) {
      _userStoppedMining = true;
    }

    if (!silent) {
      isLoading = false;
    }

    await _applyMiningResponse(response, silent: silent);
  }

  // ── Migration API calls ────────────────────────────────────────────────────

  Future<void> refreshMigrationState({bool silent = false}) async {
    if (!silent) {
      isLoading = true;
      errorMessage = null;
      _safeNotify();
    }

    final response = await MiningService.myMigrationRequests();

    if (!silent) {
      isLoading = false;
    }

    if (response['success'] != true) {
      if (!silent) {
        errorMessage =
            (response['message'] ?? 'Unable to fetch migration status')
                .toString();
        _safeNotify();
      }
      return;
    }

    final payload = _extractDataMap(response);
    final listRaw = payload['data'];

    if (listRaw is List) {
      final requests = listRaw
          .whereType<Map>()
          .map((e) => Map<String, dynamic>.from(e as Map))
          .toList();

      if (requests.isEmpty) {
        // ── FIX: No migration requests at all — user has never migrated.
        // The miningWallet balance cannot come from my-requests in this case.
        // It must come from /mining/status (miningWallet field, present only
        // after token credit) or from the session's minedAmount accumulation.
        // We keep whatever value was already loaded and do NOT zero it out.
        migrationStatus = null;
        migrationRejectionReason = null;
        migrationRequestedAt = null;
        migrationReviewedAt = null;
        // Restart migration poll (noop when not pending)
        _startMigrationPollTimer();
        _safeNotify();
        return;
      }

      requests.sort((a, b) {
        final aDate =
            DateTime.tryParse((a['requestedAt'] ?? '').toString()) ??
            DateTime.fromMillisecondsSinceEpoch(0);
        final bDate =
            DateTime.tryParse((b['requestedAt'] ?? '').toString()) ??
            DateTime.fromMillisecondsSinceEpoch(0);
        return bDate.compareTo(aDate);
      });

      _applyMigrationRequestMap(requests.first);
      _startMigrationPollTimer();
      _safeNotify();
      return;
    }

    _safeNotify();
  }

  Future<bool> submitMigrationRequest() async {
    if (!canMigrateCoins) return false;

    isSubmittingMigration = true;
    errorMessage = null;
    _safeNotify();

    final response = await MiningService.createMigrationRequest();

    isSubmittingMigration = false;

    if (response['success'] != true) {
      errorMessage =
          (response['message'] ?? 'Unable to submit migration request')
              .toString();
      _safeNotify();
      return false;
    }

    final payload = _extractDataMap(response);
    final reqData = payload['data'];
    if (reqData is Map<String, dynamic>) {
      _applyMigrationRequestMap(reqData);
      final user = reqData['user'];
      if (user is Map<String, dynamic>) {
        miningWallet = _toDouble(user['miningWallet'], fallback: miningWallet);
        accountBalance = _toDouble(
          user['accountBalance'],
          fallback: accountBalance,
        );
      }
    } else {
      migrationStatus = 'pending';
      migrationRejectionReason = null;
      migrationRequestedAt = DateTime.now();
      migrationReviewedAt = null;
    }

    _startMigrationPollTimer();
    _safeNotify();
    return true;
  }

  void _applyMigrationRequestMap(Map<String, dynamic> request) {
    migrationStatus = (request['status'] ?? '').toString().toLowerCase();
    migrationRejectionReason = request['rejectionReason']?.toString();

    final requestedAtRaw = request['requestedAt']?.toString();
    final reviewedAtRaw = request['reviewedAt']?.toString();

    migrationRequestedAt = requestedAtRaw == null
        ? null
        : DateTime.tryParse(requestedAtRaw);
    migrationReviewedAt = reviewedAtRaw == null
        ? null
        : DateTime.tryParse(reviewedAtRaw);

    // ── FIX: Read totalMinedCoins for ALL statuses.
    // • pending  → coins not yet moved, totalMinedCoins IS the current balance
    // • approved → coins moved to accountBalance; set miningWallet to 0
    // • rejected → request was rejected, user still has their coins;
    //              totalMinedCoins reflects balance at submission time and is
    //              the best proxy we have for the current balance.
    if (request.containsKey('totalMinedCoins')) {
      final coins = _toDouble(request['totalMinedCoins'], fallback: 0);
      switch (migrationStatus) {
        case 'approved':
          // Coins transferred — mining wallet is now zero on the server.
          miningWallet = 0;
          // Reflect the credited amount in accountBalance if not already set.
          final finalAmt = _toDouble(request['finalAmount'], fallback: 0);
          if (finalAmt > 0 && accountBalance < finalAmt) {
            accountBalance = finalAmt;
          }
          break;
        case 'pending':
        case 'rejected':
        default:
          // Use totalMinedCoins as the current balance. Never zero it unless
          // the server explicitly says 0 AND we have no better value.
          if (coins > 0) {
            miningWallet = coins;
          } else if (miningWallet == 0) {
            // coins is 0 and we have no cached value — leave at 0 but don't
            // overwrite a previously-loaded non-zero balance.
            miningWallet = 0;
          }
          break;
      }
    }
  }

  // ── Migration polling ──────────────────────────────────────────────────────

  void _startMigrationPollTimer() {
    _stopMigrationPollTimer();
    // Only poll while a request is pending — no changes to detect otherwise.
    if (migrationStatus != 'pending') return;

    _migrationPollTimer = Timer.periodic(const Duration(seconds: 45), (
      _,
    ) async {
      await refreshMigrationState(silent: true);
      if (migrationStatus != 'pending') {
        _stopMigrationPollTimer();
      }
    });
  }

  void _stopMigrationPollTimer() {
    _migrationPollTimer?.cancel();
    _migrationPollTimer = null;
  }

  // ── Ad handling ────────────────────────────────────────────────────────────

  Future<void> watchRewardedAd() async {
    if (!canWatchAd) {
      if (!isRewardedAdReady) await loadRewardedAd();
      return;
    }

    final ad = _rewardedAd;
    if (ad == null) {
      await loadRewardedAd();
      return;
    }

    final userId = await ApiClient.getUserId() ?? '';
    final rewardId = _generateUuidLikeId();

    ad.setServerSideOptions(
      ServerSideVerificationOptions(
        userId: userId,
        customData: jsonEncode({
          'rewardId': rewardId,
          'sessionId': _currentSessionId,
        }),
      ),
    );

    final dismissCompleter = Completer<void>();
    bool earnedReward = false;

    isWatchingAd = true;
    errorMessage = null;
    _safeNotify();

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _rewardedAd = null;
        isRewardedAdReady = false;
        _advanceRewardedAdUnit('ad dismissed');
        if (!dismissCompleter.isCompleted) dismissCompleter.complete();
        loadRewardedAd();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        _rewardedAd = null;
        isRewardedAdReady = false;
        errorMessage = 'Failed to show ad. Please try again.';
        _advanceRewardedAdUnit('ad failed to show (${error.code})');
        if (!dismissCompleter.isCompleted) dismissCompleter.complete();
        loadRewardedAd();
      },
    );

    await ad.show(
      onUserEarnedReward: (ad, reward) async {
        earnedReward = true;
        _logMining(
          'Ad reward earned — rewardId: $rewardId '
          'type: ${reward.type} amount: ${reward.amount}',
        );
        await _reportAdWatchedWithRetry(rewardId);
      },
    );

    await dismissCompleter.future;

    isWatchingAd = false;
    if (!earnedReward) {
      errorMessage = 'Ad closed before reward was granted.';
    }
    _safeNotify();
  }

  Future<void> loadRewardedAd({bool resetAttempts = false}) async {
    if (!Platform.isAndroid) {
      errorMessage = 'Rewarded ads are only supported on Android.';
      _safeNotify();
      return;
    }

    if (isRewardedAdLoading) return;

    _cancelAdRetryTimer();
    if (resetAttempts) _rewardedAdAttempts.clear();

    isRewardedAdLoading = true;
    errorMessage = null;
    _safeNotify();

    final adUnitIds = _activeRewardedAdUnitIds;

    if (adUnitIds.isEmpty) {
      isRewardedAdLoading = false;
      errorMessage = 'No rewarded ad units configured.';
      _logMining('No rewarded ad units configured.');
      _safeNotify();
      return;
    }

    final startIndex = _rewardedAdUnitIndex % adUnitIds.length;

    for (var offset = 0; offset < adUnitIds.length; offset++) {
      final adUnitId = adUnitIds[(startIndex + offset) % adUnitIds.length];
      final attempts = _rewardedAdAttempts[adUnitId] ?? 0;

      if (attempts >= _maxAttemptsPerAdUnit) {
        _logMining('Skipping ad unit after $attempts attempts: $adUnitId');
        continue;
      }

      _logMining(
        'Loading rewarded ad from unit '
        '${adUnitIds.indexOf(adUnitId) + 1}/${adUnitIds.length}: '
        '$adUnitId (attempt ${attempts + 1}/$_maxAttemptsPerAdUnit)',
      );

      final loaded = await _tryLoadRewardedAd(adUnitId);
      if (loaded) {
        _rewardedAdAttempts[adUnitId] = 0;
        _adRetryCount = 0;
        _currentRewardedAdUnitId = adUnitId;
        _logMining('Rewarded ad loaded successfully from: $adUnitId');
        return;
      }

      _rewardedAdAttempts[adUnitId] = attempts + 1;
      _advanceRewardedAdUnit('load failed for $adUnitId');
    }

    isRewardedAdLoading = false;
    isRewardedAdReady = false;
    _logMining('All rewarded ad units failed to load.');
    errorMessage =
        'All rewarded ad units failed to load. Tap to retry or wait a moment.';
    _scheduleAdRetry();
    _safeNotify();
  }

  Future<bool> _tryLoadRewardedAd(String adUnitId) async {
    final completer = Completer<bool>();
    _currentRewardedAdUnitId = adUnitId;

    await RewardedAd.load(
      adUnitId: adUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewardedAd = ad;
          isRewardedAdReady = true;
          isRewardedAdLoading = false;
          _safeNotify();
          if (!completer.isCompleted) completer.complete(true);
        },
        onAdFailedToLoad: (error) {
          _rewardedAd = null;
          isRewardedAdReady = false;
          errorMessage =
              'Rewarded ad failed to load (${error.code}): ${error.message}';
          _logMining(
            'Load failed for $adUnitId — code ${error.code}: ${error.message}',
          );
          _safeNotify();
          if (!completer.isCompleted) completer.complete(false);
        },
      ),
    );

    return completer.future;
  }

  Future<void> _reportAdWatchedWithRetry(String rewardId) async {
    Map<String, dynamic> lastResponse = const <String, dynamic>{};

    for (int attempt = 0; attempt < 5; attempt++) {
      final adResp = await MiningService.adWatched(
        rewardId: rewardId,
        adUnitId: rewardedAdUnitId,
        adNetwork: 'admob',
      );

      lastResponse = adResp;

      if (adResp['success'] == true) {
        _logMining('ad-watched success on attempt ${attempt + 1}');
        await _applyMiningResponse(adResp, silent: true);
        return;
      }

      final code = (adResp['statusCode'] as int?) ?? 0;
      final msg = (adResp['message'] ?? '').toString().toLowerCase();

      final ssvNotYetArrived =
          code == 400 ||
          code == 404 ||
          code == 409 ||
          msg.contains('not arrived') ||
          msg.contains('ssv') ||
          msg.contains('not verified') ||
          msg.contains('not found');

      _logMining(
        'ad-watched attempt ${attempt + 1} — code: $code msg: $msg '
        '${ssvNotYetArrived ? "(will retry)" : "(giving up)"}',
      );

      if (!ssvNotYetArrived || attempt == 4) break;

      const delays = [3, 5, 8, 12];
      await Future.delayed(Duration(seconds: delays[attempt]));
    }

    errorMessage = (lastResponse['message'] ?? 'Unable to verify ad reward.')
        .toString();
    _safeNotify();
  }

  // ── Internal helpers ───────────────────────────────────────────────────────

  String _selectRewardedAdUnitId() {
    final units = _activeRewardedAdUnitIds;
    if (units.isEmpty) return _testRewardedAdUnitId;
    return units[_rewardedAdUnitIndex % units.length];
  }

  void _advanceRewardedAdUnit(String reason) {
    final units = _activeRewardedAdUnitIds;
    if (units.isEmpty) return;
    _rewardedAdUnitIndex = (_rewardedAdUnitIndex + 1) % units.length;
    final nextUnit = units[_rewardedAdUnitIndex];
    _logMining('Switching to next rewarded ad unit after $reason: $nextUnit');
  }

  void _scheduleAdRetry() {
    _adRetryTimer?.cancel();
    final delay =
        _adRetryBackoff[_adRetryCount.clamp(0, _adRetryBackoff.length - 1)];
    _adRetryCount++;
    _logMining('Scheduling ad retry #$_adRetryCount in ${delay.inSeconds}s');
    _adRetryTimer = Timer(delay, () {
      if (_isDisposed || isRewardedAdReady || isRewardedAdLoading) return;
      _logMining('Retrying rewarded ad load (attempt $_adRetryCount).');
      _rewardedAdAttempts.clear();
      loadRewardedAd();
    });
  }

  void _cancelAdRetryTimer() {
    _adRetryTimer?.cancel();
    _adRetryTimer = null;
  }

  void _logMining(String message) {
    debugPrint('[MiningViewModel] $message');
  }

  Future<void> _applyMiningResponse(
    Map<String, dynamic> response, {
    bool silent = false,
  }) async {
    if (response['success'] != true) {
      if (!silent) {
        errorMessage = (response['message'] ?? 'Mining request failed')
            .toString();
        _safeNotify();
      }
      return;
    }

    final payload = _extractDataMap(response);
    final data = payload['data'] is Map<String, dynamic>
        ? Map<String, dynamic>.from(payload['data'] as Map<String, dynamic>)
        : payload;

    _applyConfig(
      data['config'] is Map<String, dynamic>
          ? Map<String, dynamic>.from(data['config'] as Map<String, dynamic>)
          : payload,
    );

    progress = _toDouble(data['progress']).clamp(0, 1);
    timeRemainingSeconds = _toInt(data['timeRemainingSeconds']);
    if (data.containsKey('adsRemaining')) {
      adsRemaining = _toInt(data['adsRemaining']);
    }
    tokenMined = _toBool(data['tokenMined']);
    requiresRestart = _toBool(data['requiresRestart']);

    // ── FIX: miningWallet from /mining/status is ONLY present when a token
    // was just credited. Do NOT use its absence to zero the balance — only
    // update when the key is present AND the value is greater than zero.
    if (data.containsKey('miningWallet')) {
      final incoming = _toDouble(data['miningWallet'], fallback: 0);
      if (incoming > 0) {
        miningWallet = incoming;
      }
    }

    if (data.containsKey('accountBalance')) {
      accountBalance = _toDouble(
        data['accountBalance'],
        fallback: accountBalance,
      );
    }

    final session = data['session'];
    if (session is Map<String, dynamic>) {
      _currentSessionId = session['id']?.toString();
      sessionStatus = (session['status'] ?? sessionStatus).toString();
      final serverAdsWatched = _toInt(session['adsWatched']);
      if (serverAdsWatched >= adsWatched) adsWatched = serverAdsWatched;
      boostActive = _toBool(session['boostActive']);
      hoursPerToken = _toDouble(
        session['hoursPerToken'],
        fallback: hoursPerToken > 0 ? hoursPerToken : 24,
      );
      minedAmount = _toDouble(session['minedAmount']);

      // ── FIX: minedAmount accumulates during the session and IS the
      // in-progress mining balance. When there is no miningWallet key in the
      // response (normal case mid-session), use minedAmount as a live proxy
      // so the UI always shows a non-zero value to the user.
      if (!data.containsKey('miningWallet') && minedAmount > 0) {
        miningWallet = minedAmount;
      }
    } else {
      _currentSessionId = null;
    }

    if (sessionStatus == 'active') {
      _startPingTimer();
      _startLocalTicker();
    } else {
      _stopPingTimer();
      _stopLocalTicker();
    }

    if (tokenMined || requiresRestart) {
      lastMinedAt = DateTime.now();
      _stopPingTimer();
      _stopLocalTicker();
    }

    _safeNotify();
  }

  Map<String, dynamic> _extractDataMap(Map<String, dynamic> response) {
    final payload = response['data'];
    if (payload is Map<String, dynamic>) {
      return Map<String, dynamic>.from(payload);
    }
    return <String, dynamic>{};
  }

  void _applyConfig(Map<String, dynamic> map) {
    if (map.isEmpty) return;
    baseHoursPerToken = _toDouble(
      map['baseHoursPerToken'],
      fallback: baseHoursPerToken,
    );
    boostHoursPerToken = _toDouble(
      map['boostHoursPerToken'],
      fallback: boostHoursPerToken,
    );
    adsPerCycle = _toInt(map['adsPerCycle'], fallback: adsPerCycle);
    sessionIdleGraceSeconds = _toInt(
      map['sessionIdleGraceSeconds'],
      fallback: sessionIdleGraceSeconds,
    );
    isConfigActive = map['isActive'] is bool
        ? map['isActive'] as bool
        : isConfigActive;

    migrationUnlocked = map['migrationUnlocked'] is bool
        ? map['migrationUnlocked'] as bool
        : migrationUnlocked;

    migrationDeductionPercentage = _toDouble(
      map['migrationDeductionPercentage'],
      fallback: migrationDeductionPercentage,
    ).clamp(0, 100).toDouble();
  }

  // ── Timers ─────────────────────────────────────────────────────────────────

  void _startPingTimer() {
    _pingTimer?.cancel();
    _pingTimer = Timer.periodic(const Duration(seconds: 45), (_) => ping());
  }

  void _stopPingTimer() {
    _pingTimer?.cancel();
    _pingTimer = null;
  }

  void _startLocalTicker() {
    _localTickTimer?.cancel();
    _localTickTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (timeRemainingSeconds <= 0) return;
      timeRemainingSeconds = (timeRemainingSeconds - 1).clamp(0, 1 << 30);
      final cycleSeconds = (hoursPerToken * 3600).round();
      if (cycleSeconds > 0) {
        progress = (1 - (timeRemainingSeconds / cycleSeconds)).clamp(0, 1);
      }
      _safeNotify();
    });
  }

  void _stopLocalTicker() {
    _localTickTimer?.cancel();
    _localTickTimer = null;
  }

  void _disposeRewardedAd() {
    _rewardedAd?.dispose();
    _rewardedAd = null;
    isRewardedAdReady = false;
  }

  // ── Utilities ──────────────────────────────────────────────────────────────

  String _generateUuidLikeId() {
    final random = Random();
    String block(int length) {
      const chars = '0123456789abcdef';
      return List<String>.generate(
        length,
        (_) => chars[random.nextInt(chars.length)],
      ).join();
    }

    return '${block(8)}-${block(4)}-${block(4)}-${block(4)}-${block(12)}';
  }

  int _toInt(dynamic value, {int fallback = 0}) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? fallback;
  }

  double _toDouble(dynamic value, {double fallback = 0}) {
    if (value is double) return value;
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '') ?? fallback;
  }

  bool _toBool(dynamic value) {
    if (value is bool) return value;
    final text = value?.toString().toLowerCase();
    return text == 'true' || text == '1';
  }

  String formatDuration() {
    final hours = timeRemainingSeconds ~/ 3600;
    final minutes = (timeRemainingSeconds % 3600) ~/ 60;
    final seconds = timeRemainingSeconds % 60;
    String two(int v) => v.toString().padLeft(2, '0');
    return '${two(hours)}:${two(minutes)}:${two(seconds)}';
  }

  @override
  void dispose() {
    _isDisposed = true;
    _stopPingTimer();
    _stopLocalTicker();
    _cancelAdRetryTimer();
    _stopMigrationPollTimer();
    _disposeRewardedAd();
    super.dispose();
  }

  /// Resets all mining state on logout
  Future<void> resetOnLogout() async {
    try {
      _stopPingTimer();
      _stopLocalTicker();
      _cancelAdRetryTimer();
      _disposeRewardedAd();

      // Reset all state variables to their initial values
      progress = 0;
      timeRemainingSeconds = 0;
      adsRemaining = 0;
      tokenMined = false;
      requiresRestart = false;
      boostActive = false;
      adsWatched = 0;
      hoursPerToken = 24;
      minedAmount = 0;
      sessionStatus = 'idle';
      isLoading = false;
      isWatchingAd = false;
      isRewardedAdLoading = false;
      isRewardedAdReady = false;
      errorMessage = null;
      lastMinedAt = null;

      miningWallet = 0;
      accountBalance = 0;
      migrationStatus = null;
      migrationRejectionReason = null;
      migrationRequestedAt = null;
      migrationReviewedAt = null;
      isSubmittingMigration = false;

      _isInitialized = false;
      _userStoppedMining = false;
      _currentSessionId = null;
      _rewardedAdUnitIndex = 0;
      _currentRewardedAdUnitId = null;
      _adRetryCount = 0;
      _rewardedAdAttempts.clear();

      debugPrint('[MiningViewModel] Reset on logout');
      _safeNotify();
    } catch (e) {
      debugPrint('[MiningViewModel] Error resetting on logout: $e');
    }
  }

  void _safeNotify() {
    if (_isDisposed) return;
    notifyListeners();
  }
}
