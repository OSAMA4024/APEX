// import 'package:flutter/material.dart';
// import 'package:apex_investment_project/core/theme/appcolors.dart';
// import 'package:apex_investment_project/services/auth_service.dart';
// import 'package:apex_investment_project/utils/snackbar_helper.dart';
// import 'package:apex_investment_project/Ui/screen/auth/reset_password_screen.dart';

// class VerifyForgotPasswordOtpScreen extends StatefulWidget {
//   final String email;
//   final int otpExpiresInSeconds;

//   const VerifyForgotPasswordOtpScreen({
//     super.key,
//     required this.email,
//     required this.otpExpiresInSeconds,
//   });

//   @override
//   State<VerifyForgotPasswordOtpScreen> createState() =>
//       _VerifyForgotPasswordOtpScreenState();
// }

// class _VerifyForgotPasswordOtpScreenState
//     extends State<VerifyForgotPasswordOtpScreen> {
//   final _otpController = TextEditingController();
//   bool _isLoading = false;
//   int _remainingSeconds = 0;
//   late int _totalSeconds;

//   @override
//   void initState() {
//     super.initState();
//     _totalSeconds = widget.otpExpiresInSeconds;
//     _remainingSeconds = _totalSeconds;
//     _startTimer();
//   }

//   void _startTimer() {
//     Future.delayed(const Duration(seconds: 1), () {
//       if (mounted) {
//         setState(() {
//           _remainingSeconds--;
//         });
//         if (_remainingSeconds > 0) {
//           _startTimer();
//         }
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _otpController.dispose();
//     super.dispose();
//   }

//   String _formatTime(int seconds) {
//     final minutes = seconds ~/ 60;
//     final secs = seconds % 60;
//     return '$minutes:${secs.toString().padLeft(2, '0')}';
//   }

//   Future<void> _verifyOtp() async {
//     final otp = _otpController.text.trim();

//     if (otp.isEmpty) {
//       SnackBarHelper.showError(context, 'Please enter the OTP');
//       return;
//     }

//     if (otp.length != 6) {
//       SnackBarHelper.showError(context, 'OTP must be 6 digits');
//       return;
//     }

//     if (!RegExp(r'^\d+$').hasMatch(otp)) {
//       SnackBarHelper.showError(context, 'OTP must contain only digits');
//       return;
//     }

//     setState(() {
//       _isLoading = true;
//     });

//     try {
//       print('[VERIFY_FORGOT_OTP] Verifying OTP for: ${widget.email}');

//       final result = await AuthService.verifyForgotPasswordOtp(
//         email: widget.email,
//         otp: otp,
//       );

//       print('[VERIFY_FORGOT_OTP] Response: ${result['success']}');
//       print('[VERIFY_FORGOT_OTP] Message: ${result['message']}');

//       if (!mounted) return;

//       if (result['success'] == true) {
//         final resetSessionToken = result['data']?['resetSessionToken'] ?? '';

//         print('[VERIFY_FORGOT_OTP] Reset token received');

//         if (resetSessionToken.isEmpty) {
//           SnackBarHelper.showError(
//             context,
//             'Failed to get reset session. Please try again.',
//           );
//           return;
//         }

//         // Navigate to reset password screen
//         if (mounted) {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => ResetPasswordScreen(
//                 email: widget.email,
//                 resetSessionToken: resetSessionToken,
//               ),
//             ),
//           );
//         }
//       } else {
//         final message = result['message'] ?? 'OTP verification failed';
//         SnackBarHelper.showError(context, message);
//       }
//     } catch (e) {
//       print('[VERIFY_FORGOT_OTP] Exception: $e');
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
//     final isExpired = _remainingSeconds <= 0;

//     return Scaffold(
//       backgroundColor: AppColors.backgroundDark,
//       body: SafeArea(
//         child: Stack(
//           children: [
//             // Background gradient
//             Container(
//               decoration: const BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                   colors: [Color.fromARGB(255, 0, 0, 0)],
//                 ),
//               ),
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
//                     'Verify OTP',
//                     style: TextStyle(
//                       fontSize: 28,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),

//                   const SizedBox(height: 12),

//                   Text(
//                     'We\'ve sent a 6-digit code to\n${widget.email}',
//                     style: const TextStyle(
//                       fontSize: 14,
//                       color: AppColors.textSecondary,
//                       height: 1.6,
//                     ),
//                   ),

//                   const SizedBox(height: 48),

//                   // OTP Input
//                   _buildOtpInput(),

//                   const SizedBox(height: 16),

//                   // Timer
//                   _buildTimerSection(isExpired),

//                   const SizedBox(height: 32),

//                   // Verify Button
//                   _buildVerifyButton(isExpired),

//                   const SizedBox(height: 24),

//                   // Back to login
//                   Center(
//                     child: GestureDetector(
//                       onTap: () => Navigator.pop(context),
//                       child: RichText(
//                         text: const TextSpan(
//                           text: "Didn't receive code? ",
//                           style: TextStyle(
//                             color: AppColors.textSecondary,
//                             fontSize: 14,
//                           ),
//                           children: [
//                             TextSpan(
//                               text: 'Resend',
//                               style: TextStyle(
//                                 color: Color(0xFF89C8FB),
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

//   Widget _buildOtpInput() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Enter OTP',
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
//             controller: _otpController,
//             keyboardType: TextInputType.number,
//             maxLength: 6,
//             textAlign: TextAlign.center,
//             enabled: !_isLoading,
//             style: const TextStyle(
//               fontSize: 24,
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//               letterSpacing: 8,
//             ),
//             decoration: InputDecoration(
//               hintText: '000000',
//               hintStyle: TextStyle(
//                 color: AppColors.textSecondary.withOpacity(0.4),
//                 letterSpacing: 8,
//               ),
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(11),
//                 borderSide: BorderSide.none,
//               ),
//               filled: true,
//               fillColor: AppColors.backgroundDark,
//               contentPadding: const EdgeInsets.symmetric(vertical: 16),
//               counterText: '',
//             ),
//             onChanged: (_) {
//               setState(() {});
//             },
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildTimerSection(bool isExpired) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [
//             (isExpired ? Colors.red : Color(0xFF2862BA)).withOpacity(0.08),
//             (isExpired ? Colors.red : Color(0xFF89C8FB)).withOpacity(0.08),
//           ],
//         ),
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(
//           color: (isExpired ? Colors.red : Color(0xFF2862BA)).withOpacity(0.1),
//         ),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             isExpired ? 'OTP Expired' : 'Code expires in',
//             style: TextStyle(
//               fontSize: 14,
//               color: isExpired ? Colors.red : AppColors.textSecondary,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//           Text(
//             _formatTime(_remainingSeconds),
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//               color: isExpired ? Colors.red : const Color(0xFF89C8FB),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // Widget _buildVerifyButton(bool isExpired) {
//   //   return Container(
//   //     decoration: BoxDecoration(
//   //       gradient: const LinearGradient(
//   //         begin: Alignment.topLeft,
//   //         end: Alignment.bottomRight,
//   //         colors: [
//   //           Color(0xFF2862BA),
//   //           Color(0xFF2862BA),
//   //           Color(0xFF89C8FB),
//   //           Color(0xFF2862BA),
//   //           Color(0xFF2862BA),
//   //         ],
//   //       ),
//   //       borderRadius: BorderRadius.circular(999),
//   //       boxShadow: [
//   //         BoxShadow(
//   //           color: Color(0xFF2862BA).withOpacity(0.35),
//   //           blurRadius: 7,
//   //           offset: const Offset(0, 4),
//   //         ),
//   //       ],
//   //     ),
//   //     child: ElevatedButton(
//   //       style:
//   //           ElevatedButton.styleFrom(
//   //             backgroundColor: Colors.transparent,
//   //             shadowColor: Colors.transparent,
//   //             surfaceTintColor: Colors.transparent, // important
//   //             shape: RoundedRectangleBorder(
//   //               borderRadius: BorderRadius.circular(999),
//   //             ),
//   //             padding: const EdgeInsets.symmetric(vertical: 16),
//   //             elevation: 0,
//   //           ).copyWith(
//   //             overlayColor: MaterialStateProperty.all(
//   //               Colors.transparent,
//   //             ), // 🔥 remove white effect
//   //           ),

//   //       onPressed: _isLoading || _otpController.text.length != 6 || isExpired
//   //           ? null
//   //           : _verifyOtp,
//   //       child: SizedBox(
//   //         width: double.infinity,
//   //         child: _isLoading
//   //             ? const SizedBox(
//   //                 height: 24,
//   //                 child: CircularProgressIndicator(
//   //                   strokeWidth: 2.5,
//   //                   color: Colors.white,
//   //                 ),
//   //               )
//   //             : Text(
//   //                 isExpired ? 'OTP Expired' : 'Verify OTP',
//   //                 style: const TextStyle(
//   //                   fontSize: 16,
//   //                   fontWeight: FontWeight.bold,
//   //                   color: Colors.white,
//   //                 ),
//   //                 textAlign: TextAlign.center,
//   //               ),
//   //       ),
//   //     ),
//   //   );
//   // }

//   Widget _buildVerifyButton(bool isExpired) {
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
//               color: Color(0xFF2862BA).withOpacity(0.35),
//               blurRadius: 7,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: InkWell(
//           borderRadius: BorderRadius.circular(999),
//           splashColor: Colors.white.withOpacity(0.1), // soft effect
//           highlightColor: Colors.transparent, // remove oval
//           onTap: _isLoading || _otpController.text.length != 6 || isExpired
//               ? null
//               : _verifyOtp,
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
//                   : Text(
//                       isExpired ? 'OTP Expired' : 'Verify OTP',
//                       style: const TextStyle(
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
import 'package:apex_investment_project/Ui/screen/auth/reset_password_screen.dart';

class VerifyForgotPasswordOtpScreen extends StatefulWidget {
  final String email;
  final int otpExpiresInSeconds;

  const VerifyForgotPasswordOtpScreen({
    super.key,
    required this.email,
    required this.otpExpiresInSeconds,
  });

  @override
  State<VerifyForgotPasswordOtpScreen> createState() =>
      _VerifyForgotPasswordOtpScreenState();
}

class _VerifyForgotPasswordOtpScreenState
    extends State<VerifyForgotPasswordOtpScreen> {
  final _otpController = TextEditingController();
  bool _isLoading = false;
  int _remainingSeconds = 0;
  late int _totalSeconds;

  @override
  void initState() {
    super.initState();
    _totalSeconds = widget.otpExpiresInSeconds;
    _remainingSeconds = _totalSeconds;
    _startTimer();
  }

  void _startTimer() {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() => _remainingSeconds--);
        if (_remainingSeconds > 0) _startTimer();
      }
    });
  }

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  String _formatTime(int seconds) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return '$m:${s.toString().padLeft(2, '0')}';
  }

  Future<void> _verifyOtp() async {
    final otp = _otpController.text.trim();
    if (otp.isEmpty) {
      SnackBarHelper.showError(context, 'Please enter the OTP');
      return;
    }
    if (otp.length != 6) {
      SnackBarHelper.showError(context, 'OTP must be 6 digits');
      return;
    }
    if (!RegExp(r'^\d+$').hasMatch(otp)) {
      SnackBarHelper.showError(context, 'OTP must contain only digits');
      return;
    }
    setState(() => _isLoading = true);
    try {
      final result = await AuthService.verifyForgotPasswordOtp(
        email: widget.email,
        otp: otp,
      );
      if (!mounted) return;
      if (result['success'] == true) {
        final resetSessionToken = result['data']?['resetSessionToken'] ?? '';
        if (resetSessionToken.isEmpty) {
          SnackBarHelper.showError(
            context,
            'Failed to get reset session. Please try again.',
          );
          return;
        }
        if (mounted) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ResetPasswordScreen(
                email: widget.email,
                resetSessionToken: resetSessionToken,
              ),
            ),
          );
        }
      } else {
        SnackBarHelper.showError(
          context,
          result['message'] ?? 'OTP verification failed',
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
    final isExpired = _remainingSeconds <= 0;
    final progress = _totalSeconds > 0
        ? _remainingSeconds / _totalSeconds
        : 0.0;

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back button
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

              // Header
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
                    'Verify OTP',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),
              Text(
                "We've sent a 6-digit code to\n${widget.email}",
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                  height: 1.6,
                ),
              ),

              const SizedBox(height: 36),

              // OTP input field
              _buildOtpInput(isExpired),

              const SizedBox(height: 16),

              // Timer with progress bar
              _buildTimerSection(isExpired, progress),

              const SizedBox(height: 32),

              // Verify button
              _buildVerifyButton(isExpired),

              const SizedBox(height: 24),

              // Resend link
              Center(
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: RichText(
                    text: const TextSpan(
                      text: "Didn't receive code? ",
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 14,
                      ),
                      children: [
                        TextSpan(
                          text: 'Resend',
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

  Widget _buildOtpInput(bool isExpired) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Enter OTP',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _otpController,
          keyboardType: TextInputType.number,
          maxLength: 6,
          textAlign: TextAlign.center,
          enabled: !_isLoading && !isExpired,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
            letterSpacing: 10,
          ),
          decoration: InputDecoration(
            counterText: '',
            hintText: '------',
            hintStyle: TextStyle(
              color: AppColors.textSecondary.withOpacity(0.4),
              letterSpacing: 8,
            ),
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
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: AppColors.error.withOpacity(0.3)),
            ),
            contentPadding: const EdgeInsets.symmetric(vertical: 18),
          ),
        ),
      ],
    );
  }

  Widget _buildTimerSection(bool isExpired, double progress) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              isExpired ? 'OTP Expired' : 'Expires in',
              style: TextStyle(
                fontSize: 12,
                color: isExpired ? AppColors.error : AppColors.textSecondary,
              ),
            ),
            Text(
              isExpired ? '0:00' : _formatTime(_remainingSeconds),
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: isExpired
                    ? AppColors.error
                    : _remainingSeconds < 60
                    ? AppColors.error
                    : AppColors.primaryYellow,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: isExpired ? 0 : progress,
            minHeight: 4,
            backgroundColor: AppColors.textSecondary.withOpacity(0.1),
            valueColor: AlwaysStoppedAnimation<Color>(
              _remainingSeconds < 60
                  ? AppColors.error
                  : AppColors.primaryYellow,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildVerifyButton(bool isExpired) {
    final disabled = _isLoading || isExpired;
    return GestureDetector(
      onTap: disabled ? null : _verifyOtp,
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          gradient: disabled
              ? null
              : const LinearGradient(
                  colors: [AppColors.primaryYellow, AppColors.lightYellow],
                ),
          color: disabled ? AppColors.surface2 : null,
          borderRadius: BorderRadius.circular(16),
          boxShadow: disabled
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
              : Text(
                  isExpired ? 'OTP Expired — Go Back' : 'Verify OTP',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: disabled ? AppColors.textSecondary : AppColors.black,
                  ),
                ),
        ),
      ),
    );
  }
}
