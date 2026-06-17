// import 'package:apex_investment_project/Ui/screen/kyc_rejected_screen.dart';
// import 'package:apex_investment_project/core/theme/appcolors.dart';
// import 'package:apex_investment_project/Ui/screen/kyc_screen.dart';
// import 'package:apex_investment_project/Ui/screen/kyc_two_screen.dart';
// import 'package:apex_investment_project/Ui/screen/kyc_verified_screen.dart';
// import 'package:apex_investment_project/viewmodels/kyc_view_model.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// /// KycGateScreen - Router for KYC flow based on user's verification status
// ///
// /// This screen handles all KYC states:
// /// - Not Submitted: Show KYC Form
// /// - Under Review: Show Verification In Progress
// /// - Verified: Show Success Screen
// /// - Rejected: Show Rejection Reason
// class KycGateScreen extends StatefulWidget {
//   const KycGateScreen({super.key});

//   @override
//   State<KycGateScreen> createState() => _KycGateScreenState();
// }

// class _KycGateScreenState extends State<KycGateScreen> {
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _checkKycStatus();
//     });
//   }

//   Future<void> _checkKycStatus() async {
//     if (!mounted) return;

//     try {
//       await context.read<KycViewModel>().fetchKycStatus();
//     } catch (e) {
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text('Error checking KYC status: $e'),
//             backgroundColor: Colors.red,
//           ),
//         );
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<KycViewModel>(
//       builder: (context, viewModel, _) {
//         // Loading state
//         if (viewModel.isLoading && viewModel.kycData == null) {
//           return Scaffold(
//             backgroundColor: AppColors.backgroundDark,
//             body: Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const CircularProgressIndicator(color: AppColors.info),
//                   const SizedBox(height: 16),
//                   Text(
//                     'Checking your KYC status...',
//                     style: TextStyle(
//                       color: AppColors.textSecondary.withOpacity(0.8),
//                       fontSize: 14,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         }

//         // Error state
//         if (viewModel.errorMessage != null && viewModel.kycData == null) {
//           return Scaffold(
//             backgroundColor: AppColors.backgroundDark,
//             body: Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(Icons.error_outline, color: Colors.red, size: 48),
//                   const SizedBox(height: 16),
//                   Text(
//                     'Error Loading KYC Status',
//                     style: const TextStyle(
//                       color: AppColors.textPrimary,
//                       fontSize: 18,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     viewModel.errorMessage ?? 'Unknown error',
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       color: AppColors.textSecondary.withOpacity(0.7),
//                       fontSize: 14,
//                     ),
//                   ),
//                   const SizedBox(height: 24),
//                   ElevatedButton(
//                     onPressed: _checkKycStatus,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: AppColors.info,
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 32,
//                         vertical: 12,
//                       ),
//                     ),
//                     child: const Text('Retry'),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         }

//         // Route to appropriate screen based on KYC status
//         return _routeToScreen(viewModel);
//       },
//     );
//   }

//   /// Routes to appropriate screen based on KYC verification status
//   Widget _routeToScreen(KycViewModel viewModel) {
//     final bool hasSubmitted = viewModel.hasSubmitted;
//     final bool isVerified = viewModel.isKycVerified;
//     final String status = viewModel.kycStatus;
//     final String? rejectionReason = viewModel.rejectionReason;

//     // State 3: Verified - Show Success Screen
//     if (isVerified) {
//       return const KycVerifiedScreen();
//     }

//     // State 4: Rejected - Show Rejection Screen
//     if (status == 'rejected') {
//       return KycRejectedScreen(rejectionReason: rejectionReason);
//     }

//     // State 2: Under Review - Show Verification In Progress
//     if (hasSubmitted && status == 'under_review') {
//       return const KycTwoScreen();
//     }

//     // State 1: Not Submitted - Show KYC Form
//     // This includes: hasSubmitted == false or no submission yet
//     return const KycScreen();
//   }
// }
import 'package:apex_investment_project/Ui/screen/kyc_rejected_screen.dart';
import 'package:apex_investment_project/core/theme/appcolors.dart';
import 'package:apex_investment_project/Ui/screen/kyc_screen.dart';
import 'package:apex_investment_project/Ui/screen/kyc_two_screen.dart';
import 'package:apex_investment_project/Ui/screen/kyc_verified_screen.dart';
import 'package:apex_investment_project/viewmodels/kyc_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class KycGateScreen extends StatefulWidget {
  const KycGateScreen({super.key});

  @override
  State<KycGateScreen> createState() => _KycGateScreenState();
}

class _KycGateScreenState extends State<KycGateScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkKycStatus());
  }

  Future<void> _checkKycStatus() async {
    if (!mounted) return;
    try {
      await context.read<KycViewModel>().fetchKycStatus();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error checking KYC status: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<KycViewModel>(
      builder: (context, viewModel, _) {
        // Loading
        if (viewModel.isLoading && viewModel.kycData == null) {
          return Scaffold(
            backgroundColor: AppColors.backgroundDark,
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColors.primaryYellow,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Checking your KYC status...',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        // Error
        if (viewModel.errorMessage != null && viewModel.kycData == null) {
          return Scaffold(
            backgroundColor: AppColors.backgroundDark,
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.error.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.error_outline,
                        color: AppColors.error,
                        size: 44,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Error Loading KYC Status',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      viewModel.errorMessage ?? 'Unknown error',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 28),
                    GestureDetector(
                      onTap: _checkKycStatus,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              AppColors.primaryYellow,
                              AppColors.lightYellow,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Text(
                          'Retry',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: AppColors.black,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        return _routeToScreen(viewModel);
      },
    );
  }

  Widget _routeToScreen(KycViewModel viewModel) {
    final bool hasSubmitted = viewModel.hasSubmitted;
    final bool isVerified = viewModel.isKycVerified;
    final String status = viewModel.kycStatus;
    final String? rejectionReason = viewModel.rejectionReason;

    if (isVerified) return const KycVerifiedScreen();
    if (status == 'rejected')
      return KycRejectedScreen(rejectionReason: rejectionReason);
    if (hasSubmitted && status == 'under_review') return const KycTwoScreen();
    return const KycScreen();
  }
}
