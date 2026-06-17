// import 'package:flutter/material.dart';
// import 'package:apex_investment_project/core/theme/appcolors.dart';
// import 'package:apex_investment_project/services/auth_service.dart';
// import 'package:apex_investment_project/utils/snackbar_helper.dart';
// import 'package:apex_investment_project/Ui/screen/auth/verify_forgot_password_otp_screen.dart';

// class ForgotPasswordScreen extends StatefulWidget {
//   const ForgotPasswordScreen({super.key});

//   @override
//   State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
// }

// class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
//   final _emailController = TextEditingController();
//   bool _isLoading = false;

//   @override
//   void dispose() {
//     _emailController.dispose();
//     super.dispose();
//   }

//   bool _isValidEmail(String email) {
//     final emailRegex = RegExp(
//       r"^[a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
//     );
//     return emailRegex.hasMatch(email);
//   }

//   Future<void> _sendResetLink() async {
//     final email = _emailController.text.trim();

//     if (email.isEmpty) {
//       SnackBarHelper.showError(context, 'Please enter your email address');
//       return;
//     }

//     if (!_isValidEmail(email)) {
//       SnackBarHelper.showError(context, 'Please enter a valid email address');
//       return;
//     }

//     setState(() {
//       _isLoading = true;
//     });

//     try {
//       print('[FORGOT_PASSWORD] Sending reset link for: $email');

//       final result = await AuthService.sendPasswordResetLink(email: email);

//       print('[FORGOT_PASSWORD] Response: ${result['success']}');
//       print('[FORGOT_PASSWORD] Message: ${result['message']}');

//       if (!mounted) return;

//       if (result['success'] == true) {
//         final otpExpiresInSeconds =
//             result['data']?['otpExpiresInSeconds'] ?? 600;

//         print(
//           '[FORGOT_PASSWORD] OTP sent, expires in: $otpExpiresInSeconds seconds',
//         );

//         // Navigate to OTP verification screen
//         if (mounted) {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => VerifyForgotPasswordOtpScreen(
//                 email: email,
//                 otpExpiresInSeconds: otpExpiresInSeconds,
//               ),
//             ),
//           );
//         }
//       } else {
//         final message = result['message'] ?? 'Failed to send reset link';
//         SnackBarHelper.showError(context, message);
//         print('[FORGOT_PASSWORD] Error: $message');
//       }
//     } catch (e) {
//       print('[FORGOT_PASSWORD] Exception: $e');
//       if (mounted) {
//         SnackBarHelper.showError(
//           context,
//           'An error occurred. Please try again.',
//         );
//       }
//     } finally {
//       if (mounted) {
//         setState(() {
//           _isLoading = false;
//         });
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       //backgroundColor: AppColors.backgroundDark,
//       body: SafeArea(
//         child: Stack(
//           children: [
//             // Background gradient
//             Container(
//               decoration: const BoxDecoration(color: AppColors.backgroundDark),
//             ),

//             // Content
//             SingleChildScrollView(
//               padding: const EdgeInsets.all(24),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Back button
//                   GestureDetector(
//                     onTap: () => Navigator.pop(context),
//                     child: Container(
//                       width: 40,
//                       height: 40,
//                       decoration: BoxDecoration(
//                         color: Color(0xFF2862BA).withOpacity(0.1),
//                         borderRadius: BorderRadius.circular(12),
//                         border: Border.all(
//                           color: Color(0xFF2862BA).withOpacity(0.2),
//                         ),
//                       ),
//                       child: const Icon(
//                         Icons.arrow_back,
//                         color: Colors.white,
//                         size: 20,
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 40),

//                   // Header
//                   const Text(
//                     'Forgot Password?',
//                     style: TextStyle(
//                       fontSize: 28,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),

//                   const SizedBox(height: 12),

//                   const Text(
//                     'Enter your email address and we\'ll send you a code to reset your password.',
//                     style: TextStyle(
//                       fontSize: 14,
//                       color: AppColors.textSecondary,
//                       height: 1.6,
//                     ),
//                   ),

//                   const SizedBox(height: 48),

//                   // Email Field
//                   _buildEmailField(),

//                   const SizedBox(height: 32),

//                   // Send Button
//                   _buildSendButton(),

//                   const SizedBox(height: 24),

//                   // Help Info
//                   Container(
//                     padding: const EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                         colors: [
//                           Color(0xFF2862BA).withOpacity(0.08),
//                           Color(0xFF89C8FB).withOpacity(0.08),
//                         ],
//                       ),
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(
//                         color: Color(0xFF2862BA).withOpacity(0.1),
//                       ),
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         const Row(
//                           children: [
//                             Icon(
//                               Icons.info_outline,
//                               color: Color(0xFF89C8FB),
//                               size: 18,
//                             ),
//                             SizedBox(width: 8),
//                             Text(
//                               'What happens next?',
//                               style: TextStyle(
//                                 fontSize: 13,
//                                 fontWeight: FontWeight.w600,
//                                 color: Colors.white,
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 12),
//                         Text(
//                           '1. We\'ll send a 6-digit code to your email\n2. Enter the code to verify your identity\n3. Create a new password\n4. Log in with your new password',
//                           style: TextStyle(
//                             fontSize: 12,
//                             color: AppColors.textSecondary,
//                             height: 1.8,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   const SizedBox(height: 24),

//                   // Back to login
//                   Center(
//                     child: GestureDetector(
//                       onTap: () => Navigator.pop(context),
//                       child: RichText(
//                         text: const TextSpan(
//                           text: "Remember your password? ",
//                           style: TextStyle(
//                             color: AppColors.textSecondary,
//                             fontSize: 14,
//                           ),
//                           children: [
//                             TextSpan(
//                               text: 'Back to Login',
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildEmailField() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Email Address',
//           style: TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.w600,
//             color: AppColors.textSecondary,
//           ),
//         ),
//         const SizedBox(height: 8),
//         Container(
//           decoration: BoxDecoration(
//             gradient: const LinearGradient(
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//               colors: [
//                 Color(0xFF2862BA),
//                 Color(0xFF2862BA),
//                 Color(0xFF89C8FB),
//                 Color(0xFF2862BA),
//                 Color(0xFF2862BA),
//               ],
//             ),
//             borderRadius: BorderRadius.circular(12),
//             border: Border.all(color: Colors.white.withOpacity(0.1)),
//           ),
//           padding: const EdgeInsets.all(1),
//           child: TextField(
//             controller: _emailController,
//             keyboardType: TextInputType.emailAddress,
//             enabled: !_isLoading,
//             style: const TextStyle(fontSize: 16, color: Colors.white),
//             decoration: InputDecoration(
//               hintText: 'Enter your email',
//               hintStyle: TextStyle(
//                 color: AppColors.textSecondary.withOpacity(0.6),
//               ),
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(11),
//                 borderSide: BorderSide.none,
//               ),
//               filled: true,
//               fillColor: AppColors.backgroundDark,
//               contentPadding: const EdgeInsets.symmetric(
//                 horizontal: 16,
//                 vertical: 14,
//               ),
//               suffixIcon: _emailController.text.isNotEmpty
//                   ? Icon(Icons.check_circle, color: Color(0xFF89C8FB), size: 20)
//                   : null,
//             ),
//             onChanged: (_) {
//               setState(() {});
//             },
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildSendButton() {
//     final bool isDisabled = _isLoading;

//     return Material(
//       color: Colors.transparent,
//       child: Ink(
//         decoration: BoxDecoration(
//           gradient: const LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [
//               Color(0xFF2862BA),
//               Color(0xFF2862BA),
//               Color(0xFF89C8FB),
//               Color(0xFF2862BA),
//               Color(0xFF2862BA),
//             ],
//           ),
//           borderRadius: BorderRadius.circular(999),
//           boxShadow: [
//             BoxShadow(
//               color: const Color(0xFF2862BA).withOpacity(0.35),
//               blurRadius: 7,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: InkWell(
//           borderRadius: BorderRadius.circular(999),
//           splashColor: Colors.white.withOpacity(0.1),
//           highlightColor: Colors.transparent,
//           onTap: isDisabled ? null : _sendResetLink,
//           child: Padding(
//             padding: const EdgeInsets.symmetric(vertical: 16),
//             child: Center(
//               child: _isLoading
//                   ? const SizedBox(
//                       height: 24,
//                       width: 24,
//                       child: CircularProgressIndicator(
//                         strokeWidth: 2.5,
//                         color: Colors.white,
//                       ),
//                     )
//                   : const Text(
//                       'Send OTP',
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                     ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:apex_investment_project/core/theme/appcolors.dart';
import 'package:apex_investment_project/services/auth_service.dart';
import 'package:apex_investment_project/utils/snackbar_helper.dart';
import 'package:apex_investment_project/Ui/screen/auth/verify_forgot_password_otp_screen.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  bool _isValidEmail(String email) => RegExp(
    r"^[a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
  ).hasMatch(email);

  Future<void> _sendResetLink() async {
    final email = _emailController.text.trim();
    if (email.isEmpty) {
      SnackBarHelper.showError(context, 'Please enter your email address');
      return;
    }
    if (!_isValidEmail(email)) {
      SnackBarHelper.showError(context, 'Please enter a valid email address');
      return;
    }
    setState(() => _isLoading = true);
    try {
      final result = await AuthService.sendPasswordResetLink(email: email);
      if (!mounted) return;
      if (result['success'] == true) {
        final otpExpiresInSeconds =
            result['data']?['otpExpiresInSeconds'] ?? 600;
        if (mounted) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => VerifyForgotPasswordOtpScreen(
                email: email,
                otpExpiresInSeconds: otpExpiresInSeconds,
              ),
            ),
          );
        }
      } else {
        SnackBarHelper.showError(
          context,
          result['message'] ?? 'Failed to send reset link',
        );
      }
    } catch (e) {
      if (mounted) {
        SnackBarHelper.showError(
          context,
          'An error occurred. Please try again.',
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back button — surface2 style
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: AppColors.surface2,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.textSecondary.withOpacity(0.2),
                    ),
                  ),
                  child: const Icon(
                    Icons.arrow_back,
                    color: AppColors.textPrimary,
                    size: 20,
                  ),
                ),
              ),

              const SizedBox(height: 36),

              // Header with yellow accent
              Row(
                children: [
                  Container(
                    width: 4,
                    height: 28,
                    decoration: BoxDecoration(
                      color: AppColors.primaryYellow,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'Forgot Password?',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),
              const Text(
                "Enter your email address and we'll send you a code to reset your password.",
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                  height: 1.6,
                ),
              ),

              const SizedBox(height: 40),

              // Email field
              _buildEmailField(),

              const SizedBox(height: 28),

              // Send button
              _buildSendButton(),

              const SizedBox(height: 24),

              // Info card — yellow tint
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.primaryYellow.withOpacity(0.07),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.primaryYellow.withOpacity(0.2),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(
                          Icons.info_outline,
                          color: AppColors.primaryYellow,
                          size: 18,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'What happens next?',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      '1. We\'ll send a 6-digit code to your email\n'
                      '2. Enter the code to verify your identity\n'
                      '3. Create a new password\n'
                      '4. Log in with your new password',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                        height: 1.9,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Back to login
              Center(
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: RichText(
                    text: const TextSpan(
                      text: 'Remember your password? ',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 14,
                      ),
                      children: [
                        TextSpan(
                          text: 'Back to Login',
                          style: TextStyle(
                            color: AppColors.primaryYellow,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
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

  Widget _buildEmailField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Email Address',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          enabled: !_isLoading,
          style: const TextStyle(fontSize: 15, color: AppColors.textPrimary),
          decoration: InputDecoration(
            hintText: 'Enter your email',
            hintStyle: const TextStyle(color: AppColors.textSecondary),
            prefixIcon: const Icon(
              Icons.email_outlined,
              color: AppColors.primaryYellow,
              size: 20,
            ),
            suffixIcon: _emailController.text.isNotEmpty
                ? const Icon(
                    Icons.check_circle_outline,
                    color: AppColors.success,
                    size: 20,
                  )
                : null,
            filled: true,
            fillColor: AppColors.surface2,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: AppColors.textSecondary.withOpacity(0.2),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(
                color: AppColors.primaryYellow,
                width: 1.5,
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
          ),
          onChanged: (_) => setState(() {}),
        ),
      ],
    );
  }

  Widget _buildSendButton() {
    return GestureDetector(
      onTap: _isLoading ? null : _sendResetLink,
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          gradient: _isLoading
              ? null
              : const LinearGradient(
                  colors: [AppColors.primaryYellow, AppColors.lightYellow],
                ),
          color: _isLoading ? AppColors.surface2 : null,
          borderRadius: BorderRadius.circular(16),
          boxShadow: _isLoading
              ? null
              : [
                  BoxShadow(
                    color: AppColors.primaryYellow.withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
        ),
        child: Center(
          child: _isLoading
              ? const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: AppColors.primaryYellow,
                  ),
                )
              : const Text(
                  'Send OTP',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppColors.black,
                  ),
                ),
        ),
      ),
    );
  }
}
