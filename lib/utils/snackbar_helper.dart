// import 'package:flutter/material.dart';

// class AppColors {
//   static const Color primaryColor = Color(0xFFEA2A33);
//   static const Color successColor = Color(0xFF4CAF50);
//   static const Color errorColor = Color(0xFFEA2A33);
//   static const Color warningColor = Color(0xFFFFA726);
//   static const Color infoColor = Color(0xFF2196F3);
//   static const Color bgDark = Color(0xFF181111);
// }

// class SnackBarHelper {
//   static void showSuccess(BuildContext context, String message) {
//     _showSnackBar(
//       context,
//       message,
//       backgroundColor: AppColors.successColor,
//       icon: Icons.check_circle,
//     );
//   }

//   static void showError(BuildContext context, String message) {
//     _showSnackBar(
//       context,
//       message,
//       backgroundColor: AppColors.errorColor,
//       icon: Icons.error,
//     );
//   }

//   static void showWarning(BuildContext context, String message) {
//     _showSnackBar(
//       context,
//       message,
//       backgroundColor: AppColors.warningColor,
//       icon: Icons.warning,
//     );
//   }

//   static void showInfo(BuildContext context, String message) {
//     _showSnackBar(
//       context,
//       message,
//       backgroundColor: AppColors.infoColor,
//       icon: Icons.info,
//     );
//   }

//   static void _showSnackBar(
//     BuildContext context,
//     String message, {
//     required Color backgroundColor,
//     IconData? icon,
//   }) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Row(
//           children: [
//             if (icon != null) ...[
//               Icon(icon, color: Colors.white, size: 20),
//               const SizedBox(width: 12),
//             ],
//             Expanded(
//               child: Text(
//                 message,
//                 style: const TextStyle(color: Colors.white, fontSize: 14),
//               ),
//             ),
//           ],
//         ),
//         backgroundColor: backgroundColor,
//         behavior: SnackBarBehavior.floating,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         margin: const EdgeInsets.all(16),
//         duration: const Duration(seconds: 3),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:apex_investment_project/core/theme/appcolors.dart';

class SnackBarHelper {
  static void showSuccess(BuildContext context, String message) {
    _showSnackBar(
      context,
      message,
      backgroundColor: AppColors.success,
      icon: Icons.check_circle,
    );
  }

  static void showError(BuildContext context, String message) {
    _showSnackBar(
      context,
      message,
      backgroundColor: AppColors.error,
      icon: Icons.error,
    );
  }

  static void showWarning(BuildContext context, String message) {
    _showSnackBar(
      context,
      message,
      backgroundColor: AppColors.warning,
      icon: Icons.warning,
    );
  }

  static void showInfo(BuildContext context, String message) {
    _showSnackBar(
      context,
      message,
      backgroundColor: AppColors.info,
      icon: Icons.info,
    );
  }

  static void _showSnackBar(
    BuildContext context,
    String message, {
    required Color backgroundColor,
    IconData? icon,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        elevation: 8,
        backgroundColor: Colors.transparent,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 3),
        content: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: backgroundColor.withOpacity(0.95),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: backgroundColor.withOpacity(0.35),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            children: [
              if (icon != null) ...[
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.textPrimary.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: AppColors.textPrimary, size: 20),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Text(
                  message,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
