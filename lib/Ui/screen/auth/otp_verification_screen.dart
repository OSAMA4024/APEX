// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:apex_investment_project/services/otp_service.dart';
// import 'package:apex_investment_project/utils/snackbar_helper.dart';
// import 'package:apex_investment_project/core/theme/appcolors.dart'
//     as theme_colors;
// import 'dart:async';
// import 'dart:io';

// class OtpVerificationScreen extends StatefulWidget {
//   final String email;

//   const OtpVerificationScreen({super.key, required this.email});

//   @override
//   State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
// }

// class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
//   final List<TextEditingController> _otpControllers = List.generate(
//     6,
//     (_) => TextEditingController(),
//   );
//   final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

//   bool _isLoading = false;
//   bool _isResending = false;
//   int _resendCooldown = 0;
//   Timer? _cooldownTimer;

//   @override
//   void dispose() {
//     _cooldownTimer?.cancel();
//     for (var controller in _otpControllers) {
//       controller.dispose();
//     }
//     for (var node in _focusNodes) {
//       node.dispose();
//     }
//     super.dispose();
//   }

//   String get _otp => _otpControllers.map((c) => c.text).join();

//   void _startCooldown() {
//     setState(() {
//       _resendCooldown = 60;
//     });
//     _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
//       setState(() {
//         if (_resendCooldown > 0) {
//           _resendCooldown--;
//         } else {
//           timer.cancel();
//         }
//       });
//     });
//   }

//   Future<void> _verifyOtp() async {
//     final otp = _otp;
//     if (otp.length != 6) {
//       SnackBarHelper.showError(context, 'Please enter complete 6-digit OTP');
//       return;
//     }

//     setState(() {
//       _isLoading = true;
//     });

//     try {
//       final result = await OtpService.verifyOtp(email: widget.email, otp: otp);

//       if (!mounted) return;

//       final success = result['success'] ?? false;
//       final message = result['message'] ?? '';

//       if (success) {
//         SnackBarHelper.showSuccess(context, 'OTP verified successfully!');
//         await Future.delayed(const Duration(milliseconds: 500));
//         if (!mounted) return;
//         Navigator.pushNamedAndRemoveUntil(context, '/login', (_) => false);
//       } else {
//         SnackBarHelper.showError(
//           context,
//           message.isNotEmpty ? message : 'Invalid OTP. Please try again.',
//         );
//         _clearOtp();
//       }
//     } on SocketException {
//       if (!mounted) return;
//       SnackBarHelper.showError(context, 'No internet connection');
//     } catch (e) {
//       if (!mounted) return;
//       SnackBarHelper.showError(context, 'An error occurred. Please try again.');
//     } finally {
//       if (mounted) {
//         setState(() {
//           _isLoading = false;
//         });
//       }
//     }
//   }

//   Future<void> _resendOtp() async {
//     if (_resendCooldown > 0) return;

//     setState(() {
//       _isResending = true;
//     });

//     try {
//       final result = await OtpService.resendOtp(email: widget.email);

//       if (!mounted) return;

//       final success = result['success'] ?? false;
//       final message = result['message'] ?? '';

//       if (success) {
//         SnackBarHelper.showSuccess(
//           context,
//           message.isNotEmpty ? message : 'OTP resent successfully!',
//         );
//         _startCooldown();
//         _clearOtp();
//       } else {
//         SnackBarHelper.showError(
//           context,
//           message.isNotEmpty ? message : 'Failed to resend OTP',
//         );
//       }
//     } on SocketException {
//       if (!mounted) return;
//       SnackBarHelper.showError(context, 'No internet connection');
//     } catch (e) {
//       if (!mounted) return;
//       SnackBarHelper.showError(context, 'An error occurred. Please try again.');
//     } finally {
//       if (mounted) {
//         setState(() {
//           _isResending = false;
//         });
//       }
//     }
//   }

//   void _clearOtp() {
//     for (var controller in _otpControllers) {
//       controller.clear();
//     }
//     _focusNodes[0].requestFocus();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: theme_colors.AppColors.backgroundDark,
//       appBar: AppBar(
//         backgroundColor: theme_colors.AppColors.backgroundDark,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(
//             Icons.arrow_back,
//             color: theme_colors.AppColors.textPrimary,
//           ),
//           onPressed: () => Navigator.pushNamedAndRemoveUntil(
//             context,
//             '/login',
//             (_) => false,
//           ),
//         ),
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 Image(
//                   image: AssetImage('assets/images/logo.png'),
//                   height: 150,
//                   width: 150,
//                 ),

//                 const SizedBox(height: 24),
//                 Text(
//                   'Verify OTP',
//                   style: TextStyle(
//                     color: theme_colors.AppColors.textPrimary,
//                     fontSize: 28,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 Text(
//                   'Enter the 6-digit code sent to',
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     color: theme_colors.AppColors.textSecondary,
//                     fontSize: 14,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   widget.email,
//                   textAlign: TextAlign.center,
//                   style: const TextStyle(
//                     color: theme_colors.AppColors.textPrimary,
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 const SizedBox(height: 40),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: List.generate(6, (index) => _buildOtpBox(index)),
//                 ),
//                 const SizedBox(height: 40),
//                 Container(
//                   width: double.infinity,
//                   height: 56,
//                   decoration: BoxDecoration(
//                     gradient: theme_colors.AppColors.surfaceGradient,

//                     borderRadius: BorderRadius.circular(16),
//                     boxShadow: [
//                       BoxShadow(
//                         color: theme_colors.AppColors.primary.withOpacity(0.4),
//                         offset: const Offset(0, 4),
//                         blurRadius: 8,
//                       ),
//                     ],
//                   ),
//                   child: Container(
//                     decoration: BoxDecoration(
//                       gradient: theme_colors.AppColors.surfaceGradient,
//                       borderRadius: BorderRadius.circular(16),
//                     ),
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         //backgroundColor: theme_colors.AppColors.primary,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                         elevation: 8,
//                         shadowColor: theme_colors.AppColors.primary.withOpacity(
//                           0.2,
//                         ),
//                       ),
//                       onPressed: _isLoading ? null : _verifyOtp,
//                       child: _isLoading
//                           ? const CircularProgressIndicator(
//                               color: theme_colors.AppColors.textPrimary,
//                             )
//                           : const Text(
//                               'Verify OTP',
//                               style: TextStyle(
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.bold,
//                                 color: theme_colors.AppColors.textPrimary,
//                               ),
//                             ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 24),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       "Didn't receive the code? ",
//                       style: TextStyle(
//                         color: theme_colors.AppColors.textSecondary,
//                         fontSize: 14,
//                       ),
//                     ),
//                     if (_resendCooldown > 0)
//                       Text(
//                         'Resend in ${_resendCooldown}s',
//                         style: TextStyle(
//                           color: theme_colors.AppColors.textSecondary,
//                           fontSize: 14,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       )
//                     else
//                       GestureDetector(
//                         onTap: _isResending ? null : _resendOtp,
//                         child: Text(
//                           _isResending ? 'Resending...' : 'Resend OTP',
//                           style: const TextStyle(
//                             color: theme_colors.AppColors.primary,
//                             fontSize: 14,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildOtpBox(int index) {
//     return SizedBox(
//       width: 48,
//       height: 56,
//       child: RawKeyboardListener(
//         focusNode: FocusNode(),
//         onKey: (RawKeyEvent event) {
//           if (event is RawKeyDownEvent &&
//               event.logicalKey == LogicalKeyboardKey.backspace) {
//             if (_otpControllers[index].text.isEmpty && index > 0) {
//               _focusNodes[index - 1].requestFocus();
//               _otpControllers[index - 1].clear();
//             }
//           }
//         },
//         child: TextField(
//           controller: _otpControllers[index],
//           focusNode: _focusNodes[index],
//           keyboardType: TextInputType.number,
//           textAlign: TextAlign.center,
//           maxLength: 1,
//           style: const TextStyle(
//             color: theme_colors.AppColors.textPrimary,
//             fontSize: 24,
//             fontWeight: FontWeight.bold,
//           ),
//           decoration: InputDecoration(
//             counterText: '',
//             filled: true,
//             fillColor: const Color(0xFF2862BA),
//             contentPadding: const EdgeInsets.all(0),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide: const BorderSide(
//                 color: theme_colors.AppColors.highlight,
//               ),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide: const BorderSide(
//                 color: theme_colors.AppColors.primary,
//                 width: 2,
//               ),
//             ),
//           ),
//           onChanged: (value) {
//             if (value.isNotEmpty && index < 5) {
//               _focusNodes[index + 1].requestFocus();
//             }
//           },
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:apex_investment_project/services/otp_service.dart';
import 'package:apex_investment_project/utils/snackbar_helper.dart';
import 'package:apex_investment_project/core/theme/appcolors.dart'
    as theme_colors;
import 'dart:async';
import 'dart:io';

class OtpVerificationScreen extends StatefulWidget {
  final String email;
  const OtpVerificationScreen({super.key, required this.email});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final List<TextEditingController> _otpControllers = List.generate(
    6,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  bool _isLoading = false;
  bool _isResending = false;
  int _resendCooldown = 0;
  Timer? _cooldownTimer;

  @override
  void dispose() {
    _cooldownTimer?.cancel();
    for (var c in _otpControllers) c.dispose();
    for (var n in _focusNodes) n.dispose();
    super.dispose();
  }

  String get _otp => _otpControllers.map((c) => c.text).join();

  void _startCooldown() {
    setState(() => _resendCooldown = 60);
    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_resendCooldown > 0)
          _resendCooldown--;
        else
          timer.cancel();
      });
    });
  }

  Future<void> _verifyOtp() async {
    final otp = _otp;
    if (otp.length != 6) {
      SnackBarHelper.showError(context, 'Please enter complete 6-digit OTP');
      return;
    }
    setState(() => _isLoading = true);
    try {
      final result = await OtpService.verifyOtp(email: widget.email, otp: otp);
      if (!mounted) return;
      if (result['success'] ?? false) {
        SnackBarHelper.showSuccess(context, 'OTP verified successfully!');
        await Future.delayed(const Duration(milliseconds: 500));
        if (!mounted) return;
        Navigator.pushNamedAndRemoveUntil(context, '/login', (_) => false);
      } else {
        SnackBarHelper.showError(
          context,
          result['message']?.isNotEmpty == true
              ? result['message']
              : 'Invalid OTP. Please try again.',
        );
        _clearOtp();
      }
    } on SocketException {
      if (!mounted) return;
      SnackBarHelper.showError(context, 'No internet connection');
    } catch (e) {
      if (!mounted) return;
      SnackBarHelper.showError(context, 'An error occurred. Please try again.');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _resendOtp() async {
    if (_resendCooldown > 0) return;
    setState(() => _isResending = true);
    try {
      final result = await OtpService.resendOtp(email: widget.email);
      if (!mounted) return;
      if (result['success'] ?? false) {
        SnackBarHelper.showSuccess(
          context,
          result['message']?.isNotEmpty == true
              ? result['message']
              : 'OTP resent successfully!',
        );
        _startCooldown();
        _clearOtp();
      } else {
        SnackBarHelper.showError(
          context,
          result['message']?.isNotEmpty == true
              ? result['message']
              : 'Failed to resend OTP',
        );
      }
    } on SocketException {
      if (!mounted) return;
      SnackBarHelper.showError(context, 'No internet connection');
    } catch (e) {
      if (!mounted) return;
      SnackBarHelper.showError(context, 'An error occurred. Please try again.');
    } finally {
      if (mounted) setState(() => _isResending = false);
    }
  }

  void _clearOtp() {
    for (var c in _otpControllers) c.clear();
    _focusNodes[0].requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: theme_colors.AppColors.backgroundDark,
      appBar: AppBar(
        backgroundColor: theme_colors.AppColors.backgroundDark,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: theme_colors.AppColors.textPrimary,
          ),
          onPressed: () => Navigator.pushNamedAndRemoveUntil(
            context,
            '/login',
            (_) => false,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Logo
              Image.asset('assets/images/logo.png', height: 150, width: 120),
              const SizedBox(height: 28),

              // Header with yellow accent bar
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 4,
                    height: 28,
                    decoration: BoxDecoration(
                      color: theme_colors.AppColors.primaryYellow,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'Verify OTP',
                    style: TextStyle(
                      color: theme_colors.AppColors.textPrimary,
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),
              const Text(
                'Enter the 6-digit code sent to',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: theme_colors.AppColors.textSecondary,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                widget.email,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: theme_colors.AppColors.primaryYellow,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 36),

              // OTP boxes
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(6, (i) => _buildOtpBox(i)),
              ),

              const SizedBox(height: 36),

              // Verify button — yellow gradient
              GestureDetector(
                onTap: _isLoading ? null : _verifyOtp,
                child: Container(
                  width: double.infinity,
                  height: 56,
                  decoration: BoxDecoration(
                    gradient: _isLoading
                        ? null
                        : const LinearGradient(
                            colors: [
                              theme_colors.AppColors.primaryYellow,
                              theme_colors.AppColors.lightYellow,
                            ],
                          ),
                    color: _isLoading ? theme_colors.AppColors.surface2 : null,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: _isLoading
                        ? null
                        : [
                            BoxShadow(
                              color: theme_colors.AppColors.primaryYellow
                                  .withOpacity(0.3),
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
                              color: theme_colors.AppColors.primaryYellow,
                            ),
                          )
                        : const Text(
                            'Verify OTP',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: theme_colors.AppColors.black,
                            ),
                          ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Resend row
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Didn't receive the code? ",
                    style: TextStyle(
                      color: theme_colors.AppColors.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                  if (_resendCooldown > 0)
                    Text(
                      'Resend in ${_resendCooldown}s',
                      style: const TextStyle(
                        color: theme_colors.AppColors.textSecondary,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    )
                  else
                    GestureDetector(
                      onTap: _isResending ? null : _resendOtp,
                      child: Text(
                        _isResending ? 'Resending...' : 'Resend OTP',
                        style: const TextStyle(
                          color: theme_colors.AppColors.primaryYellow,
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOtpBox(int index) {
    return SizedBox(
      width: 48,
      height: 56,
      child: RawKeyboardListener(
        focusNode: FocusNode(),
        onKey: (RawKeyEvent event) {
          if (event is RawKeyDownEvent &&
              event.logicalKey == LogicalKeyboardKey.backspace) {
            if (_otpControllers[index].text.isEmpty && index > 0) {
              _focusNodes[index - 1].requestFocus();
              _otpControllers[index - 1].clear();
            }
          }
        },
        child: TextField(
          controller: _otpControllers[index],
          focusNode: _focusNodes[index],
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          maxLength: 1,
          style: const TextStyle(
            color: theme_colors.AppColors.textPrimary,
            fontSize: 22,
            fontWeight: FontWeight.w800,
          ),
          decoration: InputDecoration(
            counterText: '',
            filled: true,
            fillColor: theme_colors.AppColors.surface2,
            contentPadding: EdgeInsets.zero,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: theme_colors.AppColors.textSecondary.withOpacity(0.2),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: theme_colors.AppColors.primaryYellow,
                width: 2,
              ),
            ),
          ),
          onChanged: (value) {
            if (value.isNotEmpty && index < 5) {
              _focusNodes[index + 1].requestFocus();
            }
          },
        ),
      ),
    );
  }
}
