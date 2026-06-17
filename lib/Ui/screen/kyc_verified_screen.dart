// import 'package:apex_investment_project/Ui/screen/mining_screen.dart';
// import 'package:apex_investment_project/core/theme/appcolors.dart';
// import 'package:apex_investment_project/viewmodels/kyc_view_model.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// class KycVerifiedScreen extends StatelessWidget {
//   const KycVerifiedScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<KycViewModel>(
//       builder: (context, viewModel, _) => Scaffold(
//         backgroundColor: AppColors.backgroundDark,
//         body: SafeArea(
//           child: Column(
//             children: [
//               _topBar(context),
//               Expanded(
//                 child: SingleChildScrollView(
//                   padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
//                   child: Column(
//                     children: [
//                       _successIcon(),
//                       const SizedBox(height: 24),
//                       const Text(
//                         'Account Verified',
//                         textAlign: TextAlign.center,
//                         style: TextStyle(
//                           fontSize: 32,
//                           fontWeight: FontWeight.w800,
//                           color: AppColors.textPrimary,
//                         ),
//                       ),
//                       const SizedBox(height: 12),
//                       Text(
//                         'Congratulations! Your account is now active. You can start ${viewModel.kycStatus == 'verified' ? 'mining' : 'earning'} and withdrawing.',
//                         textAlign: TextAlign.center,
//                         style: TextStyle(
//                           fontSize: 15,
//                           height: 1.45,
//                           color: AppColors.textSecondary.withOpacity(0.8),
//                         ),
//                       ),
//                       const SizedBox(height: 26),
//                       _verificationCard(viewModel),
//                     ],
//                   ),
//                 ),
//               ),
//               _bottomActions(context),
//               const SizedBox(height: 8),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _topBar(BuildContext context) {
//     return Padding(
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
//               Icons.close,
//               size: 24,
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

//   Widget _successIcon() {
//     return Center(
//       child: Stack(
//         alignment: Alignment.center,
//         children: [
//           Container(
//             width: 142,
//             height: 142,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: AppColors.info.withOpacity(0.22),
//               boxShadow: [
//                 BoxShadow(
//                   color: AppColors.info.withOpacity(0.22),
//                   blurRadius: 28,
//                   spreadRadius: 6,
//                 ),
//               ],
//             ),
//           ),
//           Container(
//             width: 128,
//             height: 128,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               gradient: AppColors.surfaceGradient,
//               boxShadow: [
//                 BoxShadow(
//                   color: AppColors.info.withOpacity(0.3),
//                   blurRadius: 18,
//                   spreadRadius: 2,
//                 ),
//               ],
//             ),
//             child: const Icon(Icons.check, size: 66, color: Colors.white),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _verificationCard(KycViewModel viewModel) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.06),
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: Colors.white.withOpacity(0.1)),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Row(
//             children: [
//               Container(
//                 width: 40,
//                 height: 40,
//                 decoration: BoxDecoration(
//                   color: Colors.green.withOpacity(0.18),
//                   shape: BoxShape.circle,
//                 ),
//                 child: const Icon(
//                   Icons.verified_user,
//                   size: 20,
//                   color: Colors.greenAccent,
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'IDENTITY STATUS',
//                     style: TextStyle(
//                       fontSize: 10,
//                       letterSpacing: 0.9,
//                       fontWeight: FontWeight.w700,
//                       color: AppColors.textSecondary.withOpacity(0.72),
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     viewModel.kycStatus.replaceAll('_', ' ').toUpperCase(),
//                     style: const TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight.w700,
//                       color: AppColors.textPrimary,
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.end,
//             children: [
//               Text(
//                 'DATE',
//                 style: TextStyle(
//                   fontSize: 10,
//                   letterSpacing: 0.9,
//                   fontWeight: FontWeight.w700,
//                   color: AppColors.textSecondary.withOpacity(0.72),
//                 ),
//               ),
//               const SizedBox(height: 4),
//               const Text(
//                 'Apr 16, 2026',
//                 style: TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w700,
//                   color: AppColors.textPrimary,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _bottomActions(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
//       child: Column(
//         children: [
//           SizedBox(
//             width: double.infinity,
//             height: 56,
//             child: Container(
//               decoration: BoxDecoration(
//                 gradient: AppColors.surfaceGradient,
//                 borderRadius: BorderRadius.circular(999),
//                 boxShadow: [
//                   BoxShadow(
//                     color: AppColors.info.withOpacity(0.25),
//                     blurRadius: 12,
//                     offset: const Offset(0, 6),
//                   ),
//                 ],
//               ),
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.transparent,
//                   shadowColor: Colors.transparent,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(999),
//                   ),
//                   elevation: 0,
//                 ),
//                 onPressed: () {
//                   Navigator.of(context).pushAndRemoveUntil(
//                     MaterialPageRoute(builder: (_) => const MiningScreen()),
//                     (route) => false,
//                   );
//                 },
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const Icon(
//                       Icons.lock,
//                       size: 20,
//                       color: AppColors.textPrimary,
//                     ),
//                     const SizedBox(width: 8),
//                     const Text(
//                       'Go to Mining',
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w700,
//                         color: AppColors.textPrimary,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(height: 10),
//           TextButton(
//             onPressed: () {},
//             child: Text(
//               'View Verification Details',
//               style: TextStyle(
//                 fontSize: 14,
//                 fontWeight: FontWeight.w500,
//                 color: AppColors.textSecondary.withOpacity(0.75),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:apex_investment_project/Ui/screen/mining_screen.dart';
import 'package:apex_investment_project/core/theme/appcolors.dart';
import 'package:apex_investment_project/viewmodels/kyc_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class KycVerifiedScreen extends StatelessWidget {
  const KycVerifiedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<KycViewModel>(
      builder: (context, viewModel, _) => Scaffold(
        backgroundColor: AppColors.backgroundDark,
        body: SafeArea(
          child: Column(
            children: [
              _topBar(context),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
                  child: Column(
                    children: [
                      _successIcon(),
                      const SizedBox(height: 28),
                      const Text(
                        'Account Verified',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Congratulations! Your account is now active. You can start '
                        '${viewModel.kycStatus == 'verified' ? 'mining' : 'earning'} and withdrawing.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15,
                          height: 1.5,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 28),
                      _verificationCard(viewModel),
                      const SizedBox(height: 16),
                      _benefitsCard(),
                    ],
                  ),
                ),
              ),
              _bottomActions(context),
              const SizedBox(height: 8),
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
              Icons.close,
              size: 22,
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

  Widget _successIcon() {
    return Center(
      child: Container(
        width: 140,
        height: 140,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.primaryYellow,
              AppColors.lightYellow,
              AppColors.primaryYellow,
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryYellow.withOpacity(0.35),
              blurRadius: 32,
              spreadRadius: 4,
            ),
          ],
        ),
        child: const Icon(
          Icons.verified_rounded,
          size: 72,
          color: AppColors.black,
        ),
      ),
    );
  }

  Widget _verificationCard(KycViewModel viewModel) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.success.withOpacity(0.25),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.12),
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.success.withOpacity(0.3)),
                ),
                child: const Icon(
                  Icons.verified_user_outlined,
                  size: 22,
                  color: AppColors.success,
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'IDENTITY STATUS',
                    style: TextStyle(
                      fontSize: 10,
                      letterSpacing: 1.2,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    viewModel.kycStatus.replaceAll('_', ' ').toUpperCase(),
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: AppColors.success,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: const [
              Text(
                'DATE',
                style: TextStyle(
                  fontSize: 10,
                  letterSpacing: 1.2,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textSecondary,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Apr 16, 2026',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // New: what the user can now do
  Widget _benefitsCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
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
              const SizedBox(width: 10),
              const Text(
                'You can now',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _benefitRow(Icons.memory_outlined, 'Mine Apex Coins daily'),
          const SizedBox(height: 10),
          _benefitRow(Icons.arrow_upward_outlined, 'Withdraw your earnings'),
          const SizedBox(height: 10),
          _benefitRow(Icons.people_outline, 'Earn referral bonuses'),
        ],
      ),
    );
  }

  Widget _benefitRow(IconData icon, String label) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: AppColors.primaryYellow.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: AppColors.primaryYellow, size: 16),
        ),
        const SizedBox(width: 12),
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _bottomActions(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
      child: Column(
        children: [
          // Primary CTA — yellow gradient
          GestureDetector(
            onTap: () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => MiningScreen()),
                (route) => false,
              );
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
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.memory_outlined, size: 20, color: AppColors.black),
                  SizedBox(width: 8),
                  Text(
                    'Start Mining',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AppColors.black,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
