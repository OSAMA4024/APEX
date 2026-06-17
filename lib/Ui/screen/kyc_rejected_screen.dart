// import 'package:apex_investment_project/Ui/screen/kyc_screen.dart';
// import 'package:apex_investment_project/core/theme/appcolors.dart';
// import 'package:apex_investment_project/viewmodels/kyc_view_model.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// /// KycRejectedScreen - Shows KYC rejection reason and allows resubmission
// class KycRejectedScreen extends StatelessWidget {
//   final String? rejectionReason;

//   const KycRejectedScreen({super.key, this.rejectionReason});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.backgroundDark,
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
//             child: Column(
//               children: [
//                 _topBar(context),
//                 const SizedBox(height: 40),
//                 _rejectionIcon(),
//                 const SizedBox(height: 24),
//                 const Text(
//                   'Verification Failed',
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     fontSize: 28,
//                     fontWeight: FontWeight.w700,
//                     color: AppColors.textPrimary,
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 Text(
//                   'Your KYC verification could not be completed.',
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     fontSize: 15,
//                     height: 1.45,
//                     color: AppColors.textSecondary.withOpacity(0.8),
//                   ),
//                 ),
//                 const SizedBox(height: 28),
//                 _rejectionReasonCard(),
//                 const SizedBox(height: 32),
//                 _resubmitButton(context),
//                 const SizedBox(height: 16),
//                 _supportButton(),
//                 const SizedBox(height: 40),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _topBar(BuildContext context) {
//     return Row(
//       children: [
//         IconButton(
//           onPressed: () {
//             if (Navigator.of(context).canPop()) {
//               Navigator.of(context).pop();
//             }
//           },
//           icon: const Icon(
//             Icons.arrow_back_ios,
//             size: 20,
//             color: AppColors.textPrimary,
//           ),
//         ),
//         const Expanded(
//           child: Text(
//             'Verification Status',
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.w700,
//               color: AppColors.textPrimary,
//             ),
//           ),
//         ),
//         const SizedBox(width: 48),
//       ],
//     );
//   }

//   Widget _rejectionIcon() {
//     return Center(
//       child: Container(
//         width: 120,
//         height: 120,
//         decoration: BoxDecoration(
//           color: Colors.red.withOpacity(0.15),
//           shape: BoxShape.circle,
//           boxShadow: [
//             BoxShadow(
//               color: Colors.red.withOpacity(0.1),
//               blurRadius: 20,
//               spreadRadius: 2,
//             ),
//           ],
//         ),
//         child: const Icon(Icons.close_rounded, size: 60, color: Colors.red),
//       ),
//     );
//   }

//   Widget _rejectionReasonCard() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.red.withOpacity(0.08),
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: Colors.red.withOpacity(0.25), width: 1.2),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Icon(Icons.info_outline, color: Colors.red, size: 20),
//               const SizedBox(width: 12),
//               const Text(
//                 'Rejection Reason',
//                 style: TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w600,
//                   color: AppColors.textPrimary,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),
//           Text(
//             rejectionReason ??
//                 'Your documents could not be verified. Please ensure all documents are clear and valid.',
//             style: TextStyle(
//               fontSize: 13,
//               height: 1.5,
//               color: AppColors.textSecondary.withOpacity(0.85),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _resubmitButton(BuildContext context) {
//     return SizedBox(
//       width: double.infinity,
//       height: 56,
//       child: Container(
//         decoration: BoxDecoration(
//           gradient: AppColors.surfaceGradient,
//           borderRadius: BorderRadius.circular(14),
//           boxShadow: [
//             BoxShadow(
//               color: AppColors.info.withOpacity(0.28),
//               blurRadius: 12,
//               offset: const Offset(0, 6),
//             ),
//           ],
//         ),
//         child: ElevatedButton(
//           onPressed: () {
//             // Navigate to KyC form for resubmission
//             Navigator.of(context).pushReplacement(
//               MaterialPageRoute(builder: (context) => const KycScreen()),
//             );
//           },
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.transparent,
//             shadowColor: Colors.transparent,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(14),
//             ),
//             elevation: 0,
//           ),
//           child: const Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(Icons.refresh, size: 20, color: AppColors.textPrimary),
//               SizedBox(width: 8),
//               Text(
//                 'Resubmit Documents',
//                 style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w700,
//                   color: AppColors.textPrimary,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _supportButton() {
//     return SizedBox(
//       width: double.infinity,
//       height: 56,
//       child: Container(
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(color: Colors.white.withOpacity(0.2), width: 1.2),
//         ),
//         child: ElevatedButton(
//           onPressed: () {
//             // TODO: Open support chat or contact form
//           },
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.transparent,
//             shadowColor: Colors.transparent,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(14),
//             ),
//             elevation: 0,
//           ),
//           child: const Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(Icons.help_outline, size: 20, color: AppColors.info),
//               SizedBox(width: 8),
//               Text(
//                 'Contact Support',
//                 style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w700,
//                   color: AppColors.info,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:apex_investment_project/Ui/screen/kyc_screen.dart';
import 'package:apex_investment_project/core/theme/appcolors.dart';
import 'package:flutter/material.dart';

class KycRejectedScreen extends StatelessWidget {
  final String? rejectionReason;
  const KycRejectedScreen({super.key, this.rejectionReason});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
          child: Column(
            children: [
              _topBar(context),
              const SizedBox(height: 36),
              _rejectionIcon(),
              const SizedBox(height: 24),
              const Text(
                'Verification Failed',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Your KYC verification could not be completed.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  height: 1.5,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 28),
              _rejectionReasonCard(),
              const SizedBox(height: 16),
              _tipsCard(),
              const SizedBox(height: 32),
              _resubmitButton(context),
              const SizedBox(height: 12),
              _supportButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _topBar(BuildContext context) {
    return Row(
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
            'Verification Status',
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
    );
  }

  Widget _rejectionIcon() {
    return Container(
      width: 130,
      height: 130,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.error.withOpacity(0.1),
        border: Border.all(color: AppColors.error.withOpacity(0.25), width: 2),
        boxShadow: [
          BoxShadow(
            color: AppColors.error.withOpacity(0.15),
            blurRadius: 24,
            spreadRadius: 4,
          ),
        ],
      ),
      child: const Icon(Icons.close_rounded, size: 64, color: AppColors.error),
    );
  }

  Widget _rejectionReasonCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.error.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.error.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.info_outline,
                  color: AppColors.error,
                  size: 18,
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                'Rejection Reason',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            rejectionReason ??
                'Your documents could not be verified. Please ensure all documents are clear and valid.',
            style: const TextStyle(
              fontSize: 13,
              height: 1.6,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  // New: actionable tips
  Widget _tipsCard() {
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
                'Tips for resubmission',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _tipRow('Ensure your ID is fully visible with no cutoffs'),
          const SizedBox(height: 8),
          _tipRow('Use good lighting — avoid shadows or glare'),
          const SizedBox(height: 8),
          _tipRow('Upload both front and back of your ID'),
          const SizedBox(height: 8),
          _tipRow('Make sure the image is not blurry or pixelated'),
        ],
      ),
    );
  }

  Widget _tipRow(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 3),
          width: 6,
          height: 6,
          decoration: BoxDecoration(
            color: AppColors.primaryYellow,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }

  Widget _resubmitButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(
          context,
        ).pushReplacement(MaterialPageRoute(builder: (_) => const KycScreen()));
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
            Icon(Icons.refresh_rounded, size: 20, color: AppColors.black),
            SizedBox(width: 8),
            Text(
              'Resubmit Documents',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppColors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _supportButton() {
    return Container(
      width: double.infinity,
      height: 52,
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.textSecondary.withOpacity(0.2)),
      ),
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 0,
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.help_outline, size: 18, color: AppColors.textSecondary),
            SizedBox(width: 8),
            Text(
              'Contact Support',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
