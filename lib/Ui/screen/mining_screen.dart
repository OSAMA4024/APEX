// // // // import 'package:apex_investment_project/core/theme/appcolors.dart';
// // // // import 'package:apex_investment_project/Ui/screen/Bottom_nav_bar_Screen.dart';
// // // // import 'package:apex_investment_project/viewmodels/mining_view_model.dart';
// // // // import 'package:flutter/material.dart';
// // // // import 'package:provider/provider.dart';

// // // // class MiningScreen extends StatefulWidget {
// // // //   const MiningScreen({super.key});

// // // //   @override
// // // //   State<MiningScreen> createState() => _MiningScreenState();
// // // // }

// // // // class _MiningScreenState extends State<MiningScreen>
// // // //     with WidgetsBindingObserver {
// // // //   @override
// // // //   void initState() {
// // // //     super.initState();
// // // //     WidgetsBinding.instance.addObserver(this);
// // // //     WidgetsBinding.instance.addPostFrameCallback((_) {
// // // //       context.read<MiningViewModel>().onScreenVisible();
// // // //     });
// // // //   }

// // // //   @override
// // // //   void didChangeAppLifecycleState(AppLifecycleState state) {
// // // //     context.read<MiningViewModel>().onAppLifecycleChanged(state);
// // // //   }

// // // //   @override
// // // //   void dispose() {
// // // //     WidgetsBinding.instance.removeObserver(this);
// // // //     context.read<MiningViewModel>().onScreenHidden();
// // // //     super.dispose();
// // // //   }

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Consumer<MiningViewModel>(
// // // //       builder: (context, vm, _) {
// // // //         final theme = Theme.of(context);

// // // //         return WillPopScope(
// // // //           onWillPop: () async {
// // // //             vm.onScreenHidden();
// // // //             if (Navigator.of(context).canPop()) {
// // // //               Navigator.of(context).pop();
// // // //             } else {
// // // //               Navigator.of(context).pushAndRemoveUntil(
// // // //                 MaterialPageRoute(
// // // //                   builder: (_) => const BottomNav(initialIndex: 0),
// // // //                 ),
// // // //                 (route) => false,
// // // //               );
// // // //             }
// // // //             return false;
// // // //           },
// // // //           child: Scaffold(
// // // //             backgroundColor: Colors.black,
// // // //             body: RefreshIndicator(
// // // //               onRefresh: () async {
// // // //                 await vm.fetchConfig(silent: true);
// // // //                 await vm.refreshStatus();
// // // //               },
// // // //               child: ListView(
// // // //                 padding: const EdgeInsets.all(16),
// // // //                 children: [
// // // //                   const SizedBox(height: 26),
// // // //                   const SizedBox(height: 26),
// // // //                   _heroCard(context, vm),
// // // //                   const SizedBox(height: 16),
// // // //                   _statsCard(context, vm),
// // // //                   const SizedBox(height: 16),
// // // //                   _actionsCard(context, vm),

// // // //                   if (vm.errorMessage != null && vm.errorMessage!.isNotEmpty)
// // // //                     Padding(
// // // //                       padding: const EdgeInsets.only(top: 12),
// // // //                       child: _errorBox(vm.errorMessage!),
// // // //                     ),

// // // //                   if (vm.lastMinedAt != null)
// // // //                     Padding(
// // // //                       padding: const EdgeInsets.only(top: 12),
// // // //                       child: _successBox(
// // // //                         '1 Apex Coin mined. New cycle started automatically.',
// // // //                       ),
// // // //                     ),
// // // //                 ],
// // // //               ),
// // // //             ),
// // // //           ),
// // // //         );
// // // //       },
// // // //     );
// // // //   }

// // // //   // ---------------- HERO CARD ----------------
// // // //   Widget _heroCard(BuildContext context, MiningViewModel vm) {
// // // //     return Container(
// // // //       padding: const EdgeInsets.all(20),
// // // //       decoration: BoxDecoration(
// // // //         gradient: AppColors.surfaceGradient,
// // // //         borderRadius: BorderRadius.circular(20),
// // // //         boxShadow: [
// // // //           BoxShadow(
// // // //             color: Colors.black.withOpacity(0.4),
// // // //             blurRadius: 20,
// // // //             offset: const Offset(0, 10),
// // // //           ),
// // // //         ],
// // // //       ),
// // // //       child: Column(
// // // //         children: [
// // // //           Stack(
// // // //             alignment: Alignment.center,
// // // //             children: [
// // // //               SizedBox(
// // // //                 height: 170,
// // // //                 width: 170,
// // // //                 child: CircularProgressIndicator(
// // // //                   value: vm.progress,
// // // //                   strokeWidth: 10,
// // // //                   backgroundColor: Colors.black,
// // // //                   valueColor: AlwaysStoppedAnimation(
// // // //                     vm.boostActive ? Colors.greenAccent : Colors.blueAccent,
// // // //                   ),
// // // //                 ),
// // // //               ),
// // // //               Column(
// // // //                 children: [
// // // //                   Text(
// // // //                     '${(vm.progress * 100).toStringAsFixed(1)}%',
// // // //                     style: const TextStyle(
// // // //                       fontSize: 30,
// // // //                       fontWeight: FontWeight.bold,
// // // //                       color: Colors.white,
// // // //                     ),
// // // //                   ),
// // // //                   const SizedBox(height: 6),
// // // //                   Text(
// // // //                     vm.boostActive ? "BOOST ACTIVE" : "MINING",
// // // //                     style: TextStyle(
// // // //                       color: vm.boostActive
// // // //                           ? Colors.greenAccent
// // // //                           : Colors.blueAccent,
// // // //                       fontWeight: FontWeight.w600,
// // // //                     ),
// // // //                   ),
// // // //                 ],
// // // //               ),
// // // //             ],
// // // //           ),
// // // //           const SizedBox(height: 16),
// // // //           Text(
// // // //             'Remaining: ${vm.formatDuration()}',
// // // //             style: const TextStyle(
// // // //               color: Colors.white,
// // // //               fontWeight: FontWeight.w500,
// // // //             ),
// // // //           ),
// // // //           const SizedBox(height: 6),
// // // //           Text(
// // // //             'Mined: ${vm.minedAmount.toStringAsFixed(6)} coins',
// // // //             style: const TextStyle(color: Colors.white),
// // // //           ),
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }

// // // //   // ---------------- STATS CARD ----------------
// // // //   Widget _statsCard(BuildContext context, MiningViewModel vm) {
// // // //     return Container(
// // // //       padding: const EdgeInsets.all(16),
// // // //       decoration: BoxDecoration(
// // // //         gradient: AppColors.surfaceGradient,
// // // //         borderRadius: BorderRadius.circular(20),
// // // //       ),
// // // //       child: Column(
// // // //         children: [
// // // //           _row("Ads Remaining", "${vm.adsRemaining} / ${vm.adsPerCycle}"),
// // // //           _row("Ads Watched", "${vm.adsWatched}"),
// // // //           _row("Speed", "${vm.hoursPerToken.toStringAsFixed(0)}h/token"),
// // // //           _row("Status", vm.sessionStatus),
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }

// // // //   Widget _row(String title, String value) {
// // // //     return Padding(
// // // //       padding: const EdgeInsets.symmetric(vertical: 6),
// // // //       child: Row(
// // // //         children: [
// // // //           Expanded(
// // // //             child: Text(title, style: const TextStyle(color: Colors.white60)),
// // // //           ),
// // // //           Text(
// // // //             value,
// // // //             style: const TextStyle(
// // // //               color: Colors.white,
// // // //               fontWeight: FontWeight.bold,
// // // //             ),
// // // //           ),
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }

// // // //   // ---------------- ACTIONS ----------------
// // // //   Widget _actionsCard(BuildContext context, MiningViewModel vm) {
// // // //     return Column(
// // // //       children: [
// // // //         SizedBox(
// // // //           width: double.infinity,
// // // //           height: 52,
// // // //           child: ElevatedButton(
// // // //             onPressed: vm.canWatchAd
// // // //                 ? vm.watchRewardedAd
// // // //                 : vm.canRetryAdLoad
// // // //                 ? () => vm.loadRewardedAd(resetAttempts: true)
// // // //                 : null,
// // // //             style: ElevatedButton.styleFrom(
// // // //               backgroundColor: Colors.blueAccent,
// // // //               shape: RoundedRectangleBorder(
// // // //                 borderRadius: BorderRadius.circular(14),
// // // //               ),
// // // //             ),
// // // //             child: vm.isWatchingAd || vm.isRewardedAdLoading
// // // //                 ? const SizedBox(
// // // //                     height: 22,
// // // //                     width: 22,
// // // //                     child: CircularProgressIndicator(
// // // //                       color: Colors.white,
// // // //                       strokeWidth: 2.5,
// // // //                     ),
// // // //                   )
// // // //                 : Text(_adButtonLabel(vm)),
// // // //           ),
// // // //         ),
// // // //         const SizedBox(height: 12),
// // // //         Row(
// // // //           children: [
// // // //             _btn("Start", vm.startOrResumeMining, vm.isLoading),
// // // //             const SizedBox(width: 10),
// // // //             _btn("Status", vm.refreshStatus, vm.isLoading),
// // // //             const SizedBox(width: 10),
// // // //             _btn("Stop", vm.stopMining, vm.isLoading),
// // // //           ],
// // // //         ),
// // // //       ],
// // // //     );
// // // //   }

// // // //   String _adButtonLabel(MiningViewModel vm) {
// // // //     if (vm.adsRemaining <= 0) return 'Boost Completed';
// // // //     if (vm.isRewardedAdReady) return 'Watch Ad for Boost';
// // // //     if (vm.canRetryAdLoad) return 'Retry Loading Ad';
// // // //     return 'Loading Ad...';
// // // //   }

// // // //   Widget _btn(String text, VoidCallback onTap, bool disabled) {
// // // //     return Expanded(
// // // //       child: OutlinedButton(
// // // //         onPressed: disabled ? null : onTap,
// // // //         style: OutlinedButton.styleFrom(
// // // //           foregroundColor: Colors.white,
// // // //           side: const BorderSide(color: Colors.white24),
// // // //           shape: RoundedRectangleBorder(
// // // //             borderRadius: BorderRadius.circular(12),
// // // //           ),
// // // //         ),
// // // //         child: Text(text),
// // // //       ),
// // // //     );
// // // //   }

// // // //   // ---------------- STATUS BOXES ----------------
// // // //   Widget _errorBox(String msg) {
// // // //     return Container(
// // // //       padding: const EdgeInsets.all(12),
// // // //       decoration: BoxDecoration(
// // // //         color: Colors.red.withOpacity(0.15),
// // // //         borderRadius: BorderRadius.circular(12),
// // // //       ),
// // // //       child: Text(msg, style: const TextStyle(color: Colors.redAccent)),
// // // //     );
// // // //   }

// // // //   Widget _successBox(String msg) {
// // // //     return Container(
// // // //       padding: const EdgeInsets.all(12),
// // // //       decoration: BoxDecoration(
// // // //         color: Colors.green.withOpacity(0.15),
// // // //         borderRadius: BorderRadius.circular(12),
// // // //       ),
// // // //       child: Text(msg, style: const TextStyle(color: Colors.greenAccent)),
// // // //     );
// // // //   }
// // // // }
// // // import 'package:apex_investment_project/core/theme/appcolors.dart';
// // // import 'package:apex_investment_project/Ui/screen/Bottom_nav_bar_Screen.dart';
// // // import 'package:apex_investment_project/viewmodels/mining_view_model.dart';
// // // import 'package:flutter/material.dart';
// // // import 'package:provider/provider.dart';

// // // class MiningScreen extends StatefulWidget {
// // //   const MiningScreen({super.key});

// // //   @override
// // //   State<MiningScreen> createState() => _MiningScreenState();
// // // }

// // // class _MiningScreenState extends State<MiningScreen>
// // //     with WidgetsBindingObserver, SingleTickerProviderStateMixin {
// // //   late AnimationController _pulseController;
// // //   late Animation<double> _pulseAnimation;

// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     WidgetsBinding.instance.addObserver(this);
// // //     WidgetsBinding.instance.addPostFrameCallback((_) {
// // //       context.read<MiningViewModel>().onScreenVisible();
// // //     });

// // //     // Pulse animation for the mining ring
// // //     _pulseController = AnimationController(
// // //       vsync: this,
// // //       duration: const Duration(seconds: 2),
// // //     )..repeat(reverse: true);

// // //     _pulseAnimation = Tween<double>(begin: 0.85, end: 1.0).animate(
// // //       CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
// // //     );
// // //   }

// // //   @override
// // //   void didChangeAppLifecycleState(AppLifecycleState state) {
// // //     context.read<MiningViewModel>().onAppLifecycleChanged(state);
// // //   }

// // //   @override
// // //   void dispose() {
// // //     WidgetsBinding.instance.removeObserver(this);
// // //     _pulseController.dispose();
// // //     context.read<MiningViewModel>().onScreenHidden();
// // //     super.dispose();
// // //   }

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Consumer<MiningViewModel>(
// // //       builder: (context, vm, _) {
// // //         return WillPopScope(
// // //           onWillPop: () async {
// // //             vm.onScreenHidden();
// // //             if (Navigator.of(context).canPop()) {
// // //               Navigator.of(context).pop();
// // //             } else {
// // //               Navigator.of(context).pushAndRemoveUntil(
// // //                 MaterialPageRoute(
// // //                   builder: (_) => const BottomNav(initialIndex: 0),
// // //                 ),
// // //                 (route) => false,
// // //               );
// // //             }
// // //             return false;
// // //           },
// // //           child: Scaffold(
// // //             backgroundColor: AppColors.backgroundDark,
// // //             body: RefreshIndicator(
// // //               color: AppColors.primaryYellow,
// // //               backgroundColor: AppColors.surface2,
// // //               onRefresh: () async {
// // //                 await vm.fetchConfig(silent: true);
// // //                 await vm.refreshStatus();
// // //               },
// // //               child: ListView(
// // //                 padding: const EdgeInsets.fromLTRB(16, 56, 16, 32),
// // //                 children: [
// // //                   _screenHeader(),
// // //                   const SizedBox(height: 24),
// // //                   _miningRingCard(vm),
// // //                   const SizedBox(height: 16),
// // //                   _statsRow(vm),
// // //                   const SizedBox(height: 16),
// // //                   _adBoostCard(vm),
// // //                   const SizedBox(height: 16),
// // //                   _controlsCard(vm),

// // //                   if (vm.errorMessage != null &&
// // //                       vm.errorMessage!.isNotEmpty) ...[
// // //                     const SizedBox(height: 12),
// // //                     _statusBanner(message: vm.errorMessage!, isSuccess: false),
// // //                   ],

// // //                   if (vm.lastMinedAt != null) ...[
// // //                     const SizedBox(height: 12),
// // //                     _statusBanner(
// // //                       message:
// // //                           '1 Apex Coin mined successfully. New cycle started.',
// // //                       isSuccess: true,
// // //                     ),
// // //                   ],

// // //                   const SizedBox(height: 40),
// // //                 ],
// // //               ),
// // //             ),
// // //           ),
// // //         );
// // //       },
// // //     );
// // //   }

// // //   // ── SCREEN HEADER ─────────────────────────────────────────────────────────────

// // //   Widget _screenHeader() {
// // //     return Row(
// // //       children: [
// // //         Container(
// // //           width: 4,
// // //           height: 24,
// // //           decoration: BoxDecoration(
// // //             color: AppColors.primaryYellow,
// // //             borderRadius: BorderRadius.circular(2),
// // //           ),
// // //         ),
// // //         const SizedBox(width: 10),
// // //         const Text(
// // //           'Apex Mining',
// // //           style: TextStyle(
// // //             fontSize: 22,
// // //             fontWeight: FontWeight.w800,
// // //             color: AppColors.textPrimary,
// // //             letterSpacing: 0.5,
// // //           ),
// // //         ),
// // //         const Spacer(),
// // //         Container(
// // //           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
// // //           decoration: BoxDecoration(
// // //             color: AppColors.primaryYellow.withOpacity(0.12),
// // //             borderRadius: BorderRadius.circular(20),
// // //             border: Border.all(color: AppColors.primaryYellow.withOpacity(0.3)),
// // //           ),
// // //           child: const Row(
// // //             mainAxisSize: MainAxisSize.min,
// // //             children: [
// // //               Icon(Icons.circle, color: AppColors.primaryYellow, size: 8),
// // //               SizedBox(width: 6),
// // //               Text(
// // //                 'LIVE',
// // //                 style: TextStyle(
// // //                   fontSize: 11,
// // //                   fontWeight: FontWeight.w800,
// // //                   color: AppColors.primaryYellow,
// // //                   letterSpacing: 1.5,
// // //                 ),
// // //               ),
// // //             ],
// // //           ),
// // //         ),
// // //       ],
// // //     );
// // //   }

// // //   // ── MINING RING HERO CARD ─────────────────────────────────────────────────────

// // //   // Widget _miningRingCard(MiningViewModel vm) {
// // //   //   final ringColor = vm.boostActive
// // //   //       ? AppColors.success
// // //   //       : AppColors.primaryYellow;

// // //   //   return Container(
// // //   //     padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
// // //   //     decoration: BoxDecoration(
// // //   //       gradient: LinearGradient(
// // //   //         begin: Alignment.topLeft,
// // //   //         end: Alignment.bottomRight,
// // //   //         colors: [
// // //   //           AppColors.primaryYellow,
// // //   //           AppColors.lightYellow,
// // //   //           AppColors.primaryYellow,
// // //   //         ],
// // //   //       ),
// // //   //       borderRadius: BorderRadius.circular(28),
// // //   //       boxShadow: [
// // //   //         BoxShadow(
// // //   //           color: AppColors.primaryYellow.withOpacity(0.3),
// // //   //           blurRadius: 24,
// // //   //           spreadRadius: 0,
// // //   //           offset: const Offset(0, 10),
// // //   //         ),
// // //   //       ],
// // //   //     ),
// // //   //     child: Column(
// // //   //       children: [
// // //   //         // Status badge
// // //   //         Container(
// // //   //           padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
// // //   //           decoration: BoxDecoration(
// // //   //             color: AppColors.black.withOpacity(0.12),
// // //   //             borderRadius: BorderRadius.circular(20),
// // //   //           ),
// // //   //           child: Row(
// // //   //             mainAxisSize: MainAxisSize.min,
// // //   //             children: [
// // //   //               Icon(
// // //   //                 vm.boostActive ? Icons.bolt : Icons.memory,
// // //   //                 color: AppColors.black,
// // //   //                 size: 14,
// // //   //               ),
// // //   //               const SizedBox(width: 6),
// // //   //               Text(
// // //   //                 vm.boostActive ? 'BOOST ACTIVE' : 'MINING IN PROGRESS',
// // //   //                 style: const TextStyle(
// // //   //                   fontSize: 11,
// // //   //                   fontWeight: FontWeight.w800,
// // //   //                   color: AppColors.black,
// // //   //                   letterSpacing: 1.5,
// // //   //                 ),
// // //   //               ),
// // //   //             ],
// // //   //           ),
// // //   //         ),

// // //   //         const SizedBox(height: 28),

// // //   //         // Animated ring
// // //   //         AnimatedBuilder(
// // //   //           animation: _pulseAnimation,
// // //   //           builder: (_, __) {
// // //   //             return Transform.scale(
// // //   //               scale: _pulseAnimation.value,
// // //   //               child: SizedBox(
// // //   //                 height: 180,
// // //   //                 width: 180,
// // //   //                 child: Stack(
// // //   //                   alignment: Alignment.center,
// // //   //                   children: [
// // //   //                     // Outer decorative ring
// // //   //                     Container(
// // //   //                       width: 180,
// // //   //                       height: 180,
// // //   //                       decoration: BoxDecoration(
// // //   //                         shape: BoxShape.circle,
// // //   //                         border: Border.all(
// // //   //                           color: AppColors.black.withOpacity(0.08),
// // //   //                           width: 1,
// // //   //                         ),
// // //   //                       ),
// // //   //                     ),
// // //   //                     // Progress ring
// // //   //                     CircularProgressIndicator(
// // //   //                       value: vm.progress,
// // //   //                       strokeWidth: 12,
// // //   //                       backgroundColor: AppColors.black.withOpacity(0.1),
// // //   //                       valueColor: AlwaysStoppedAnimation<Color>(
// // //   //                         AppColors.black.withOpacity(0.75),
// // //   //                       ),
// // //   //                       strokeCap: StrokeCap.round,
// // //   //                     ),
// // //   //                     // Center content
// // //   //                     Column(
// // //   //                       mainAxisAlignment: MainAxisAlignment.center,
// // //   //                       children: [
// // //   //                         Text(
// // //   //                           '${(vm.progress * 100).toStringAsFixed(1)}%',
// // //   //                           style: const TextStyle(
// // //   //                             fontSize: 36,
// // //   //                             fontWeight: FontWeight.w900,
// // //   //                             color: AppColors.black,
// // //   //                             height: 1,
// // //   //                           ),
// // //   //                         ),
// // //   //                         const SizedBox(height: 4),
// // //   //                         Text(
// // //   //                           'complete',
// // //   //                           style: TextStyle(
// // //   //                             fontSize: 12,
// // //   //                             fontWeight: FontWeight.w600,
// // //   //                             color: AppColors.black.withOpacity(0.6),
// // //   //                           ),
// // //   //                         ),
// // //   //                       ],
// // //   //                     ),
// // //   //                   ],
// // //   //                 ),
// // //   //               ),
// // //   //             );
// // //   //           },
// // //   //         ),

// // //   //         const SizedBox(height: 28),

// // //   //         // Time remaining + mined amount row
// // //   //         Row(
// // //   //           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// // //   //           children: [
// // //   //             _heroStat(Icons.timer_outlined, 'Time Left', vm.formatDuration()),
// // //   //             Container(
// // //   //               width: 1,
// // //   //               height: 40,
// // //   //               color: AppColors.black.withOpacity(0.15),
// // //   //             ),
// // //   //             _heroStat(
// // //   //               Icons.diamond_outlined,
// // //   //               'Mined',
// // //   //               '${vm.minedAmount.toStringAsFixed(4)} coins',
// // //   //             ),
// // //   //           ],
// // //   //         ),
// // //   //       ],
// // //   //     ),
// // //   //   );
// // //   // }

// // //   // Widget _heroStat(IconData icon, String label, String value) {
// // //   //   return Column(
// // //   //     children: [
// // //   //       Icon(icon, color: AppColors.black.withOpacity(0.6), size: 18),
// // //   //       const SizedBox(height: 4),
// // //   //       Text(
// // //   //         label,
// // //   //         style: TextStyle(
// // //   //           fontSize: 11,
// // //   //           fontWeight: FontWeight.w600,
// // //   //           color: AppColors.black.withOpacity(0.55),
// // //   //         ),
// // //   //       ),
// // //   //       const SizedBox(height: 2),
// // //   //       Text(
// // //   //         value,
// // //   //         style: const TextStyle(
// // //   //           fontSize: 14,
// // //   //           fontWeight: FontWeight.w800,
// // //   //           color: AppColors.black,
// // //   //         ),
// // //   //       ),
// // //   //     ],
// // //   //   );
// // //   // }

// // //   // // ── STATS ROW (4 mini cards) ──────────────────────────────────────────────────

// // //   Widget _statsRow(MiningViewModel vm) {
// // //     return Row(
// // //       children: [
// // //         Expanded(
// // //           child: _miniStat(
// // //             icon: Icons.play_circle_outline,
// // //             label: 'Ads Left',
// // //             value: '${vm.adsRemaining}/${vm.adsPerCycle}',
// // //             accent: AppColors.primaryYellow,
// // //           ),
// // //         ),
// // //         const SizedBox(width: 10),
// // //         Expanded(
// // //           child: _miniStat(
// // //             icon: Icons.visibility_outlined,
// // //             label: 'Watched',
// // //             value: '${vm.adsWatched}',
// // //             accent: AppColors.success,
// // //           ),
// // //         ),
// // //         const SizedBox(width: 10),
// // //         Expanded(
// // //           child: _miniStat(
// // //             icon: Icons.speed_outlined,
// // //             label: 'Speed',
// // //             value: '${vm.hoursPerToken.toStringAsFixed(0)}h',
// // //             accent: AppColors.primaryYellow,
// // //           ),
// // //         ),
// // //         const SizedBox(width: 10),
// // //         Expanded(
// // //           child: _miniStat(
// // //             icon: Icons.info_outline,
// // //             label: 'Status',
// // //             value: vm.sessionStatus,
// // //             accent: AppColors.textSecondary,
// // //             smallText: true,
// // //           ),
// // //         ),
// // //       ],
// // //     );
// // //   }

// // //   Widget _miniStat({
// // //     required IconData icon,
// // //     required String label,
// // //     required String value,
// // //     required Color accent,
// // //     bool smallText = false,
// // //   }) {
// // //     return Container(
// // //       padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
// // //       decoration: BoxDecoration(
// // //         color: AppColors.surface2,
// // //         borderRadius: BorderRadius.circular(16),
// // //         border: Border.all(color: accent.withOpacity(0.2), width: 1),
// // //       ),
// // //       child: Column(
// // //         children: [
// // //           Icon(icon, color: accent, size: 20),
// // //           const SizedBox(height: 6),
// // //           Text(
// // //             value,
// // //             maxLines: 1,
// // //             overflow: TextOverflow.ellipsis,
// // //             style: TextStyle(
// // //               fontSize: smallText ? 10 : 13,
// // //               fontWeight: FontWeight.w800,
// // //               color: AppColors.textPrimary,
// // //             ),
// // //           ),
// // //           const SizedBox(height: 2),
// // //           Text(
// // //             label,
// // //             style: const TextStyle(
// // //               fontSize: 10,
// // //               color: AppColors.textSecondary,
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }

// // //   // ── AD BOOST CARD ─────────────────────────────────────────────────────────────

// // //   Widget _adBoostCard(MiningViewModel vm) {
// // //     return Container(
// // //       padding: const EdgeInsets.all(20),
// // //       decoration: BoxDecoration(
// // //         color: AppColors.surface2,
// // //         borderRadius: BorderRadius.circular(20),
// // //         border: Border.all(color: AppColors.success.withOpacity(0.2), width: 1),
// // //       ),
// // //       child: Row(
// // //         children: [
// // //           // Boost icon
// // //           Container(
// // //             width: 52,
// // //             height: 52,
// // //             decoration: BoxDecoration(
// // //               color: AppColors.success.withOpacity(0.1),
// // //               borderRadius: BorderRadius.circular(14),
// // //               border: Border.all(color: AppColors.success.withOpacity(0.25)),
// // //             ),
// // //             child: const Icon(Icons.bolt, color: AppColors.success, size: 28),
// // //           ),
// // //           const SizedBox(width: 16),
// // //           // Text info
// // //           Expanded(
// // //             child: Column(
// // //               crossAxisAlignment: CrossAxisAlignment.start,
// // //               children: [
// // //                 const Text(
// // //                   'Watch Ad — Boost Mining',
// // //                   style: TextStyle(
// // //                     fontSize: 14,
// // //                     fontWeight: FontWeight.w700,
// // //                     color: AppColors.textPrimary,
// // //                   ),
// // //                 ),
// // //                 const SizedBox(height: 4),
// // //                 Text(
// // //                   vm.adsRemaining > 0
// // //                       ? '${vm.adsRemaining} boosts remaining this cycle'
// // //                       : 'All boosts used for this cycle',
// // //                   style: const TextStyle(
// // //                     fontSize: 12,
// // //                     color: AppColors.textSecondary,
// // //                   ),
// // //                 ),
// // //                 // Mini progress bar
// // //                 const SizedBox(height: 8),
// // //                 ClipRRect(
// // //                   borderRadius: BorderRadius.circular(4),
// // //                   child: LinearProgressIndicator(
// // //                     value: vm.adsPerCycle > 0
// // //                         ? vm.adsWatched / vm.adsPerCycle
// // //                         : 0,
// // //                     minHeight: 5,
// // //                     backgroundColor: AppColors.textSecondary.withOpacity(0.12),
// // //                     valueColor: const AlwaysStoppedAnimation<Color>(
// // //                       AppColors.success,
// // //                     ),
// // //                   ),
// // //                 ),
// // //               ],
// // //             ),
// // //           ),
// // //           const SizedBox(width: 14),
// // //           // Watch button
// // //           GestureDetector(
// // //             onTap: vm.canWatchAd
// // //                 ? vm.watchRewardedAd
// // //                 : vm.canRetryAdLoad
// // //                 ? () => vm.loadRewardedAd(resetAttempts: true)
// // //                 : null,
// // //             child: Container(
// // //               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
// // //               decoration: BoxDecoration(
// // //                 gradient:
// // //                     vm.adsRemaining > 0 && (vm.canWatchAd || vm.canRetryAdLoad)
// // //                     ? const LinearGradient(
// // //                         colors: [
// // //                           AppColors.primaryYellow,
// // //                           AppColors.lightYellow,
// // //                         ],
// // //                       )
// // //                     : null,
// // //                 color: vm.adsRemaining <= 0 || vm.isWatchingAd
// // //                     ? AppColors.textSecondary.withOpacity(0.1)
// // //                     : null,
// // //                 borderRadius: BorderRadius.circular(12),
// // //                 border: Border.all(
// // //                   color:
// // //                       vm.adsRemaining > 0 &&
// // //                           (vm.canWatchAd || vm.canRetryAdLoad) &&
// // //                           !vm.isWatchingAd
// // //                       ? AppColors.primaryYellow.withOpacity(0.5)
// // //                       : AppColors.textSecondary.withOpacity(0.15),
// // //                 ),
// // //               ),
// // //               child: vm.isWatchingAd || vm.isRewardedAdLoading
// // //                   ? const SizedBox(
// // //                       width: 16,
// // //                       height: 16,
// // //                       child: CircularProgressIndicator(
// // //                         color: AppColors.black,
// // //                         strokeWidth: 2,
// // //                       ),
// // //                     )
// // //                   : Text(
// // //                       _adButtonLabel(vm),
// // //                       style: TextStyle(
// // //                         fontSize: 12,
// // //                         fontWeight: FontWeight.w700,
// // //                         color:
// // //                             vm.adsRemaining > 0 &&
// // //                                 (vm.canWatchAd || vm.canRetryAdLoad) &&
// // //                                 !vm.isWatchingAd
// // //                             ? AppColors.black
// // //                             : AppColors.textSecondary,
// // //                       ),
// // //                     ),
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }

// // //   // ── CONTROLS CARD ─────────────────────────────────────────────────────────────

// // //   Widget _controlsCard(MiningViewModel vm) {
// // //     return Container(
// // //       padding: const EdgeInsets.all(20),
// // //       decoration: BoxDecoration(
// // //         color: AppColors.surface2,
// // //         borderRadius: BorderRadius.circular(20),
// // //         border: Border.all(color: AppColors.textSecondary.withOpacity(0.12)),
// // //       ),
// // //       child: Column(
// // //         crossAxisAlignment: CrossAxisAlignment.start,
// // //         children: [
// // //           Row(
// // //             children: [
// // //               Container(
// // //                 width: 4,
// // //                 height: 18,
// // //                 decoration: BoxDecoration(
// // //                   color: AppColors.primaryYellow,
// // //                   borderRadius: BorderRadius.circular(2),
// // //                 ),
// // //               ),
// // //               const SizedBox(width: 8),
// // //               const Text(
// // //                 'Mining Controls',
// // //                 style: TextStyle(
// // //                   fontSize: 15,
// // //                   fontWeight: FontWeight.w700,
// // //                   color: AppColors.textPrimary,
// // //                   letterSpacing: 0.3,
// // //                 ),
// // //               ),
// // //             ],
// // //           ),
// // //           const SizedBox(height: 16),
// // //           Row(
// // //             children: [
// // //               Expanded(
// // //                 flex: 2,
// // //                 child: _controlButton(
// // //                   label: 'Start Mining',
// // //                   icon: Icons.play_arrow_rounded,
// // //                   onTap: vm.isLoading ? null : vm.startOrResumeMining,
// // //                   isPrimary: true,
// // //                   isLoading: vm.isLoading,
// // //                 ),
// // //               ),
// // //               const SizedBox(width: 10),
// // //               Expanded(
// // //                 child: _controlButton(
// // //                   label: 'Status',
// // //                   icon: Icons.refresh_rounded,
// // //                   onTap: vm.isLoading ? null : vm.refreshStatus,
// // //                   isLoading: vm.isLoading,
// // //                 ),
// // //               ),
// // //               const SizedBox(width: 10),
// // //               Expanded(
// // //                 child: _controlButton(
// // //                   label: 'Stop',
// // //                   icon: Icons.stop_rounded,
// // //                   onTap: vm.isLoading ? null : vm.stopMining,
// // //                   isDanger: true,
// // //                   isLoading: vm.isLoading,
// // //                 ),
// // //               ),
// // //             ],
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }

// // //   Widget _controlButton({
// // //     required String label,
// // //     required IconData icon,
// // //     VoidCallback? onTap,
// // //     bool isPrimary = false,
// // //     bool isDanger = false,
// // //     bool isLoading = false,
// // //   }) {
// // //     final Color accent = isPrimary
// // //         ? AppColors.primaryYellow
// // //         : isDanger
// // //         ? AppColors.error
// // //         : AppColors.textSecondary;

// // //     return GestureDetector(
// // //       onTap: onTap,
// // //       child: AnimatedContainer(
// // //         duration: const Duration(milliseconds: 200),
// // //         padding: const EdgeInsets.symmetric(vertical: 14),
// // //         decoration: BoxDecoration(
// // //           gradient: isPrimary && onTap != null
// // //               ? const LinearGradient(
// // //                   colors: [AppColors.primaryYellow, AppColors.lightYellow],
// // //                 )
// // //               : null,
// // //           color: isPrimary && onTap != null
// // //               ? null
// // //               : accent.withOpacity(onTap != null ? 0.1 : 0.04),
// // //           borderRadius: BorderRadius.circular(14),
// // //           border: Border.all(
// // //             color: accent.withOpacity(onTap != null ? 0.35 : 0.1),
// // //             width: isPrimary ? 0 : 1,
// // //           ),
// // //         ),
// // //         child: Column(
// // //           mainAxisSize: MainAxisSize.min,
// // //           children: [
// // //             isLoading && isPrimary
// // //                 ? SizedBox(
// // //                     width: 18,
// // //                     height: 18,
// // //                     child: CircularProgressIndicator(
// // //                       color: isPrimary ? AppColors.black : accent,
// // //                       strokeWidth: 2,
// // //                     ),
// // //                   )
// // //                 : Icon(
// // //                     icon,
// // //                     size: 20,
// // //                     color: isPrimary && onTap != null
// // //                         ? AppColors.black
// // //                         : onTap != null
// // //                         ? accent
// // //                         : accent.withOpacity(0.35),
// // //                   ),
// // //             const SizedBox(height: 4),
// // //             Text(
// // //               label,
// // //               style: TextStyle(
// // //                 fontSize: 11,
// // //                 fontWeight: FontWeight.w700,
// // //                 color: isPrimary && onTap != null
// // //                     ? AppColors.black
// // //                     : onTap != null
// // //                     ? accent
// // //                     : accent.withOpacity(0.35),
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //       ),
// // //     );
// // //   }

// // //   // ── STATUS BANNERS ────────────────────────────────────────────────────────────

// // //   Widget _statusBanner({required String message, required bool isSuccess}) {
// // //     final color = isSuccess ? AppColors.success : AppColors.error;
// // //     final icon = isSuccess ? Icons.check_circle_outline : Icons.error_outline;

// // //     return Container(
// // //       padding: const EdgeInsets.all(14),
// // //       decoration: BoxDecoration(
// // //         color: color.withOpacity(0.08),
// // //         borderRadius: BorderRadius.circular(14),
// // //         border: Border.all(color: color.withOpacity(0.25)),
// // //       ),
// // //       child: Row(
// // //         children: [
// // //           Icon(icon, color: color, size: 18),
// // //           const SizedBox(width: 10),
// // //           Expanded(
// // //             child: Text(
// // //               message,
// // //               style: TextStyle(
// // //                 fontSize: 13,
// // //                 color: color,
// // //                 fontWeight: FontWeight.w600,
// // //               ),
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }

// // //   // ── HELPERS (unchanged logic) ─────────────────────────────────────────────────

// // //   String _adButtonLabel(MiningViewModel vm) {
// // //     if (vm.adsRemaining <= 0) return 'Done';
// // //     if (vm.isRewardedAdReady) return 'Watch';
// // //     if (vm.canRetryAdLoad) return 'Retry';
// // //     return 'Loading';
// // //   }

// // //   Widget _miningRingCard(MiningViewModel vm) {
// // //     return Container(
// // //       padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
// // //       decoration: BoxDecoration(
// // //         gradient: const LinearGradient(
// // //           begin: Alignment.topLeft,
// // //           end: Alignment.bottomRight,
// // //           colors: [
// // //             AppColors.primaryYellow,
// // //             AppColors.lightYellow,
// // //             AppColors.primaryYellow,
// // //           ],
// // //         ),
// // //         borderRadius: BorderRadius.circular(28),
// // //         boxShadow: [
// // //           BoxShadow(
// // //             color: AppColors.primaryYellow.withOpacity(0.3),
// // //             blurRadius: 24,
// // //             offset: const Offset(0, 10),
// // //           ),
// // //         ],
// // //       ),
// // //       child: Column(
// // //         children: [
// // //           // ── STATUS BADGE ─────────────────────────────────────────
// // //           Container(
// // //             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
// // //             decoration: BoxDecoration(
// // //               color: AppColors.black.withOpacity(0.18),
// // //               borderRadius: BorderRadius.circular(20),
// // //             ),
// // //             child: Row(
// // //               mainAxisSize: MainAxisSize.min,
// // //               children: [
// // //                 Icon(
// // //                   vm.boostActive ? Icons.bolt : Icons.memory,
// // //                   color: AppColors.black,
// // //                   size: 14,
// // //                 ),
// // //                 const SizedBox(width: 6),
// // //                 Text(
// // //                   vm.boostActive ? 'BOOST ACTIVE' : 'MINING IN PROGRESS',
// // //                   style: const TextStyle(
// // //                     fontSize: 11,
// // //                     fontWeight: FontWeight.w800,
// // //                     color: AppColors.black,
// // //                     letterSpacing: 1.5,
// // //                   ),
// // //                 ),
// // //               ],
// // //             ),
// // //           ),

// // //           const SizedBox(height: 32),

// // //           // ── RING — NO pulse scale, just opacity breathe ──────────
// // //           AnimatedBuilder(
// // //             animation: _pulseAnimation,
// // //             builder: (_, __) {
// // //               return SizedBox(
// // //                 height: 190,
// // //                 width: 190,
// // //                 child: Stack(
// // //                   alignment: Alignment.center,
// // //                   children: [
// // //                     // Track ring (dark translucent)
// // //                     SizedBox(
// // //                       width: 190,
// // //                       height: 190,
// // //                       child: CircularProgressIndicator(
// // //                         value: 1.0,
// // //                         strokeWidth: 14,
// // //                         valueColor: AlwaysStoppedAnimation<Color>(
// // //                           AppColors.black.withOpacity(0.12),
// // //                         ),
// // //                         strokeCap: StrokeCap.round,
// // //                       ),
// // //                     ),
// // //                     // Progress ring (dark solid)
// // //                     SizedBox(
// // //                       width: 190,
// // //                       height: 190,
// // //                       child: CircularProgressIndicator(
// // //                         value: vm.progress,
// // //                         strokeWidth: 14,
// // //                         backgroundColor: Colors.transparent,
// // //                         valueColor: AlwaysStoppedAnimation<Color>(
// // //                           Color.lerp(
// // //                             AppColors.black.withOpacity(0.55),
// // //                             AppColors.black.withOpacity(0.85),
// // //                             _pulseAnimation.value,
// // //                           )!,
// // //                         ),
// // //                         strokeCap: StrokeCap.round,
// // //                       ),
// // //                     ),
// // //                     // Center text
// // //                     Column(
// // //                       mainAxisAlignment: MainAxisAlignment.center,
// // //                       children: [
// // //                         Text(
// // //                           '${(vm.progress * 100).toStringAsFixed(1)}%',
// // //                           style: const TextStyle(
// // //                             fontSize: 38,
// // //                             fontWeight: FontWeight.w900,
// // //                             color: AppColors.black,
// // //                             height: 1.0,
// // //                           ),
// // //                         ),
// // //                         const SizedBox(height: 4),
// // //                         Text(
// // //                           'complete',
// // //                           style: TextStyle(
// // //                             fontSize: 13,
// // //                             fontWeight: FontWeight.w600,
// // //                             color: AppColors.black.withOpacity(0.55),
// // //                           ),
// // //                         ),
// // //                       ],
// // //                     ),
// // //                   ],
// // //                 ),
// // //               );
// // //             },
// // //           ),

// // //           const SizedBox(height: 28),

// // //           // ── BOTTOM STATS ROW ──────────────────────────────────────
// // //           IntrinsicHeight(
// // //             child: Row(
// // //               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// // //               children: [
// // //                 _heroStat(
// // //                   Icons.timer_outlined,
// // //                   'Time Left',
// // //                   vm.formatDuration(),
// // //                 ),
// // //                 VerticalDivider(
// // //                   color: AppColors.black.withOpacity(0.15),
// // //                   thickness: 1,
// // //                   width: 1,
// // //                 ),
// // //                 _heroStat(
// // //                   Icons.diamond_outlined,
// // //                   'Mined',
// // //                   '${vm.minedAmount.toStringAsFixed(4)} coins',
// // //                 ),
// // //               ],
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }

// // //   Widget _heroStat(IconData icon, String label, String value) {
// // //     return Expanded(
// // //       child: Column(
// // //         children: [
// // //           Icon(icon, color: AppColors.black.withOpacity(0.5), size: 18),
// // //           const SizedBox(height: 5),
// // //           Text(
// // //             label,
// // //             style: TextStyle(
// // //               fontSize: 12,
// // //               fontWeight: FontWeight.w600,
// // //               color: AppColors.black.withOpacity(0.55),
// // //             ),
// // //           ),
// // //           const SizedBox(height: 3),
// // //           Text(
// // //             value,
// // //             style: const TextStyle(
// // //               fontSize: 15,
// // //               fontWeight: FontWeight.w800,
// // //               color: AppColors.black,
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }
// // import 'package:apex_investment_project/core/theme/appcolors.dart';
// // import 'package:apex_investment_project/Ui/screen/Bottom_nav_bar_Screen.dart';
// // import 'package:apex_investment_project/viewmodels/mining_view_model.dart';
// // import 'package:flutter/material.dart';
// // import 'package:provider/provider.dart';

// // class MiningScreen extends StatefulWidget {
// //   const MiningScreen({super.key});

// //   @override
// //   State<MiningScreen> createState() => _MiningScreenState();
// // }

// // class _MiningScreenState extends State<MiningScreen>
// //     with WidgetsBindingObserver, SingleTickerProviderStateMixin {
// //   late AnimationController _pulseController;
// //   late Animation<double> _pulseAnimation;

// //   @override
// //   void initState() {
// //     super.initState();
// //     WidgetsBinding.instance.addObserver(this);
// //     WidgetsBinding.instance.addPostFrameCallback((_) {
// //       context.read<MiningViewModel>().onScreenVisible();
// //     });

// //     _pulseController = AnimationController(
// //       vsync: this,
// //       duration: const Duration(seconds: 2),
// //     )..repeat(reverse: true);

// //     _pulseAnimation = Tween<double>(begin: 0.85, end: 1.0).animate(
// //       CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
// //     );
// //   }

// //   @override
// //   void didChangeAppLifecycleState(AppLifecycleState state) {
// //     context.read<MiningViewModel>().onAppLifecycleChanged(state);
// //   }

// //   @override
// //   void dispose() {
// //     WidgetsBinding.instance.removeObserver(this);
// //     _pulseController.dispose();
// //     context.read<MiningViewModel>().onScreenHidden();
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Consumer<MiningViewModel>(
// //       builder: (context, vm, _) {
// //         return WillPopScope(
// //           onWillPop: () async {
// //             vm.onScreenHidden();
// //             if (Navigator.of(context).canPop()) {
// //               Navigator.of(context).pop();
// //             } else {
// //               Navigator.of(context).pushAndRemoveUntil(
// //                 MaterialPageRoute(
// //                   builder: (_) => const BottomNav(initialIndex: 0),
// //                 ),
// //                 (route) => false,
// //               );
// //             }
// //             return false;
// //           },
// //           child: Scaffold(
// //             backgroundColor: AppColors.backgroundDark,
// //             body: RefreshIndicator(
// //               color: AppColors.primaryYellow,
// //               backgroundColor: AppColors.surface2,
// //               onRefresh: () async {
// //                 await vm.fetchConfig(silent: true);
// //                 await vm.refreshStatus();
// //               },
// //               child: ListView(
// //                 padding: const EdgeInsets.fromLTRB(16, 56, 16, 32),
// //                 children: [
// //                   _screenHeader(),
// //                   const SizedBox(height: 24),
// //                   _miningRingCard(vm),
// //                   const SizedBox(height: 16),
// //                   _statsRow(vm),
// //                   const SizedBox(height: 16),
// //                   _adBoostCard(vm),
// //                   const SizedBox(height: 16),
// //                   _controlsCard(vm),
// //                   if (vm.errorMessage != null &&
// //                       vm.errorMessage!.isNotEmpty) ...[
// //                     const SizedBox(height: 12),
// //                     _statusBanner(message: vm.errorMessage!, isSuccess: false),
// //                   ],
// //                   if (vm.lastMinedAt != null) ...[
// //                     const SizedBox(height: 12),
// //                     _statusBanner(
// //                       message:
// //                           '1 Apex Coin mined successfully. New cycle started.',
// //                       isSuccess: true,
// //                     ),
// //                   ],
// //                   const SizedBox(height: 100),
// //                 ],
// //               ),
// //             ),
// //           ),
// //         );
// //       },
// //     );
// //   }

// //   // ── SCREEN HEADER ──────────────────────────────────────────────────────────

// //   Widget _screenHeader() {
// //     return Row(
// //       children: [
// //         Container(
// //           width: 4,
// //           height: 24,
// //           decoration: BoxDecoration(
// //             color: AppColors.primaryYellow,
// //             borderRadius: BorderRadius.circular(2),
// //           ),
// //         ),
// //         const SizedBox(width: 10),
// //         const Text(
// //           'Apex Mining',
// //           style: TextStyle(
// //             fontSize: 22,
// //             fontWeight: FontWeight.w800,
// //             color: AppColors.textPrimary,
// //             letterSpacing: 0.5,
// //           ),
// //         ),
// //         const Spacer(),
// //         Container(
// //           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
// //           decoration: BoxDecoration(
// //             color: AppColors.primaryYellow.withOpacity(0.12),
// //             borderRadius: BorderRadius.circular(20),
// //             border: Border.all(color: AppColors.primaryYellow.withOpacity(0.3)),
// //           ),
// //           child: const Row(
// //             mainAxisSize: MainAxisSize.min,
// //             children: [
// //               Icon(Icons.circle, color: AppColors.primaryYellow, size: 8),
// //               SizedBox(width: 6),
// //               Text(
// //                 'LIVE',
// //                 style: TextStyle(
// //                   fontSize: 11,
// //                   fontWeight: FontWeight.w800,
// //                   color: AppColors.primaryYellow,
// //                   letterSpacing: 1.5,
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   // ── MINING RING HERO ───────────────────────────────────────────────────────

// //   Widget _miningRingCard(MiningViewModel vm) {
// //     return Container(
// //       padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
// //       decoration: BoxDecoration(
// //         gradient: const LinearGradient(
// //           begin: Alignment.topLeft,
// //           end: Alignment.bottomRight,
// //           colors: [
// //             AppColors.primaryYellow,
// //             AppColors.lightYellow,
// //             AppColors.primaryYellow,
// //           ],
// //         ),
// //         borderRadius: BorderRadius.circular(28),
// //         boxShadow: [
// //           BoxShadow(
// //             color: AppColors.primaryYellow.withOpacity(0.3),
// //             blurRadius: 24,
// //             offset: const Offset(0, 10),
// //           ),
// //         ],
// //       ),
// //       child: Column(
// //         children: [
// //           // Status badge
// //           Container(
// //             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
// //             decoration: BoxDecoration(
// //               color: AppColors.black.withOpacity(0.18),
// //               borderRadius: BorderRadius.circular(20),
// //             ),
// //             child: Row(
// //               mainAxisSize: MainAxisSize.min,
// //               children: [
// //                 Icon(
// //                   vm.boostActive ? Icons.bolt : Icons.memory,
// //                   color: AppColors.black,
// //                   size: 14,
// //                 ),
// //                 const SizedBox(width: 6),
// //                 Text(
// //                   vm.boostActive ? 'BOOST ACTIVE' : 'MINING IN PROGRESS',
// //                   style: const TextStyle(
// //                     fontSize: 11,
// //                     fontWeight: FontWeight.w800,
// //                     color: AppColors.black,
// //                     letterSpacing: 1.5,
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),

// //           const SizedBox(height: 32),

// //           // Animated progress ring
// //           AnimatedBuilder(
// //             animation: _pulseAnimation,
// //             builder: (_, __) {
// //               return SizedBox(
// //                 height: 190,
// //                 width: 190,
// //                 child: Stack(
// //                   alignment: Alignment.center,
// //                   children: [
// //                     // Track
// //                     SizedBox(
// //                       width: 190,
// //                       height: 190,
// //                       child: CircularProgressIndicator(
// //                         value: 1.0,
// //                         strokeWidth: 14,
// //                         valueColor: AlwaysStoppedAnimation<Color>(
// //                           AppColors.black.withOpacity(0.12),
// //                         ),
// //                         strokeCap: StrokeCap.round,
// //                       ),
// //                     ),
// //                     // Progress
// //                     SizedBox(
// //                       width: 190,
// //                       height: 190,
// //                       child: CircularProgressIndicator(
// //                         value: vm.progress,
// //                         strokeWidth: 14,
// //                         backgroundColor: Colors.transparent,
// //                         valueColor: AlwaysStoppedAnimation<Color>(
// //                           Color.lerp(
// //                             AppColors.black.withOpacity(0.55),
// //                             AppColors.black.withOpacity(0.85),
// //                             _pulseAnimation.value,
// //                           )!,
// //                         ),
// //                         strokeCap: StrokeCap.round,
// //                       ),
// //                     ),
// //                     // Center text
// //                     Column(
// //                       mainAxisAlignment: MainAxisAlignment.center,
// //                       children: [
// //                         Text(
// //                           '${(vm.progress * 100).toStringAsFixed(1)}%',
// //                           style: const TextStyle(
// //                             fontSize: 38,
// //                             fontWeight: FontWeight.w900,
// //                             color: AppColors.black,
// //                             height: 1.0,
// //                           ),
// //                         ),
// //                         const SizedBox(height: 4),
// //                         Text(
// //                           'complete',
// //                           style: TextStyle(
// //                             fontSize: 13,
// //                             fontWeight: FontWeight.w600,
// //                             color: AppColors.black.withOpacity(0.55),
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ],
// //                 ),
// //               );
// //             },
// //           ),

// //           const SizedBox(height: 28),

// //           // Bottom stats
// //           IntrinsicHeight(
// //             child: Row(
// //               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// //               children: [
// //                 _heroStat(
// //                   Icons.timer_outlined,
// //                   'Time Left',
// //                   vm.formatDuration(),
// //                 ),
// //                 VerticalDivider(
// //                   color: AppColors.black.withOpacity(0.15),
// //                   thickness: 1,
// //                   width: 1,
// //                 ),
// //                 _heroStat(
// //                   Icons.diamond_outlined,
// //                   'Mined',
// //                   '${vm.minedAmount.toStringAsFixed(4)} coins',
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _heroStat(IconData icon, String label, String value) {
// //     return Expanded(
// //       child: Column(
// //         children: [
// //           Icon(icon, color: AppColors.black.withOpacity(0.5), size: 18),
// //           const SizedBox(height: 5),
// //           Text(
// //             label,
// //             style: TextStyle(
// //               fontSize: 12,
// //               fontWeight: FontWeight.w600,
// //               color: AppColors.black.withOpacity(0.55),
// //             ),
// //           ),
// //           const SizedBox(height: 3),
// //           Text(
// //             value,
// //             style: const TextStyle(
// //               fontSize: 15,
// //               fontWeight: FontWeight.w800,
// //               color: AppColors.black,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   // ── STATS ROW ──────────────────────────────────────────────────────────────

// //   Widget _statsRow(MiningViewModel vm) {
// //     return Row(
// //       children: [
// //         Expanded(
// //           child: _miniStat(
// //             icon: Icons.play_circle_outline,
// //             label: 'Ads Left',
// //             value: '${vm.adsRemaining}/${vm.adsPerCycle}',
// //             accent: AppColors.primaryYellow,
// //           ),
// //         ),
// //         const SizedBox(width: 10),
// //         Expanded(
// //           child: _miniStat(
// //             icon: Icons.visibility_outlined,
// //             label: 'Watched',
// //             value: '${vm.adsWatched}',
// //             accent: AppColors.success,
// //           ),
// //         ),
// //         const SizedBox(width: 10),
// //         Expanded(
// //           child: _miniStat(
// //             icon: Icons.speed_outlined,
// //             label: 'Speed',
// //             value: '${vm.hoursPerToken.toStringAsFixed(0)}h',
// //             accent: AppColors.primaryYellow,
// //           ),
// //         ),
// //         const SizedBox(width: 10),
// //         Expanded(
// //           child: _miniStat(
// //             icon: Icons.info_outline,
// //             label: 'Status',
// //             value: vm.sessionStatus,
// //             accent: AppColors.textSecondary,
// //             smallText: true,
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   Widget _miniStat({
// //     required IconData icon,
// //     required String label,
// //     required String value,
// //     required Color accent,
// //     bool smallText = false,
// //   }) {
// //     return Container(
// //       padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
// //       decoration: BoxDecoration(
// //         color: AppColors.surface2,
// //         borderRadius: BorderRadius.circular(16),
// //         border: Border.all(color: accent.withOpacity(0.2), width: 1),
// //       ),
// //       child: Column(
// //         children: [
// //           Icon(icon, color: accent, size: 20),
// //           const SizedBox(height: 6),
// //           Text(
// //             value,
// //             maxLines: 1,
// //             overflow: TextOverflow.ellipsis,
// //             style: TextStyle(
// //               fontSize: smallText ? 10 : 13,
// //               fontWeight: FontWeight.w800,
// //               color: AppColors.textPrimary,
// //             ),
// //           ),
// //           const SizedBox(height: 2),
// //           Text(
// //             label,
// //             style: const TextStyle(
// //               fontSize: 10,
// //               color: AppColors.textSecondary,
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   // ── AD BOOST CARD ──────────────────────────────────────────────────────────

// //   Widget _adBoostCard(MiningViewModel vm) {
// //     final bool adActionAvailable =
// //         vm.adsRemaining > 0 && (vm.canWatchAd || vm.canRetryAdLoad);

// //     return Container(
// //       padding: const EdgeInsets.all(20),
// //       decoration: BoxDecoration(
// //         color: AppColors.surface2,
// //         borderRadius: BorderRadius.circular(20),
// //         border: Border.all(color: AppColors.success.withOpacity(0.2), width: 1),
// //       ),
// //       child: Row(
// //         children: [
// //           // Icon
// //           Container(
// //             width: 52,
// //             height: 52,
// //             decoration: BoxDecoration(
// //               color: AppColors.success.withOpacity(0.1),
// //               borderRadius: BorderRadius.circular(14),
// //               border: Border.all(color: AppColors.success.withOpacity(0.25)),
// //             ),
// //             child: const Icon(Icons.bolt, color: AppColors.success, size: 28),
// //           ),
// //           const SizedBox(width: 16),
// //           // Text + progress bar
// //           Expanded(
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 const Text(
// //                   'Watch Ad — Boost Mining',
// //                   style: TextStyle(
// //                     fontSize: 14,
// //                     fontWeight: FontWeight.w700,
// //                     color: AppColors.textPrimary,
// //                   ),
// //                 ),
// //                 const SizedBox(height: 4),
// //                 Text(
// //                   vm.adsRemaining > 0
// //                       ? '${vm.adsRemaining} boost${vm.adsRemaining == 1 ? '' : 's'} remaining this cycle'
// //                       : 'All boosts used for this cycle',
// //                   style: const TextStyle(
// //                     fontSize: 12,
// //                     color: AppColors.textSecondary,
// //                   ),
// //                 ),
// //                 const SizedBox(height: 8),
// //                 ClipRRect(
// //                   borderRadius: BorderRadius.circular(4),
// //                   child: LinearProgressIndicator(
// //                     value: vm.adsPerCycle > 0
// //                         ? vm.adsWatched / vm.adsPerCycle
// //                         : 0,
// //                     minHeight: 5,
// //                     backgroundColor: AppColors.textSecondary.withOpacity(0.12),
// //                     valueColor: const AlwaysStoppedAnimation<Color>(
// //                       AppColors.success,
// //                     ),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //           const SizedBox(width: 14),
// //           // Watch / Retry / Done button
// //           GestureDetector(
// //             onTap: vm.canWatchAd
// //                 ? vm.watchRewardedAd
// //                 : vm.canRetryAdLoad
// //                 ? () => vm.loadRewardedAd(resetAttempts: true)
// //                 : null,
// //             child: Container(
// //               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
// //               decoration: BoxDecoration(
// //                 gradient: adActionAvailable && !vm.isWatchingAd
// //                     ? const LinearGradient(
// //                         colors: [
// //                           AppColors.primaryYellow,
// //                           AppColors.lightYellow,
// //                         ],
// //                       )
// //                     : null,
// //                 color: !adActionAvailable || vm.isWatchingAd
// //                     ? AppColors.textSecondary.withOpacity(0.1)
// //                     : null,
// //                 borderRadius: BorderRadius.circular(12),
// //                 border: Border.all(
// //                   color: adActionAvailable && !vm.isWatchingAd
// //                       ? AppColors.primaryYellow.withOpacity(0.5)
// //                       : AppColors.textSecondary.withOpacity(0.15),
// //                 ),
// //               ),
// //               child: vm.isWatchingAd || vm.isRewardedAdLoading
// //                   ? const SizedBox(
// //                       width: 16,
// //                       height: 16,
// //                       child: CircularProgressIndicator(
// //                         color: AppColors.black,
// //                         strokeWidth: 2,
// //                       ),
// //                     )
// //                   : Text(
// //                       _adButtonLabel(vm),
// //                       style: TextStyle(
// //                         fontSize: 12,
// //                         fontWeight: FontWeight.w700,
// //                         color: adActionAvailable && !vm.isWatchingAd
// //                             ? AppColors.black
// //                             : AppColors.textSecondary,
// //                       ),
// //                     ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   // ── CONTROLS CARD ──────────────────────────────────────────────────────────

// //   Widget _controlsCard(MiningViewModel vm) {
// //     return Container(
// //       padding: const EdgeInsets.all(20),
// //       decoration: BoxDecoration(
// //         color: AppColors.surface2,
// //         borderRadius: BorderRadius.circular(20),
// //         border: Border.all(color: AppColors.textSecondary.withOpacity(0.12)),
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Row(
// //             children: [
// //               Container(
// //                 width: 4,
// //                 height: 18,
// //                 decoration: BoxDecoration(
// //                   color: AppColors.primaryYellow,
// //                   borderRadius: BorderRadius.circular(2),
// //                 ),
// //               ),
// //               const SizedBox(width: 8),
// //               const Text(
// //                 'Mining Controls',
// //                 style: TextStyle(
// //                   fontSize: 15,
// //                   fontWeight: FontWeight.w700,
// //                   color: AppColors.textPrimary,
// //                   letterSpacing: 0.3,
// //                 ),
// //               ),
// //             ],
// //           ),
// //           const SizedBox(height: 16),
// //           Row(
// //             children: [
// //               Expanded(
// //                 flex: 2,
// //                 child: _controlButton(
// //                   label: 'Start Mining',
// //                   icon: Icons.play_arrow_rounded,
// //                   onTap: vm.isLoading ? null : vm.startOrResumeMining,
// //                   isPrimary: true,
// //                   isLoading: vm.isLoading,
// //                 ),
// //               ),
// //               const SizedBox(width: 10),
// //               Expanded(
// //                 child: _controlButton(
// //                   label: 'Status',
// //                   icon: Icons.refresh_rounded,
// //                   onTap: vm.isLoading ? null : vm.refreshStatus,
// //                   isLoading: vm.isLoading,
// //                 ),
// //               ),
// //               const SizedBox(width: 10),
// //               Expanded(
// //                 child: _controlButton(
// //                   label: 'Stop',
// //                   icon: Icons.stop_rounded,
// //                   onTap: vm.isLoading ? null : vm.stopMining,
// //                   isDanger: true,
// //                   isLoading: vm.isLoading,
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _controlButton({
// //     required String label,
// //     required IconData icon,
// //     VoidCallback? onTap,
// //     bool isPrimary = false,
// //     bool isDanger = false,
// //     bool isLoading = false,
// //   }) {
// //     final Color accent = isPrimary
// //         ? AppColors.primaryYellow
// //         : isDanger
// //         ? AppColors.error
// //         : AppColors.textSecondary;

// //     return GestureDetector(
// //       onTap: onTap,
// //       child: AnimatedContainer(
// //         duration: const Duration(milliseconds: 200),
// //         padding: const EdgeInsets.symmetric(vertical: 14),
// //         decoration: BoxDecoration(
// //           gradient: isPrimary && onTap != null
// //               ? const LinearGradient(
// //                   colors: [AppColors.primaryYellow, AppColors.lightYellow],
// //                 )
// //               : null,
// //           color: isPrimary && onTap != null
// //               ? null
// //               : accent.withOpacity(onTap != null ? 0.1 : 0.04),
// //           borderRadius: BorderRadius.circular(14),
// //           border: Border.all(
// //             color: accent.withOpacity(onTap != null ? 0.35 : 0.1),
// //             width: isPrimary ? 0 : 1,
// //           ),
// //         ),
// //         child: Column(
// //           mainAxisSize: MainAxisSize.min,
// //           children: [
// //             isLoading && isPrimary
// //                 ? SizedBox(
// //                     width: 18,
// //                     height: 18,
// //                     child: CircularProgressIndicator(
// //                       color: isPrimary ? AppColors.black : accent,
// //                       strokeWidth: 2,
// //                     ),
// //                   )
// //                 : Icon(
// //                     icon,
// //                     size: 20,
// //                     color: isPrimary && onTap != null
// //                         ? AppColors.black
// //                         : onTap != null
// //                         ? accent
// //                         : accent.withOpacity(0.35),
// //                   ),
// //             const SizedBox(height: 4),
// //             Text(
// //               label,
// //               style: TextStyle(
// //                 fontSize: 11,
// //                 fontWeight: FontWeight.w700,
// //                 color: isPrimary && onTap != null
// //                     ? AppColors.black
// //                     : onTap != null
// //                     ? accent
// //                     : accent.withOpacity(0.35),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   // ── STATUS BANNERS ─────────────────────────────────────────────────────────

// //   Widget _statusBanner({required String message, required bool isSuccess}) {
// //     final color = isSuccess ? AppColors.success : AppColors.error;
// //     final icon = isSuccess ? Icons.check_circle_outline : Icons.error_outline;

// //     return Container(
// //       padding: const EdgeInsets.all(14),
// //       decoration: BoxDecoration(
// //         color: color.withOpacity(0.08),
// //         borderRadius: BorderRadius.circular(14),
// //         border: Border.all(color: color.withOpacity(0.25)),
// //       ),
// //       child: Row(
// //         children: [
// //           Icon(icon, color: color, size: 18),
// //           const SizedBox(width: 10),
// //           Expanded(
// //             child: Text(
// //               message,
// //               style: TextStyle(
// //                 fontSize: 13,
// //                 color: color,
// //                 fontWeight: FontWeight.w600,
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   // ── HELPERS ────────────────────────────────────────────────────────────────

// //   String _adButtonLabel(MiningViewModel vm) {
// //     if (vm.adsRemaining <= 0) return 'Done';
// //     if (vm.isRewardedAdReady) return 'Watch';
// //     if (vm.canRetryAdLoad) return 'Retry';
// //     return 'Loading';
// //   }
// // }
// import 'package:apex_investment_project/core/theme/appcolors.dart';
// import 'package:apex_investment_project/Ui/screen/Bottom_nav_bar_Screen.dart';
// import 'package:apex_investment_project/viewmodels/mining_view_model.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// class MiningScreen extends StatefulWidget {
//   const MiningScreen({super.key});

//   @override
//   State<MiningScreen> createState() => _MiningScreenState();
// }

// class _MiningScreenState extends State<MiningScreen>
//     with WidgetsBindingObserver, SingleTickerProviderStateMixin {
//   late AnimationController _pulseController;
//   late Animation<double> _pulseAnimation;

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addObserver(this);
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       // Only checks status — never auto-starts mining.
//       context.read<MiningViewModel>().onScreenVisible();
//     });

//     _pulseController = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 2),
//     )..repeat(reverse: true);

//     _pulseAnimation = Tween<double>(begin: 0.85, end: 1.0).animate(
//       CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
//     );
//   }

//   @override
//   void didChangeAppLifecycleState(AppLifecycleState state) {
//     context.read<MiningViewModel>().onAppLifecycleChanged(state);
//   }

//   @override
//   void dispose() {
//     WidgetsBinding.instance.removeObserver(this);
//     _pulseController.dispose();
//     context.read<MiningViewModel>().onScreenHidden();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<MiningViewModel>(
//       builder: (context, vm, _) {
//         return WillPopScope(
//           onWillPop: () async {
//             vm.onScreenHidden();
//             if (Navigator.of(context).canPop()) {
//               Navigator.of(context).pop();
//             } else {
//               Navigator.of(context).pushAndRemoveUntil(
//                 MaterialPageRoute(
//                   builder: (_) => const BottomNav(initialIndex: 0),
//                 ),
//                 (route) => false,
//               );
//             }
//             return false;
//           },
//           child: Scaffold(
//             backgroundColor: AppColors.backgroundDark,
//             body: RefreshIndicator(
//               color: AppColors.primaryYellow,
//               backgroundColor: AppColors.surface2,
//               onRefresh: () async {
//                 await vm.fetchConfig(silent: true);
//                 await vm.refreshStatus();
//               },
//               child: ListView(
//                 padding: const EdgeInsets.fromLTRB(16, 56, 16, 32),
//                 children: [
//                   _screenHeader(),
//                   const SizedBox(height: 24),
//                   _miningRingCard(vm),
//                   const SizedBox(height: 16),
//                   _statsRow(vm),
//                   const SizedBox(height: 16),
//                   _adBoostCard(vm),
//                   const SizedBox(height: 16),
//                   _controlsCard(vm),
//                   if (vm.errorMessage != null &&
//                       vm.errorMessage!.isNotEmpty) ...[
//                     const SizedBox(height: 12),
//                     _statusBanner(message: vm.errorMessage!, isSuccess: false),
//                   ],
//                   if (vm.lastMinedAt != null) ...[
//                     const SizedBox(height: 12),
//                     _statusBanner(
//                       message:
//                           '1 Apex Coin mined successfully. New cycle started.',
//                       isSuccess: true,
//                     ),
//                   ],
//                   const SizedBox(height: 100),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   // ── SCREEN HEADER ──────────────────────────────────────────────────────────

//   Widget _screenHeader() {
//     return Row(
//       children: [
//         Container(
//           width: 4,
//           height: 24,
//           decoration: BoxDecoration(
//             color: AppColors.primaryYellow,
//             borderRadius: BorderRadius.circular(2),
//           ),
//         ),
//         const SizedBox(width: 10),
//         const Text(
//           'Apex Mining',
//           style: TextStyle(
//             fontSize: 22,
//             fontWeight: FontWeight.w800,
//             color: AppColors.textPrimary,
//             letterSpacing: 0.5,
//           ),
//         ),
//         const Spacer(),
//         Container(
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//           decoration: BoxDecoration(
//             color: AppColors.primaryYellow.withOpacity(0.12),
//             borderRadius: BorderRadius.circular(20),
//             border: Border.all(color: AppColors.primaryYellow.withOpacity(0.3)),
//           ),
//           child: const Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Icon(Icons.circle, color: AppColors.primaryYellow, size: 8),
//               SizedBox(width: 6),
//               Text(
//                 'LIVE',
//                 style: TextStyle(
//                   fontSize: 11,
//                   fontWeight: FontWeight.w800,
//                   color: AppColors.primaryYellow,
//                   letterSpacing: 1.5,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   // ── MINING RING HERO ───────────────────────────────────────────────────────

//   Widget _miningRingCard(MiningViewModel vm) {
//     return Container(
//       padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [
//             AppColors.primaryYellow,
//             AppColors.lightYellow,
//             AppColors.primaryYellow,
//           ],
//         ),
//         borderRadius: BorderRadius.circular(28),
//         boxShadow: [
//           BoxShadow(
//             color: AppColors.primaryYellow.withOpacity(0.3),
//             blurRadius: 24,
//             offset: const Offset(0, 10),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           // Status badge
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//             decoration: BoxDecoration(
//               color: AppColors.black.withOpacity(0.18),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Icon(
//                   vm.boostActive
//                       ? Icons.bolt
//                       : vm.isMiningActive
//                       ? Icons.memory
//                       : Icons.pause_circle_outline,
//                   color: AppColors.black,
//                   size: 14,
//                 ),
//                 const SizedBox(width: 6),
//                 Text(
//                   vm.boostActive
//                       ? 'BOOST ACTIVE'
//                       : vm.isMiningActive
//                       ? 'MINING IN PROGRESS'
//                       : 'MINING STOPPED',
//                   style: const TextStyle(
//                     fontSize: 11,
//                     fontWeight: FontWeight.w800,
//                     color: AppColors.black,
//                     letterSpacing: 1.5,
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           const SizedBox(height: 32),

//           // Animated progress ring
//           AnimatedBuilder(
//             animation: _pulseAnimation,
//             builder: (_, __) {
//               return SizedBox(
//                 height: 190,
//                 width: 190,
//                 child: Stack(
//                   alignment: Alignment.center,
//                   children: [
//                     // Track
//                     SizedBox(
//                       width: 190,
//                       height: 190,
//                       child: CircularProgressIndicator(
//                         value: 1.0,
//                         strokeWidth: 14,
//                         valueColor: AlwaysStoppedAnimation<Color>(
//                           AppColors.black.withOpacity(0.12),
//                         ),
//                         strokeCap: StrokeCap.round,
//                       ),
//                     ),
//                     // Progress
//                     SizedBox(
//                       width: 190,
//                       height: 190,
//                       child: CircularProgressIndicator(
//                         value: vm.progress,
//                         strokeWidth: 14,
//                         backgroundColor: Colors.transparent,
//                         valueColor: AlwaysStoppedAnimation<Color>(
//                           Color.lerp(
//                             AppColors.black.withOpacity(0.55),
//                             AppColors.black.withOpacity(0.85),
//                             _pulseAnimation.value,
//                           )!,
//                         ),
//                         strokeCap: StrokeCap.round,
//                       ),
//                     ),
//                     // Center text
//                     Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Text(
//                           '${(vm.progress * 100).toStringAsFixed(1)}%',
//                           style: const TextStyle(
//                             fontSize: 38,
//                             fontWeight: FontWeight.w900,
//                             color: AppColors.black,
//                             height: 1.0,
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         Text(
//                           'complete',
//                           style: TextStyle(
//                             fontSize: 13,
//                             fontWeight: FontWeight.w600,
//                             color: AppColors.black.withOpacity(0.55),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               );
//             },
//           ),

//           const SizedBox(height: 28),

//           // Bottom stats
//           IntrinsicHeight(
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 _heroStat(
//                   Icons.timer_outlined,
//                   'Time Left',
//                   vm.formatDuration(),
//                 ),
//                 VerticalDivider(
//                   color: AppColors.black.withOpacity(0.15),
//                   thickness: 1,
//                   width: 1,
//                 ),
//                 _heroStat(
//                   Icons.diamond_outlined,
//                   'Mined',
//                   '${vm.minedAmount.toStringAsFixed(4)} coins',
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _heroStat(IconData icon, String label, String value) {
//     return Expanded(
//       child: Column(
//         children: [
//           Icon(icon, color: AppColors.black.withOpacity(0.5), size: 18),
//           const SizedBox(height: 5),
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.w600,
//               color: AppColors.black.withOpacity(0.55),
//             ),
//           ),
//           const SizedBox(height: 3),
//           Text(
//             value,
//             style: const TextStyle(
//               fontSize: 15,
//               fontWeight: FontWeight.w800,
//               color: AppColors.black,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── STATS ROW ──────────────────────────────────────────────────────────────

//   Widget _statsRow(MiningViewModel vm) {
//     return Row(
//       children: [
//         Expanded(
//           child: _miniStat(
//             icon: Icons.play_circle_outline,
//             label: 'Ads Left',
//             value: '${vm.adsRemaining}/${vm.adsPerCycle}',
//             accent: AppColors.primaryYellow,
//           ),
//         ),
//         const SizedBox(width: 10),
//         Expanded(
//           child: _miniStat(
//             icon: Icons.visibility_outlined,
//             label: 'Watched',
//             value: '${vm.adsWatched}',
//             accent: AppColors.success,
//           ),
//         ),
//         const SizedBox(width: 10),
//         Expanded(
//           child: _miniStat(
//             icon: Icons.speed_outlined,
//             label: 'Speed',
//             value: '${vm.hoursPerToken.toStringAsFixed(0)}h',
//             accent: AppColors.primaryYellow,
//           ),
//         ),
//         const SizedBox(width: 10),
//         Expanded(
//           child: _miniStat(
//             icon: Icons.info_outline,
//             label: 'Status',
//             value: vm.sessionStatus,
//             accent: AppColors.textSecondary,
//             smallText: true,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _miniStat({
//     required IconData icon,
//     required String label,
//     required String value,
//     required Color accent,
//     bool smallText = false,
//   }) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
//       decoration: BoxDecoration(
//         color: AppColors.surface2,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: accent.withOpacity(0.2), width: 1),
//       ),
//       child: Column(
//         children: [
//           Icon(icon, color: accent, size: 20),
//           const SizedBox(height: 6),
//           Text(
//             value,
//             maxLines: 1,
//             overflow: TextOverflow.ellipsis,
//             style: TextStyle(
//               fontSize: smallText ? 10 : 13,
//               fontWeight: FontWeight.w800,
//               color: AppColors.textPrimary,
//             ),
//           ),
//           const SizedBox(height: 2),
//           Text(
//             label,
//             style: const TextStyle(
//               fontSize: 10,
//               color: AppColors.textSecondary,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── AD BOOST CARD ──────────────────────────────────────────────────────────

//   Widget _adBoostCard(MiningViewModel vm) {
//     final bool adActionAvailable =
//         vm.adsRemaining > 0 && (vm.canWatchAd || vm.canRetryAdLoad);

//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: AppColors.surface2,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: AppColors.success.withOpacity(0.2), width: 1),
//       ),
//       child: Row(
//         children: [
//           // Icon
//           Container(
//             width: 52,
//             height: 52,
//             decoration: BoxDecoration(
//               color: AppColors.success.withOpacity(0.1),
//               borderRadius: BorderRadius.circular(14),
//               border: Border.all(color: AppColors.success.withOpacity(0.25)),
//             ),
//             child: const Icon(Icons.bolt, color: AppColors.success, size: 28),
//           ),
//           const SizedBox(width: 16),
//           // Text + progress bar
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Text(
//                   'Watch Ad — Boost Mining',
//                   style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w700,
//                     color: AppColors.textPrimary,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   vm.adsRemaining > 0
//                       ? '${vm.adsRemaining} boost${vm.adsRemaining == 1 ? '' : 's'} remaining this cycle'
//                       : 'All boosts used for this cycle',
//                   style: const TextStyle(
//                     fontSize: 12,
//                     color: AppColors.textSecondary,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 ClipRRect(
//                   borderRadius: BorderRadius.circular(4),
//                   child: LinearProgressIndicator(
//                     value: vm.adsPerCycle > 0
//                         ? vm.adsWatched / vm.adsPerCycle
//                         : 0,
//                     minHeight: 5,
//                     backgroundColor: AppColors.textSecondary.withOpacity(0.12),
//                     valueColor: const AlwaysStoppedAnimation<Color>(
//                       AppColors.success,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(width: 14),
//           // Watch / Retry / Done button
//           GestureDetector(
//             onTap: vm.canWatchAd
//                 ? vm.watchRewardedAd
//                 : vm.canRetryAdLoad
//                 ? () => vm.loadRewardedAd(resetAttempts: true)
//                 : null,
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//               decoration: BoxDecoration(
//                 gradient: adActionAvailable && !vm.isWatchingAd
//                     ? const LinearGradient(
//                         colors: [
//                           AppColors.primaryYellow,
//                           AppColors.lightYellow,
//                         ],
//                       )
//                     : null,
//                 color: !adActionAvailable || vm.isWatchingAd
//                     ? AppColors.textSecondary.withOpacity(0.1)
//                     : null,
//                 borderRadius: BorderRadius.circular(12),
//                 border: Border.all(
//                   color: adActionAvailable && !vm.isWatchingAd
//                       ? AppColors.primaryYellow.withOpacity(0.5)
//                       : AppColors.textSecondary.withOpacity(0.15),
//                 ),
//               ),
//               child: vm.isWatchingAd || vm.isRewardedAdLoading
//                   ? const SizedBox(
//                       width: 16,
//                       height: 16,
//                       child: CircularProgressIndicator(
//                         color: AppColors.black,
//                         strokeWidth: 2,
//                       ),
//                     )
//                   : Text(
//                       _adButtonLabel(vm),
//                       style: TextStyle(
//                         fontSize: 12,
//                         fontWeight: FontWeight.w700,
//                         color: adActionAvailable && !vm.isWatchingAd
//                             ? AppColors.black
//                             : AppColors.textSecondary,
//                       ),
//                     ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── CONTROLS CARD ──────────────────────────────────────────────────────────

//   Widget _controlsCard(MiningViewModel vm) {
//     final bool miningActive = vm.isMiningActive;

//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: AppColors.surface2,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: AppColors.textSecondary.withOpacity(0.12)),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Container(
//                 width: 4,
//                 height: 18,
//                 decoration: BoxDecoration(
//                   color: AppColors.primaryYellow,
//                   borderRadius: BorderRadius.circular(2),
//                 ),
//               ),
//               const SizedBox(width: 8),
//               const Text(
//                 'Mining Controls',
//                 style: TextStyle(
//                   fontSize: 15,
//                   fontWeight: FontWeight.w700,
//                   color: AppColors.textPrimary,
//                   letterSpacing: 0.3,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 16),
//           Row(
//             children: [
//               Expanded(
//                 flex: 2,
//                 child: _controlButton(
//                   // Active: green "Mining Active" (disabled tap)
//                   // Idle:   yellow "Start Mining" (tappable)
//                   label: miningActive ? 'Mining Active' : 'Start Mining',
//                   icon: miningActive
//                       ? Icons.check_circle_rounded
//                       : Icons.play_arrow_rounded,
//                   onTap: vm.isLoading || miningActive
//                       ? null
//                       : vm.startOrResumeMining,
//                   isPrimary: true,
//                   isActive: miningActive,
//                   isLoading: vm.isLoading && !miningActive,
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Expanded(
//                 child: _controlButton(
//                   label: 'Status',
//                   icon: Icons.refresh_rounded,
//                   onTap: vm.isLoading ? null : vm.refreshStatus,
//                   isLoading: vm.isLoading,
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Expanded(
//                 child: _controlButton(
//                   label: 'Stop',
//                   icon: Icons.stop_rounded,
//                   // Stop only tappable when mining is actually active
//                   onTap: vm.isLoading || !miningActive ? null : vm.stopMining,
//                   isDanger: true,
//                   isLoading: vm.isLoading,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _controlButton({
//     required String label,
//     required IconData icon,
//     VoidCallback? onTap,
//     bool isPrimary = false,
//     bool isDanger = false,
//     bool isActive = false, // true = green "Mining Active" state
//     bool isLoading = false,
//   }) {
//     // Colour priority: active (green) > primary (yellow) > danger (red) > secondary
//     final Color accent = isActive
//         ? AppColors.success
//         : isPrimary
//         ? AppColors.primaryYellow
//         : isDanger
//         ? AppColors.error
//         : AppColors.textSecondary;

//     // Only use gradient for the yellow start button (not green active state)
//     final bool useGradient = isPrimary && !isActive && onTap != null;

//     return GestureDetector(
//       onTap: onTap,
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 300),
//         padding: const EdgeInsets.symmetric(vertical: 14),
//         decoration: BoxDecoration(
//           gradient: useGradient
//               ? const LinearGradient(
//                   colors: [AppColors.primaryYellow, AppColors.lightYellow],
//                 )
//               : null,
//           color: useGradient
//               ? null
//               : isActive
//               ? AppColors.success.withOpacity(0.15)
//               : accent.withOpacity(onTap != null ? 0.1 : 0.04),
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(
//             color: accent.withOpacity(onTap != null ? 0.45 : 0.15),
//             width: useGradient ? 0 : 1,
//           ),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             isLoading && isPrimary && !isActive
//                 ? const SizedBox(
//                     width: 18,
//                     height: 18,
//                     child: CircularProgressIndicator(
//                       color: AppColors.black,
//                       strokeWidth: 2,
//                     ),
//                   )
//                 : Icon(
//                     icon,
//                     size: 20,
//                     color: useGradient
//                         ? AppColors.black
//                         : onTap != null
//                         ? accent
//                         : accent.withOpacity(0.35),
//                   ),
//             const SizedBox(height: 4),
//             Text(
//               label,
//               style: TextStyle(
//                 fontSize: 11,
//                 fontWeight: FontWeight.w700,
//                 color: useGradient
//                     ? AppColors.black
//                     : onTap != null
//                     ? accent
//                     : accent.withOpacity(0.35),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ── STATUS BANNERS ─────────────────────────────────────────────────────────

//   Widget _statusBanner({required String message, required bool isSuccess}) {
//     final color = isSuccess ? AppColors.success : AppColors.error;
//     final icon = isSuccess ? Icons.check_circle_outline : Icons.error_outline;

//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.08),
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: color.withOpacity(0.25)),
//       ),
//       child: Row(
//         children: [
//           Icon(icon, color: color, size: 18),
//           const SizedBox(width: 10),
//           Expanded(
//             child: Text(
//               message,
//               style: TextStyle(
//                 fontSize: 13,
//                 color: color,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── HELPERS ────────────────────────────────────────────────────────────────

//   String _adButtonLabel(MiningViewModel vm) {
//     if (vm.adsRemaining <= 0) return 'Done';
//     if (vm.isRewardedAdReady) return 'Watch';
//     if (vm.canRetryAdLoad) return 'Retry';
//     return 'Loading';
//   }
// }
// Mining Screen

// import 'package:apex_investment_project/core/theme/appcolors.dart';
// import 'package:apex_investment_project/Ui/screen/Bottom_nav_bar_Screen.dart';
// import 'package:apex_investment_project/viewmodels/mining_view_model.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// class MiningScreen extends StatefulWidget {
//   const MiningScreen({super.key});

//   @override
//   State<MiningScreen> createState() => _MiningScreenState();
// }

// class _MiningScreenState extends State<MiningScreen>
//     with WidgetsBindingObserver, SingleTickerProviderStateMixin {
//   late AnimationController _pulseController;
//   late Animation<double> _pulseAnimation;
//   late final MiningViewModel _vm;

//   @override
//   void initState() {
//     super.initState();
//     _vm = context.read<MiningViewModel>();
//     WidgetsBinding.instance.addObserver(this);
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _vm.onScreenVisible();
//     });

//     _pulseController = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 2),
//     )..repeat(reverse: true);

//     _pulseAnimation = Tween<double>(begin: 0.85, end: 1.0).animate(
//       CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
//     );
//   }

//   @override
//   void didChangeAppLifecycleState(AppLifecycleState state) {
//     _vm.onAppLifecycleChanged(state);
//   }

//   @override
//   void dispose() {
//     WidgetsBinding.instance.removeObserver(this);
//     _pulseController.dispose();
//     _vm.onScreenHidden();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<MiningViewModel>(
//       builder: (context, vm, _) {
//         return PopScope(
//           canPop: false,
//           onPopInvokedWithResult: (didPop, result) {
//             if (didPop) return;
//             vm.onScreenHidden();
//             if (Navigator.of(context).canPop()) {
//               Navigator.of(context).pop();
//             } else {
//               Navigator.of(context).pushAndRemoveUntil(
//                 MaterialPageRoute(
//                   builder: (_) => const BottomNav(initialIndex: 0),
//                 ),
//                 (route) => false,
//               );
//             }
//           },
//           child: Scaffold(
//             backgroundColor: AppColors.backgroundDark,
//             body: RefreshIndicator(
//               color: AppColors.primaryYellow,
//               backgroundColor: AppColors.surface2,
//               onRefresh: () async {
//                 await vm.fetchConfig(silent: true);
//                 await vm.refreshStatus();
//               },
//               child: ListView(
//                 padding: const EdgeInsets.fromLTRB(16, 56, 16, 32),
//                 children: [
//                   _screenHeader(),
//                   const SizedBox(height: 24),
//                   _miningRingCard(vm),
//                   const SizedBox(height: 16),
//                   _statsRow(vm),
//                   const SizedBox(height: 16),
//                   _adBoostCard(vm),
//                   const SizedBox(height: 16),
//                   _controlsCard(vm),
//                   if (vm.errorMessage != null &&
//                       vm.errorMessage!.isNotEmpty) ...[
//                     const SizedBox(height: 12),
//                     _statusBanner(message: vm.errorMessage!, isSuccess: false),
//                   ],
//                   if (vm.lastMinedAt != null) ...[
//                     const SizedBox(height: 12),
//                     _statusBanner(
//                       message:
//                           '1 Apex Coin mined successfully. Tap Start Mining for a new cycle.',
//                       isSuccess: true,
//                     ),
//                   ],
//                   const SizedBox(height: 100),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   // ── SCREEN HEADER ──────────────────────────────────────────────────────────

//   Widget _screenHeader() {
//     return Row(
//       children: [
//         Container(
//           width: 4,
//           height: 24,
//           decoration: BoxDecoration(
//             color: AppColors.primaryYellow,
//             borderRadius: BorderRadius.circular(2),
//           ),
//         ),
//         const SizedBox(width: 10),
//         const Text(
//           'Apex Mining',
//           style: TextStyle(
//             fontSize: 22,
//             fontWeight: FontWeight.w800,
//             color: AppColors.textPrimary,
//             letterSpacing: 0.5,
//           ),
//         ),
//         const Spacer(),
//         Container(
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//           decoration: BoxDecoration(
//             color: AppColors.primaryYellow.withOpacity(0.12),
//             borderRadius: BorderRadius.circular(20),
//             border: Border.all(color: AppColors.primaryYellow.withOpacity(0.3)),
//           ),
//           child: const Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Icon(Icons.circle, color: AppColors.primaryYellow, size: 8),
//               SizedBox(width: 6),
//               Text(
//                 'LIVE',
//                 style: TextStyle(
//                   fontSize: 11,
//                   fontWeight: FontWeight.w800,
//                   color: AppColors.primaryYellow,
//                   letterSpacing: 1.5,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   // ── MINING RING HERO ───────────────────────────────────────────────────────

//   Widget _miningRingCard(MiningViewModel vm) {
//     return Container(
//       padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [
//             AppColors.primaryYellow,
//             AppColors.lightYellow,
//             AppColors.primaryYellow,
//           ],
//         ),
//         borderRadius: BorderRadius.circular(28),
//         boxShadow: [
//           BoxShadow(
//             color: AppColors.primaryYellow.withOpacity(0.3),
//             blurRadius: 24,
//             offset: const Offset(0, 10),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//             decoration: BoxDecoration(
//               color: AppColors.black.withOpacity(0.18),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Icon(
//                   vm.boostActive
//                       ? Icons.bolt
//                       : vm.isMiningActive
//                       ? Icons.memory
//                       : Icons.pause_circle_outline,
//                   color: AppColors.black,
//                   size: 14,
//                 ),
//                 const SizedBox(width: 6),
//                 Text(
//                   vm.boostActive
//                       ? 'BOOST ACTIVE'
//                       : vm.isMiningActive
//                       ? 'MINING IN PROGRESS'
//                       : 'MINING STOPPED',
//                   style: const TextStyle(
//                     fontSize: 11,
//                     fontWeight: FontWeight.w800,
//                     color: AppColors.black,
//                     letterSpacing: 1.5,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 32),
//           AnimatedBuilder(
//             animation: _pulseAnimation,
//             builder: (_, __) {
//               return SizedBox(
//                 height: 190,
//                 width: 190,
//                 child: Stack(
//                   alignment: Alignment.center,
//                   children: [
//                     SizedBox(
//                       width: 190,
//                       height: 190,
//                       child: CircularProgressIndicator(
//                         value: 1.0,
//                         strokeWidth: 14,
//                         valueColor: AlwaysStoppedAnimation<Color>(
//                           AppColors.black.withOpacity(0.12),
//                         ),
//                         strokeCap: StrokeCap.round,
//                       ),
//                     ),
//                     SizedBox(
//                       width: 190,
//                       height: 190,
//                       child: CircularProgressIndicator(
//                         value: vm.progress,
//                         strokeWidth: 14,
//                         backgroundColor: Colors.transparent,
//                         valueColor: AlwaysStoppedAnimation<Color>(
//                           Color.lerp(
//                             AppColors.black.withOpacity(0.55),
//                             AppColors.black.withOpacity(0.85),
//                             _pulseAnimation.value,
//                           )!,
//                         ),
//                         strokeCap: StrokeCap.round,
//                       ),
//                     ),
//                     Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Text(
//                           '${(vm.progress * 100).toStringAsFixed(1)}%',
//                           style: const TextStyle(
//                             fontSize: 38,
//                             fontWeight: FontWeight.w900,
//                             color: AppColors.black,
//                             height: 1.0,
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         Text(
//                           'complete',
//                           style: TextStyle(
//                             fontSize: 13,
//                             fontWeight: FontWeight.w600,
//                             color: AppColors.black.withOpacity(0.55),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               );
//             },
//           ),
//           const SizedBox(height: 28),
//           IntrinsicHeight(
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 _heroStat(
//                   Icons.timer_outlined,
//                   'Time Left',
//                   vm.formatDuration(),
//                 ),
//                 VerticalDivider(
//                   color: AppColors.black.withOpacity(0.15),
//                   thickness: 1,
//                   width: 1,
//                 ),
//                 _heroStat(
//                   Icons.diamond_outlined,
//                   'Mined',
//                   '${vm.minedAmount.toStringAsFixed(4)} coins',
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _heroStat(IconData icon, String label, String value) {
//     return Expanded(
//       child: Column(
//         children: [
//           Icon(icon, color: AppColors.black.withOpacity(0.5), size: 18),
//           const SizedBox(height: 5),
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.w600,
//               color: AppColors.black.withOpacity(0.55),
//             ),
//           ),
//           const SizedBox(height: 3),
//           Text(
//             value,
//             style: const TextStyle(
//               fontSize: 15,
//               fontWeight: FontWeight.w800,
//               color: AppColors.black,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── STATS ROW ──────────────────────────────────────────────────────────────

//   Widget _statsRow(MiningViewModel vm) {
//     return Row(
//       children: [
//         Expanded(
//           child: _miniStat(
//             icon: Icons.play_circle_outline,
//             label: 'Ads Left',
//             value: '${vm.adsRemaining}/${vm.adsPerCycle}',
//             accent: AppColors.primaryYellow,
//           ),
//         ),
//         const SizedBox(width: 10),
//         Expanded(
//           child: _miniStat(
//             icon: Icons.visibility_outlined,
//             label: 'Watched',
//             value: '${vm.adsWatched}',
//             accent: AppColors.success,
//           ),
//         ),
//         const SizedBox(width: 10),
//         Expanded(
//           child: _miniStat(
//             icon: Icons.speed_outlined,
//             label: 'Speed',
//             value: '${vm.hoursPerToken.toStringAsFixed(0)}h',
//             accent: AppColors.primaryYellow,
//           ),
//         ),
//         const SizedBox(width: 10),
//         Expanded(
//           child: _miniStat(
//             icon: Icons.info_outline,
//             label: 'Status',
//             value: vm.sessionStatus,
//             accent: AppColors.textSecondary,
//             smallText: true,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _miniStat({
//     required IconData icon,
//     required String label,
//     required String value,
//     required Color accent,
//     bool smallText = false,
//   }) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
//       decoration: BoxDecoration(
//         color: AppColors.surface2,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: accent.withOpacity(0.2), width: 1),
//       ),
//       child: Column(
//         children: [
//           Icon(icon, color: accent, size: 20),
//           const SizedBox(height: 6),
//           Text(
//             value,
//             maxLines: 1,
//             overflow: TextOverflow.ellipsis,
//             style: TextStyle(
//               fontSize: smallText ? 10 : 13,
//               fontWeight: FontWeight.w800,
//               color: AppColors.textPrimary,
//             ),
//           ),
//           const SizedBox(height: 2),
//           Text(
//             label,
//             style: const TextStyle(
//               fontSize: 10,
//               color: AppColors.textSecondary,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── AD BOOST CARD ──────────────────────────────────────────────────────────

//   Widget _adBoostCard(MiningViewModel vm) {
//     final bool adActionAvailable =
//         vm.adsRemaining > 0 && (vm.canWatchAd || vm.canRetryAdLoad);

//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: AppColors.surface2,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: AppColors.success.withOpacity(0.2), width: 1),
//       ),
//       child: Row(
//         children: [
//           Container(
//             width: 52,
//             height: 52,
//             decoration: BoxDecoration(
//               color: AppColors.success.withOpacity(0.1),
//               borderRadius: BorderRadius.circular(14),
//               border: Border.all(color: AppColors.success.withOpacity(0.25)),
//             ),
//             child: const Icon(Icons.bolt, color: AppColors.success, size: 28),
//           ),
//           const SizedBox(width: 16),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Text(
//                   'Watch Ad — Boost Mining',
//                   style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w700,
//                     color: AppColors.textPrimary,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   vm.adsRemaining > 0
//                       ? '${vm.adsRemaining} boost${vm.adsRemaining == 1 ? '' : 's'} remaining this cycle'
//                       : 'All boosts used for this cycle',
//                   style: const TextStyle(
//                     fontSize: 12,
//                     color: AppColors.textSecondary,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 ClipRRect(
//                   borderRadius: BorderRadius.circular(4),
//                   child: LinearProgressIndicator(
//                     value: vm.adsPerCycle > 0
//                         ? vm.adsWatched / vm.adsPerCycle
//                         : 0,
//                     minHeight: 5,
//                     backgroundColor: AppColors.textSecondary.withOpacity(0.12),
//                     valueColor: const AlwaysStoppedAnimation<Color>(
//                       AppColors.success,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(width: 14),
//           GestureDetector(
//             onTap: vm.canWatchAd
//                 ? vm.watchRewardedAd
//                 : vm.canRetryAdLoad
//                 ? () => vm.loadRewardedAd(resetAttempts: true)
//                 : null,
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//               decoration: BoxDecoration(
//                 gradient: adActionAvailable && !vm.isWatchingAd
//                     ? const LinearGradient(
//                         colors: [
//                           AppColors.primaryYellow,
//                           AppColors.lightYellow,
//                         ],
//                       )
//                     : null,
//                 color: !adActionAvailable || vm.isWatchingAd
//                     ? AppColors.textSecondary.withOpacity(0.1)
//                     : null,
//                 borderRadius: BorderRadius.circular(12),
//                 border: Border.all(
//                   color: adActionAvailable && !vm.isWatchingAd
//                       ? AppColors.primaryYellow.withOpacity(0.5)
//                       : AppColors.textSecondary.withOpacity(0.15),
//                 ),
//               ),
//               child: vm.isWatchingAd || vm.isRewardedAdLoading
//                   ? const SizedBox(
//                       width: 16,
//                       height: 16,
//                       child: CircularProgressIndicator(
//                         color: AppColors.black,
//                         strokeWidth: 2,
//                       ),
//                     )
//                   : Text(
//                       _adButtonLabel(vm),
//                       style: TextStyle(
//                         fontSize: 12,
//                         fontWeight: FontWeight.w700,
//                         color: adActionAvailable && !vm.isWatchingAd
//                             ? AppColors.black
//                             : AppColors.textSecondary,
//                       ),
//                     ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── CONTROLS CARD ──────────────────────────────────────────────────────────

//   Widget _controlsCard(MiningViewModel vm) {
//     final bool miningActive = vm.isMiningActive;

//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: AppColors.surface2,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: AppColors.textSecondary.withOpacity(0.12)),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Container(
//                 width: 4,
//                 height: 18,
//                 decoration: BoxDecoration(
//                   color: AppColors.primaryYellow,
//                   borderRadius: BorderRadius.circular(2),
//                 ),
//               ),
//               const SizedBox(width: 8),
//               const Text(
//                 'Mining Controls',
//                 style: TextStyle(
//                   fontSize: 15,
//                   fontWeight: FontWeight.w700,
//                   color: AppColors.textPrimary,
//                   letterSpacing: 0.3,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 16),
//           Row(
//             children: [
//               Expanded(
//                 flex: 2,
//                 child: _controlButton(
//                   label: miningActive ? 'Mining Active' : 'Start Mining',
//                   icon: miningActive
//                       ? Icons.check_circle_rounded
//                       : Icons.play_arrow_rounded,
//                   onTap: vm.isLoading || miningActive
//                       ? null
//                       : vm.startOrResumeMining,
//                   isPrimary: true,
//                   isActive: miningActive,
//                   isLoading: vm.isLoading && !miningActive,
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Expanded(
//                 child: _controlButton(
//                   label: 'Status',
//                   icon: Icons.refresh_rounded,
//                   onTap: vm.isLoading ? null : vm.refreshStatus,
//                   isLoading: vm.isLoading,
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Expanded(
//                 child: _controlButton(
//                   label: 'Stop',
//                   icon: Icons.stop_rounded,
//                   onTap: vm.isLoading || !miningActive ? null : vm.stopMining,
//                   isDanger: true,
//                   isLoading: vm.isLoading,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _controlButton({
//     required String label,
//     required IconData icon,
//     VoidCallback? onTap,
//     bool isPrimary = false,
//     bool isDanger = false,
//     bool isActive = false,
//     bool isLoading = false,
//   }) {
//     final Color accent = isActive
//         ? AppColors.success
//         : isPrimary
//         ? AppColors.primaryYellow
//         : isDanger
//         ? AppColors.error
//         : AppColors.textSecondary;

//     final bool useGradient = isPrimary && !isActive && onTap != null;

//     return GestureDetector(
//       onTap: onTap,
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 300),
//         padding: const EdgeInsets.symmetric(vertical: 14),
//         decoration: BoxDecoration(
//           gradient: useGradient
//               ? const LinearGradient(
//                   colors: [AppColors.primaryYellow, AppColors.lightYellow],
//                 )
//               : null,
//           color: useGradient
//               ? null
//               : isActive
//               ? AppColors.success.withOpacity(0.15)
//               : accent.withOpacity(onTap != null ? 0.1 : 0.04),
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(
//             color: accent.withOpacity(onTap != null ? 0.45 : 0.15),
//             width: useGradient ? 0 : 1,
//           ),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             isLoading && isPrimary && !isActive
//                 ? const SizedBox(
//                     width: 18,
//                     height: 18,
//                     child: CircularProgressIndicator(
//                       color: AppColors.black,
//                       strokeWidth: 2,
//                     ),
//                   )
//                 : Icon(
//                     icon,
//                     size: 20,
//                     color: useGradient
//                         ? AppColors.black
//                         : onTap != null
//                         ? accent
//                         : accent.withOpacity(0.35),
//                   ),
//             const SizedBox(height: 4),
//             Text(
//               label,
//               style: TextStyle(
//                 fontSize: 11,
//                 fontWeight: FontWeight.w700,
//                 color: useGradient
//                     ? AppColors.black
//                     : onTap != null
//                     ? accent
//                     : accent.withOpacity(0.35),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ── STATUS BANNERS ─────────────────────────────────────────────────────────

//   Widget _statusBanner({required String message, required bool isSuccess}) {
//     final color = isSuccess ? AppColors.success : AppColors.error;
//     final icon = isSuccess ? Icons.check_circle_outline : Icons.error_outline;

//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.08),
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: color.withOpacity(0.25)),
//       ),
//       child: Row(
//         children: [
//           Icon(icon, color: color, size: 18),
//           const SizedBox(width: 10),
//           Expanded(
//             child: Text(
//               message,
//               style: TextStyle(
//                 fontSize: 13,
//                 color: color,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── HELPERS ────────────────────────────────────────────────────────────────

//   String _adButtonLabel(MiningViewModel vm) {
//     if (vm.adsRemaining <= 0) return 'Done';
//     if (vm.isRewardedAdReady) return 'Watch';
//     if (vm.canRetryAdLoad) return 'Retry';
//     return 'Loading';
//   }
// }
// Mining Screen

import 'package:apex_investment_project/core/theme/appcolors.dart';
import 'package:apex_investment_project/Ui/screen/Bottom_nav_bar_Screen.dart';
import 'package:apex_investment_project/viewmodels/mining_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MiningScreen extends StatefulWidget {
  const MiningScreen({super.key});

  @override
  State<MiningScreen> createState() => _MiningScreenState();
}

class _MiningScreenState extends State<MiningScreen>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  late final MiningViewModel _vm;

  @override
  void initState() {
    super.initState();
    _vm = context.read<MiningViewModel>();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _vm.onScreenVisible();
    });

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _vm.onAppLifecycleChanged(state);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _pulseController.dispose();
    _vm.onScreenHidden();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<MiningViewModel>(
      builder: (context, vm, _) {
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) {
            if (didPop) return;
            vm.onScreenHidden();
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            } else {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (_) => const BottomNav(initialIndex: 0),
                ),
                (route) => false,
              );
            }
          },
          child: Scaffold(
            backgroundColor: AppColors.backgroundDark,
            body: RefreshIndicator(
              color: AppColors.primaryYellow,
              backgroundColor: AppColors.surface2,
              onRefresh: () async {
                await vm.fetchConfig(silent: true);
                await vm.refreshStatus();
                await vm.refreshMigrationState(silent: true);
              },
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 56, 16, 32),
                children: [
                  _screenHeader(),
                  const SizedBox(height: 24),
                  _miningRingCard(vm),
                  const SizedBox(height: 16),
                  _statsRow(vm),
                  const SizedBox(height: 16),
                  _adBoostCard(vm),
                  const SizedBox(height: 16),
                  _controlsCard(vm),
                  const SizedBox(height: 16),
                  _migrationCard(vm),
                  if (vm.errorMessage != null &&
                      vm.errorMessage!.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    _statusBanner(message: vm.errorMessage!, isSuccess: false),
                  ],
                  if (vm.lastMinedAt != null) ...[
                    const SizedBox(height: 12),
                    _statusBanner(
                      message:
                          '1 Apex Coin mined successfully. Tap Start Mining for a new cycle.',
                      isSuccess: true,
                    ),
                  ],
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ── SCREEN HEADER ──────────────────────────────────────────────────────────

  Widget _screenHeader() {
    return Row(
      children: [
        Container(
          width: 4,
          height: 24,
          decoration: BoxDecoration(
            color: AppColors.primaryYellow,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 10),
        const Text(
          'Apex Mining',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
            letterSpacing: 0.5,
          ),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.primaryYellow.withOpacity(0.12),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.primaryYellow.withOpacity(0.3)),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.circle, color: AppColors.primaryYellow, size: 8),
              SizedBox(width: 6),
              Text(
                'LIVE',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primaryYellow,
                  letterSpacing: 1.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ── MINING RING HERO ───────────────────────────────────────────────────────

  Widget _miningRingCard(MiningViewModel vm) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primaryYellow,
            AppColors.lightYellow,
            AppColors.primaryYellow,
          ],
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryYellow.withOpacity(0.3),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.black.withOpacity(0.18),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  vm.boostActive
                      ? Icons.bolt
                      : vm.isMiningActive
                      ? Icons.memory
                      : Icons.pause_circle_outline,
                  color: AppColors.black,
                  size: 14,
                ),
                const SizedBox(width: 6),
                Text(
                  vm.boostActive
                      ? 'BOOST ACTIVE'
                      : vm.isMiningActive
                      ? 'MINING IN PROGRESS'
                      : 'MINING STOPPED',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: AppColors.black,
                    letterSpacing: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          AnimatedBuilder(
            animation: _pulseAnimation,
            builder: (_, __) {
              return SizedBox(
                height: 190,
                width: 190,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 190,
                      height: 190,
                      child: CircularProgressIndicator(
                        value: 1.0,
                        strokeWidth: 14,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppColors.black.withOpacity(0.12),
                        ),
                        strokeCap: StrokeCap.round,
                      ),
                    ),
                    SizedBox(
                      width: 190,
                      height: 190,
                      child: CircularProgressIndicator(
                        value: vm.progress,
                        strokeWidth: 14,
                        backgroundColor: Colors.transparent,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Color.lerp(
                            AppColors.black.withOpacity(0.55),
                            AppColors.black.withOpacity(0.85),
                            _pulseAnimation.value,
                          )!,
                        ),
                        strokeCap: StrokeCap.round,
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '${(vm.progress * 100).toStringAsFixed(1)}%',
                          style: const TextStyle(
                            fontSize: 38,
                            fontWeight: FontWeight.w900,
                            color: AppColors.black,
                            height: 1.0,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'complete',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.black.withOpacity(0.55),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 28),
          IntrinsicHeight(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _heroStat(
                  Icons.timer_outlined,
                  'Time Left',
                  vm.formatDuration(),
                ),
                VerticalDivider(
                  color: AppColors.black.withOpacity(0.15),
                  thickness: 1,
                  width: 1,
                ),
                _heroStat(
                  Icons.diamond_outlined,
                  'Mined',
                  '${vm.minedAmount.toStringAsFixed(4)} coins',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _heroStat(IconData icon, String label, String value) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: AppColors.black.withOpacity(0.5), size: 18),
          const SizedBox(height: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.black.withOpacity(0.55),
            ),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: AppColors.black,
            ),
          ),
        ],
      ),
    );
  }

  // ── STATS ROW ──────────────────────────────────────────────────────────────

  Widget _statsRow(MiningViewModel vm) {
    return Row(
      children: [
        Expanded(
          child: _miniStat(
            icon: Icons.play_circle_outline,
            label: 'Ads Left',
            value: '${vm.adsRemaining}/${vm.adsPerCycle}',
            accent: AppColors.primaryYellow,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _miniStat(
            icon: Icons.visibility_outlined,
            label: 'Watched',
            value: '${vm.adsWatched}',
            accent: AppColors.success,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _miniStat(
            icon: Icons.speed_outlined,
            label: 'Speed',
            value: '${vm.hoursPerToken.toStringAsFixed(0)}h',
            accent: AppColors.primaryYellow,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _miniStat(
            icon: Icons.info_outline,
            label: 'Status',
            value: vm.sessionStatus,
            accent: AppColors.textSecondary,
            smallText: true,
          ),
        ),
      ],
    );
  }

  Widget _miniStat({
    required IconData icon,
    required String label,
    required String value,
    required Color accent,
    bool smallText = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: accent.withOpacity(0.2), width: 1),
      ),
      child: Column(
        children: [
          Icon(icon, color: accent, size: 20),
          const SizedBox(height: 6),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: smallText ? 10 : 13,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  // ── AD BOOST CARD ──────────────────────────────────────────────────────────

  Widget _adBoostCard(MiningViewModel vm) {
    final bool adActionAvailable =
        vm.adsRemaining > 0 && (vm.canWatchAd || vm.canRetryAdLoad);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.success.withOpacity(0.2), width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.success.withOpacity(0.1),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.success.withOpacity(0.25)),
            ),
            child: const Icon(Icons.bolt, color: AppColors.success, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Watch Ad — Boost Mining',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  vm.adsRemaining > 0
                      ? '${vm.adsRemaining} boost${vm.adsRemaining == 1 ? '' : 's'} remaining this cycle'
                      : 'All boosts used for this cycle',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: vm.adsPerCycle > 0
                        ? vm.adsWatched / vm.adsPerCycle
                        : 0,
                    minHeight: 5,
                    backgroundColor: AppColors.textSecondary.withOpacity(0.12),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      AppColors.success,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          GestureDetector(
            onTap: vm.canWatchAd
                ? vm.watchRewardedAd
                : vm.canRetryAdLoad
                ? () => vm.loadRewardedAd(resetAttempts: true)
                : null,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                gradient: adActionAvailable && !vm.isWatchingAd
                    ? const LinearGradient(
                        colors: [
                          AppColors.primaryYellow,
                          AppColors.lightYellow,
                        ],
                      )
                    : null,
                color: !adActionAvailable || vm.isWatchingAd
                    ? AppColors.textSecondary.withOpacity(0.1)
                    : null,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: adActionAvailable && !vm.isWatchingAd
                      ? AppColors.primaryYellow.withOpacity(0.5)
                      : AppColors.textSecondary.withOpacity(0.15),
                ),
              ),
              child: vm.isWatchingAd || vm.isRewardedAdLoading
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        color: AppColors.black,
                        strokeWidth: 2,
                      ),
                    )
                  : Text(
                      _adButtonLabel(vm),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: adActionAvailable && !vm.isWatchingAd
                            ? AppColors.black
                            : AppColors.textSecondary,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  // ── CONTROLS CARD ──────────────────────────────────────────────────────────

  Widget _controlsCard(MiningViewModel vm) {
    final bool miningActive = vm.isMiningActive;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.textSecondary.withOpacity(0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 4,
                height: 18,
                decoration: BoxDecoration(
                  color: AppColors.primaryYellow,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'Mining Controls',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: _controlButton(
                  label: miningActive ? 'Mining Active' : 'Start Mining',
                  icon: miningActive
                      ? Icons.check_circle_rounded
                      : Icons.play_arrow_rounded,
                  onTap: vm.isLoading || miningActive
                      ? null
                      : vm.startOrResumeMining,
                  isPrimary: true,
                  isActive: miningActive,
                  isLoading: vm.isLoading && !miningActive,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _controlButton(
                  label: 'Status',
                  icon: Icons.refresh_rounded,
                  onTap: vm.isLoading ? null : vm.refreshStatus,
                  isLoading: vm.isLoading,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _controlButton(
                  label: 'Stop',
                  icon: Icons.stop_rounded,
                  onTap: vm.isLoading || !miningActive ? null : vm.stopMining,
                  isDanger: true,
                  isLoading: vm.isLoading,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _controlButton({
    required String label,
    required IconData icon,
    VoidCallback? onTap,
    bool isPrimary = false,
    bool isDanger = false,
    bool isActive = false,
    bool isLoading = false,
  }) {
    final Color accent = isActive
        ? AppColors.success
        : isPrimary
        ? AppColors.primaryYellow
        : isDanger
        ? AppColors.error
        : AppColors.textSecondary;

    final bool useGradient = isPrimary && !isActive && onTap != null;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          gradient: useGradient
              ? const LinearGradient(
                  colors: [AppColors.primaryYellow, AppColors.lightYellow],
                )
              : null,
          color: useGradient
              ? null
              : isActive
              ? AppColors.success.withOpacity(0.15)
              : accent.withOpacity(onTap != null ? 0.1 : 0.04),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: accent.withOpacity(onTap != null ? 0.45 : 0.15),
            width: useGradient ? 0 : 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            isLoading && isPrimary && !isActive
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      color: AppColors.black,
                      strokeWidth: 2,
                    ),
                  )
                : Icon(
                    icon,
                    size: 20,
                    color: useGradient
                        ? AppColors.black
                        : onTap != null
                        ? accent
                        : accent.withOpacity(0.35),
                  ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: useGradient
                    ? AppColors.black
                    : onTap != null
                    ? accent
                    : accent.withOpacity(0.35),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── MIGRATION CARD ─────────────────────────────────────────────────────────

  Widget _migrationCard(MiningViewModel vm) {
    final status = (vm.migrationStatus ?? '').toLowerCase();

    String subtitle;
    Color statusColor = AppColors.textSecondary;

    if (!vm.migrationUnlocked) {
      subtitle = 'Migration is locked.';
      statusColor = AppColors.primaryYellow;
    } else if (status == 'pending') {
      subtitle = 'Your migration request is pending admin review.';
      statusColor = AppColors.primaryYellow;
    } else if (status == 'approved') {
      subtitle = 'Your latest migration request was approved.';
      statusColor = AppColors.success;
    } else if (status == 'rejected') {
      subtitle = vm.migrationRejectionReason?.isNotEmpty == true
          ? 'Rejected: ${vm.migrationRejectionReason}'
          : 'Your latest migration request was rejected.';
      statusColor = AppColors.error;
    } else {
      subtitle = 'Move Mining Wallet coins to Main Wallet.';
    }

    final String buttonLabel = !vm.migrationUnlocked
        ? 'Locked'
        : status == 'pending'
        ? 'Pending'
        : 'Migrate Mining Coins';

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primaryYellow.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 4,
                height: 18,
                decoration: BoxDecoration(
                  color: AppColors.primaryYellow,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'Mining Migration',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                  letterSpacing: 0.3,
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: () => vm.refreshMigrationState(),
                icon: const Icon(
                  Icons.refresh,
                  color: AppColors.textSecondary,
                  size: 18,
                ),
                tooltip: 'Refresh',
                padding: EdgeInsets.zero,
                visualDensity: VisualDensity.compact,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 12,
              color: statusColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 14),
          _migrationRow(
            label: 'Mining Wallet',
            value: vm.miningWallet.toStringAsFixed(4),
          ),
          const SizedBox(height: 6),
          _migrationRow(
            label:
                'Deduction (${vm.migrationDeductionPercentage.toStringAsFixed(2)}%)',
            value: '-${vm.migrationDeductionAmount.toStringAsFixed(4)}',
            valueColor: AppColors.error,
          ),
          const SizedBox(height: 6),
          _migrationRow(
            label: 'You Receive (Main Wallet)',
            value: vm.migrationFinalAmount.toStringAsFixed(4),
            valueColor: AppColors.success,
            bold: true,
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: vm.canMigrateCoins
                  ? () async {
                      final confirmed = await _confirmMigrationDialog(vm);
                      if (confirmed != true) return;
                      final ok = await vm.submitMigrationRequest();
                      if (!mounted) return;
                      if (ok) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Migration request submitted. Awaiting admin review.',
                            ),
                          ),
                        );
                      }
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryYellow,
                foregroundColor: AppColors.black,
                disabledBackgroundColor: AppColors.textSecondary.withOpacity(
                  0.15,
                ),
                disabledForegroundColor: AppColors.textSecondary.withOpacity(
                  0.6,
                ),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: vm.isSubmittingMigration
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.black,
                      ),
                    )
                  : Icon(
                      !vm.migrationUnlocked
                          ? Icons.lock_outline
                          : status == 'pending'
                          ? Icons.hourglass_top_rounded
                          : Icons.swap_horiz_rounded,
                    ),
              label: Text(
                buttonLabel,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _migrationRow({
    required String label,
    required String value,
    Color? valueColor,
    bool bold = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: bold ? FontWeight.w800 : FontWeight.w700,
            color: valueColor ?? AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Future<bool?> _confirmMigrationDialog(MiningViewModel vm) {
    return showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.surface2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Confirm Migration',
          style: TextStyle(color: AppColors.textPrimary),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _migrationRow(
              label: 'Mining Wallet',
              value: vm.miningWallet.toStringAsFixed(4),
            ),
            const SizedBox(height: 6),
            _migrationRow(
              label:
                  'Deduction (${vm.migrationDeductionPercentage.toStringAsFixed(2)}%)',
              value: '-${vm.migrationDeductionAmount.toStringAsFixed(4)}',
              valueColor: AppColors.error,
            ),
            const SizedBox(height: 6),
            _migrationRow(
              label: 'You Receive',
              value: vm.migrationFinalAmount.toStringAsFixed(4),
              valueColor: AppColors.success,
              bold: true,
            ),
            const SizedBox(height: 10),
            const Text(
              'Coins will be transferred to your Main Wallet (account balance) after admin approval.',
              style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text(
              'Cancel',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryYellow,
              foregroundColor: AppColors.black,
            ),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  // ── STATUS BANNERS ─────────────────────────────────────────────────────────

  Widget _statusBanner({required String message, required bool isSuccess}) {
    final color = isSuccess ? AppColors.success : AppColors.error;
    final icon = isSuccess ? Icons.check_circle_outline : Icons.error_outline;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.25)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                fontSize: 13,
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── HELPERS ────────────────────────────────────────────────────────────────

  String _adButtonLabel(MiningViewModel vm) {
    if (vm.adsRemaining <= 0) return 'Done';
    if (vm.isRewardedAdReady) return 'Watch';
    if (vm.canRetryAdLoad) return 'Retry';
    return 'Loading';
  }
}
