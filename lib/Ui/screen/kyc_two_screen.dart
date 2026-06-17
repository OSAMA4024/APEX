// import 'package:apex_investment_project/Ui/screen/Bottom_nav_bar_Screen.dart';
// import 'package:apex_investment_project/Ui/screen/mining_screen.dart';
// import 'package:apex_investment_project/core/theme/appcolors.dart';
// import 'package:apex_investment_project/Ui/screen/home_screen.dart';
// import 'package:apex_investment_project/viewmodels/kyc_view_model.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// class KycTwoScreen extends StatefulWidget {
//   final KycViewModel? kycViewModel;

//   const KycTwoScreen({super.key, this.kycViewModel});

//   @override
//   State<KycTwoScreen> createState() => _KycTwoScreenState();
// }

// class _KycTwoScreenState extends State<KycTwoScreen>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _lineAnimationController;

//   @override
//   void initState() {
//     super.initState();
//     // Initialize animation controller for continuous line animation
//     _lineAnimationController = AnimationController(
//       duration: const Duration(milliseconds: 1500),
//       vsync: this,
//     )..repeat();

//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       // Fetch status once on load - no auto-polling
//       context.read<KycViewModel>().fetchKycStatus();
//     });
//   }

//   @override
//   void dispose() {
//     _lineAnimationController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<KycViewModel>(
//       builder: (context, viewModel, _) => Scaffold(
//         backgroundColor: AppColors.backgroundDark,
//         body: SafeArea(
//           child: Stack(
//             children: [
//               Column(
//                 children: [
//                   _topBar(context),
//                   Expanded(
//                     child: SingleChildScrollView(
//                       physics: const AlwaysScrollableScrollPhysics(),
//                       padding: const EdgeInsets.fromLTRB(24, 22, 24, 180),
//                       child: viewModel.isLoading
//                           ? const Center(
//                               child: CircularProgressIndicator(
//                                 color: AppColors.primary,
//                               ),
//                             )
//                           : Column(
//                               children: [
//                                 _statusIcon(viewModel.isKycVerified),
//                                 const SizedBox(height: 24),
//                                 Text(
//                                   viewModel.isKycVerified
//                                       ? 'Account Verified!'
//                                       : 'Verification in Progress',
//                                   textAlign: TextAlign.center,
//                                   style: const TextStyle(
//                                     fontSize: 28,
//                                     fontWeight: FontWeight.w700,
//                                     color: AppColors.textPrimary,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 12),
//                                 Text(
//                                   viewModel.isKycVerified
//                                       ? 'Your KYC has been verified successfully. You can now enjoy all features!'
//                                       : 'Our team is currently reviewing your documents. You will be notified via email and push notification once your account is active.',
//                                   textAlign: TextAlign.center,
//                                   style: TextStyle(
//                                     fontSize: 15,
//                                     height: 1.45,
//                                     color: AppColors.textSecondary.withOpacity(
//                                       0.78,
//                                     ),
//                                   ),
//                                 ),
//                                 const SizedBox(height: 28),
//                                 _pageIndicator(viewModel.isKycVerified),
//                                 const SizedBox(height: 24),
//                                 _infoCard(viewModel.isKycVerified),
//                               ],
//                             ),
//                     ),
//                   ),
//                 ],
//               ),
//               Positioned(
//                 left: 0,
//                 right: 0,
//                 bottom: 0,
//                 child: _bottomAction(context, viewModel.isKycVerified),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _topBar(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
//       child: Row(
//         children: [
//           IconButton(
//             onPressed: () {
//               if (Navigator.of(context).canPop()) {
//                 Navigator.of(context).pop();
//               }
//             },
//             icon: const Icon(
//               Icons.arrow_back_ios,
//               size: 20,
//               color: AppColors.textPrimary,
//             ),
//           ),
//           const Expanded(
//             child: Text(
//               'KYC Status',
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 fontSize: 19,
//                 fontWeight: FontWeight.w700,
//                 color: AppColors.textPrimary,
//               ),
//             ),
//           ),
//           const SizedBox(width: 48),
//         ],
//       ),
//     );
//   }

//   Widget _statusIcon(bool isVerified) {
//     return Center(
//       child: Container(
//         width: 132,
//         height: 132,
//         decoration: BoxDecoration(
//           color: Colors.white,
//           shape: BoxShape.circle,
//           boxShadow: [
//             BoxShadow(
//               color: AppColors.info.withOpacity(0.2),
//               blurRadius: 26,
//               spreadRadius: 2,
//             ),
//           ],
//         ),
//         child: Icon(
//           isVerified ? Icons.check_circle : Icons.schedule,
//           size: 66,
//           color: isVerified ? Colors.green : AppColors.info,
//         ),
//       ),
//     );
//   }

//   Widget _pageIndicator(bool isVerified) {
//     return Stack(
//       alignment: Alignment.center,
//       children: [
//         // Animated connecting line
//         _animatedConnectingLine(isVerified),
//         // Dots row
//         // Row(
//         //   mainAxisAlignment: MainAxisAlignment.center,
//         //   children: [
//         //     _animatedLoadingDotWithGlow(delay: 0),
//         //     const SizedBox(width: 8),
//         //     _animatedLoadingDotWithGlow(delay: 100),
//         //     const SizedBox(width: 8),
//         //     //  _animatedLoadingDotWithGlow(delay: 200, long: true),
//         //     const SizedBox(width: 8),
//         //     //_animatedDot(active: isVerified),
//         //   ],
//         // ),
//       ],
//     );
//   }

//   /// Animated connecting line with continuous flowing effect
//   Widget _animatedConnectingLine(bool isVerified) {
//     return AnimatedBuilder(
//       animation: _lineAnimationController,
//       builder: (context, child) {
//         return Positioned(
//           child: SizedBox(
//             width: 85,
//             height: 2,
//             child: CustomPaint(
//               painter: ConnectingLinePainter(
//                 progress: _lineAnimationController.value,
//                 color: AppColors.primary.withOpacity(0.5),
//                 isVerified: isVerified,
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   /// Loading dot with animated glow/shadow effect
//   Widget _animatedLoadingDotWithGlow({required int delay, bool long = false}) {
//     return TweenAnimationBuilder<double>(
//       tween: Tween(begin: 0, end: 1),
//       duration: const Duration(milliseconds: 1200),
//       curve: Curves.easeInOut,
//       builder: (context, value, child) {
//         // Stagger the animation with delay
//         double animValue = ((value * 3 + (delay / 1200)) % 1).toDouble();
//         double opacity = (animValue < 0.5)
//             ? 0.3 + (animValue * 1.4)
//             : 1.0 - ((animValue - 0.5) * 1.4);

//         // Glow effect
//         double glowOpacity = (animValue < 0.5)
//             ? animValue * 2
//             : (1 - animValue) * 2;

//         return Stack(
//           alignment: Alignment.center,
//           children: [
//             // Glow layer
//             Container(
//               width: long ? 32 : 16,
//               height: 16,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(99),
//                 boxShadow: [
//                   BoxShadow(
//                     color: AppColors.primary.withOpacity(glowOpacity * 0.4),
//                     blurRadius: 8,
//                     spreadRadius: 2,
//                   ),
//                 ],
//               ),
//             ),
//             // Dot
//             Opacity(
//               opacity: opacity,
//               child: Container(
//                 width: long ? 24 : 8,
//                 height: 8,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(99),
//                   gradient: AppColors.surfaceGradient,
//                 ),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   /// Animated dot that smoothly transitions when verified
//   Widget _animatedDot({required bool active}) {
//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 500),
//       curve: Curves.easeInOut,
//       width: 8,
//       height: 8,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(99),
//         gradient: active ? AppColors.surfaceGradient : null,
//         color: active ? null : Colors.white.withOpacity(0.25),
//       ),
//     );
//   }

//   Widget _infoCard(bool isVerified) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.06),
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: Colors.white.withOpacity(0.1)),
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             padding: const EdgeInsets.all(8),
//             decoration: BoxDecoration(
//               color: AppColors.info.withOpacity(0.18),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Icon(
//               isVerified ? Icons.verified : Icons.info,
//               color: isVerified ? Colors.green : AppColors.info,
//               size: 20,
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   isVerified ? 'Verified' : 'Estimated Time',
//                   style: const TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w600,
//                     color: AppColors.textPrimary,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   isVerified
//                       ? 'Your documents have been verified successfully.'
//                       : 'This process usually takes 24-48 hours. Please check back later or contact support if you have questions.',
//                   style: TextStyle(
//                     fontSize: 12,
//                     height: 1.35,
//                     color: AppColors.textSecondary.withOpacity(0.76),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _bottomAction(BuildContext context, bool isVerified) {
//     return Container(
//       padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//           colors: [
//             AppColors.backgroundDark.withOpacity(0),
//             AppColors.backgroundDark.withOpacity(0.92),
//             AppColors.backgroundDark,
//           ],
//         ),
//       ),
//       child: SizedBox(
//         width: double.infinity,
//         height: 56,
//         child: Container(
//           decoration: BoxDecoration(
//             gradient: AppColors.surfaceGradient,
//             borderRadius: BorderRadius.circular(999),
//             boxShadow: [
//               BoxShadow(
//                 color: AppColors.info.withOpacity(0.3),
//                 blurRadius: 14,
//                 offset: const Offset(0, 8),
//               ),
//             ],
//           ),
//           child: ElevatedButton(
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.transparent,
//               shadowColor: Colors.transparent,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(999),
//               ),
//               elevation: 0,
//             ),
//             onPressed: () {
//               if (isVerified) {
//                 Navigator.of(context).pushReplacement(
//                   MaterialPageRoute(builder: (_) => const MiningScreen()),
//                 );
//                 return;
//               }

//               Navigator.of(context).pushReplacement(
//                 MaterialPageRoute(builder: (_) => BottomNav()),
//               );
//             },
//             child: Text(
//               isVerified ? 'Go to Mining' : 'Return to Home',
//               style: const TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.w700,
//                 color: AppColors.textPrimary,
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// /// Custom painter for animated connecting line between dots
// class ConnectingLinePainter extends CustomPainter {
//   final double progress;
//   final Color color;
//   final bool isVerified;

//   ConnectingLinePainter({
//     required this.progress,
//     required this.color,
//     required this.isVerified,
//   });

//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = color
//       ..strokeWidth = 2
//       ..strokeCap = StrokeCap.round;

//     if (isVerified) {
//       // Filled line when verified
//       canvas.drawLine(Offset.zero, Offset(size.width, 0), paint);
//     } else {
//       // Animated filling line
//       final filledWidth = size.width * progress;
//       canvas.drawLine(Offset.zero, Offset(filledWidth, 0), paint);

//       // Unfilled part
//       final unfillPaint = Paint()
//         ..color = color.withOpacity(0.2)
//         ..strokeWidth = 2
//         ..strokeCap = StrokeCap.round;
//       canvas.drawLine(
//         Offset(filledWidth, 0),
//         Offset(size.width, 0),
//         unfillPaint,
//       );
//     }
//   }

//   @override
//   bool shouldRepaint(ConnectingLinePainter oldDelegate) {
//     return oldDelegate.progress != progress ||
//         oldDelegate.isVerified != isVerified;
//   }
// }
import 'package:apex_investment_project/Ui/screen/Bottom_nav_bar_Screen.dart';
import 'package:apex_investment_project/Ui/screen/mining_screen.dart';
import 'package:apex_investment_project/core/theme/appcolors.dart';
import 'package:apex_investment_project/viewmodels/kyc_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class KycTwoScreen extends StatefulWidget {
  final KycViewModel? kycViewModel;
  const KycTwoScreen({super.key, this.kycViewModel});

  @override
  State<KycTwoScreen> createState() => _KycTwoScreenState();
}

class _KycTwoScreenState extends State<KycTwoScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<KycViewModel>().fetchKycStatus();
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<KycViewModel>(
      builder: (context, viewModel, _) => Scaffold(
        backgroundColor: AppColors.backgroundDark,
        body: SafeArea(
          child: Stack(
            children: [
              Column(
                children: [
                  _topBar(context),
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(24, 22, 24, 180),
                      child: viewModel.isLoading
                          ? const Center(
                              child: CircularProgressIndicator(
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  AppColors.primaryYellow,
                                ),
                              ),
                            )
                          : Column(
                              children: [
                                _statusIcon(viewModel.isKycVerified),
                                const SizedBox(height: 28),
                                Text(
                                  viewModel.isKycVerified
                                      ? 'Account Verified!'
                                      : 'Verification in Progress',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  viewModel.isKycVerified
                                      ? 'Your KYC has been verified successfully. You can now enjoy all features!'
                                      : 'Our team is reviewing your documents. You will be notified once your account is active.',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    height: 1.55,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                const SizedBox(height: 32),
                                _infoCard(viewModel.isKycVerified),
                                const SizedBox(height: 16),
                                _stepsCard(viewModel.isKycVerified),
                              ],
                            ),
                    ),
                  ),
                ],
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: _bottomAction(context, viewModel.isKycVerified),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _topBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              if (Navigator.of(context).canPop()) Navigator.of(context).pop();
            },
            icon: const Icon(
              Icons.arrow_back_ios,
              size: 20,
              color: AppColors.textPrimary,
            ),
          ),
          const Expanded(
            child: Text(
              'KYC Status',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  Widget _statusIcon(bool isVerified) {
    return AnimatedBuilder(
      animation: _pulseController,
      builder: (_, __) {
        final scale = isVerified ? 1.0 : 0.95 + (_pulseController.value * 0.05);
        return Transform.scale(
          scale: scale,
          child: Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isVerified
                    ? [AppColors.primaryYellow, AppColors.lightYellow]
                    : [
                        AppColors.primaryYellow.withOpacity(0.6),
                        AppColors.lightYellow.withOpacity(0.6),
                      ],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryYellow.withOpacity(
                    isVerified ? 0.4 : 0.2,
                  ),
                  blurRadius: isVerified ? 32 : 20,
                  spreadRadius: isVerified ? 4 : 2,
                ),
              ],
            ),
            child: Icon(
              isVerified ? Icons.verified_rounded : Icons.hourglass_top_rounded,
              size: 68,
              color: AppColors.black,
            ),
          ),
        );
      },
    );
  }

  Widget _infoCard(bool isVerified) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isVerified
              ? AppColors.success.withOpacity(0.3)
              : AppColors.primaryYellow.withOpacity(0.2),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isVerified
                  ? AppColors.success.withOpacity(0.1)
                  : AppColors.primaryYellow.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              isVerified ? Icons.verified_outlined : Icons.schedule_outlined,
              color: isVerified ? AppColors.success : AppColors.primaryYellow,
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isVerified ? 'Verified' : 'Estimated Time',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  isVerified
                      ? 'Your documents have been verified successfully.'
                      : 'This process usually takes 24-48 hours. Check back later or contact support.',
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.5,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _stepsCard(bool isVerified) {
    final steps = [
      ('Documents Submitted', true),
      ('Under Review', !isVerified),
      ('Account Activated', isVerified),
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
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
              const SizedBox(width: 10),
              const Text(
                'Progress',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...steps.asMap().entries.map((entry) {
            final i = entry.key;
            final label = entry.value.$1;
            final active = entry.value.$2;
            return Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: active
                            ? AppColors.primaryYellow
                            : AppColors.backgroundDark,
                        border: Border.all(
                          color: active
                              ? AppColors.primaryYellow
                              : AppColors.textSecondary.withOpacity(0.2),
                        ),
                      ),
                      child: Center(
                        child: active
                            ? const Icon(
                                Icons.check,
                                size: 14,
                                color: AppColors.black,
                              )
                            : Text(
                                '${i + 1}',
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: active ? FontWeight.w700 : FontWeight.w400,
                        color: active
                            ? AppColors.textPrimary
                            : AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                if (i < steps.length - 1)
                  Padding(
                    padding: const EdgeInsets.only(left: 13),
                    child: Container(
                      width: 2,
                      height: 20,
                      color: AppColors.textSecondary.withOpacity(0.15),
                    ),
                  ),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _bottomAction(BuildContext context, bool isVerified) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.backgroundDark.withOpacity(0),
            AppColors.backgroundDark.withOpacity(0.95),
            AppColors.backgroundDark,
          ],
        ),
      ),
      child: GestureDetector(
        onTap: () {
          if (isVerified) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => const MiningScreen()),
            );
          } else {
            Navigator.of(
              context,
            ).pushReplacement(MaterialPageRoute(builder: (_) => BottomNav()));
          }
        },
        child: Container(
          width: double.infinity,
          height: 56,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.primaryYellow, AppColors.lightYellow],
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryYellow.withOpacity(0.3),
                blurRadius: 14,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Center(
            child: Text(
              isVerified ? 'Start Mining' : 'Return to Home',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppColors.black,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Keep ConnectingLinePainter as-is (unused but kept for compat)
class ConnectingLinePainter extends CustomPainter {
  final double progress;
  final Color color;
  final bool isVerified;

  ConnectingLinePainter({
    required this.progress,
    required this.color,
    required this.isVerified,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    if (isVerified) {
      canvas.drawLine(Offset.zero, Offset(size.width, 0), paint);
    } else {
      final filledWidth = size.width * progress;
      canvas.drawLine(Offset.zero, Offset(filledWidth, 0), paint);
      final unfillPaint = Paint()
        ..color = color.withOpacity(0.2)
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round;
      canvas.drawLine(
        Offset(filledWidth, 0),
        Offset(size.width, 0),
        unfillPaint,
      );
    }
  }

  @override
  bool shouldRepaint(ConnectingLinePainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.isVerified != isVerified;
}
