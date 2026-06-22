// import 'package:flutter/material.dart';
// import 'package:apex_investment_project/services/auth_service.dart';
// import 'package:apex_investment_project/services/api_client.dart';
// import 'package:apex_investment_project/services/api_service.dart';
// import 'package:apex_investment_project/Ui/screen/Bottom_nav_bar_Screen.dart';
// import 'package:apex_investment_project/Ui/screen/promo_screen.dart';
// import 'package:apex_investment_project/Ui/screen/auth/forgot_password_screen.dart';
// import 'package:apex_investment_project/utils/snackbar_helper.dart';
// import 'package:apex_investment_project/core/theme/appcolors.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'dart:io';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   bool _obscurePassword = true;
//   bool _isLoading = false;
//   bool _rememberMe = false;

//   @override
//   void initState() {
//     super.initState();
//     _loadSavedCredentials();
//   }

//   Future<void> _loadSavedCredentials() async {
//     try {
//       final prefs = await SharedPreferences.getInstance();
//       final savedEmail = prefs.getString('saved_email') ?? '';
//       final savedPassword = prefs.getString('saved_password') ?? '';
//       final rememberMe = prefs.getBool('remember_me') ?? false;

//       if (rememberMe && savedEmail.isNotEmpty) {
//         setState(() {
//           _emailController.text = savedEmail;
//           _passwordController.text = savedPassword;
//           _rememberMe = rememberMe;
//         });
//       }
//     } catch (e) {
//       print('Error loading credentials: $e');
//     }
//   }

//   Future<void> _saveCredentials() async {
//     try {
//       final prefs = await SharedPreferences.getInstance();
//       if (_rememberMe) {
//         await prefs.setString('saved_email', _emailController.text.trim());
//         await prefs.setString('saved_password', _passwordController.text);
//         await prefs.setBool('remember_me', true);
//       } else {
//         await prefs.remove('saved_email');
//         await prefs.remove('saved_password');
//         await prefs.setBool('remember_me', false);
//       }
//     } catch (e) {
//       print('Error saving credentials: $e');
//     }
//   }

//   bool _isValidEmail(String email) {
//     final emailRegex = RegExp(
//       r"^[a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
//     );
//     return emailRegex.hasMatch(email);
//   }

//   bool _parseBool(dynamic value, {bool fallback = true}) {
//     if (value is bool) return value;
//     if (value is num) return value != 0;
//     if (value is String) {
//       final normalized = value.trim().toLowerCase();
//       if (normalized == 'true' || normalized == '1' || normalized == 'yes') {
//         return true;
//       }
//       if (normalized == 'false' || normalized == '0' || normalized == 'no') {
//         return false;
//       }
//     }
//     return fallback;
//   }

//   Future<void> _navigatePostLogin({
//     required String? token,
//     required String? userId,
//   }) async {
//     const homeScreen = BottomNav(initialIndex: 0);

//     if (token == null || token.isEmpty || userId == null || userId.isEmpty) {
//       if (!mounted) return;
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => homeScreen),
//       );
//       return;
//     }

//     try {
//       final banner = await BannerApiService.getFirstUnseenBanner(
//         token: token,
//         userId: userId,
//       );

//       if (!mounted) return;

//       if (banner != null) {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(
//             builder: (_) => PromoScreen(banner: banner, nextScreen: homeScreen),
//           ),
//         );
//       } else {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (_) => homeScreen),
//         );
//       }
//     } catch (_) {
//       if (!mounted) return;
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => homeScreen),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.backgroundDark,
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             const SizedBox(height: 20),
//             Padding(
//               padding: const EdgeInsets.symmetric(vertical: 4),
//               child: Column(
//                 children: [
//                   SizedBox(height: 40),
//                   Image(
//                     image: const AssetImage('assets/images/logo.png'),
//                     height: 150,
//                     width: 150,
//                   ),
//                   // const SizedBox(height: 10),
//                   const Text(
//                     'Welcome Back',
//                     style: TextStyle(
//                       color: AppColors.textPrimary,
//                       fontSize: 28,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 6),
//                   const Padding(
//                     padding: EdgeInsets.symmetric(horizontal: 40),
//                     child: Text(
//                       'Login to your account to continue.',
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         color: AppColors.textSecondary,
//                         fontSize: 13,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 20),
//             // Padding(
//             //   padding: const EdgeInsets.only(left: 15.0, right: 15.0),
//             //   child: Column(
//             //     children: [
//             //       _label('Email Address'),
//             //       _inputField(
//             //         controller: _emailController,
//             //         hint: 'name@example.com',
//             //         keyboardType: TextInputType.emailAddress,
//             //       ),
//             //       _label('Password'),
//             //       _passwordField(
//             //         controller: _passwordController,
//             //         obscure: _obscurePassword,
//             //         toggle: () {
//             //           setState(() {
//             //             _obscurePassword = !_obscurePassword;
//             //           });
//             //         },
//             //       ),
//             //       const SizedBox(height: 20),
//             //       _primaryButton(),
//             //       const SizedBox(height: 30),
//             //       GestureDetector(
//             //         onTap: () {
//             //           Navigator.pushNamed(context, '/signup');
//             //         },
//             //         child: RichText(
//             //           text: const TextSpan(
//             //             text: "Don't have an account? ",
//             //             style: TextStyle(color: mutedText),
//             //             children: [
//             //               TextSpan(
//             //                 text: 'Sign Up',
//             //                 style: TextStyle(
//             //                   color: primaryColor,
//             //                   fontWeight: FontWeight.bold,
//             //                 ),
//             //               ),
//             //             ],
//             //           ),
//             //         ),
//             //       ),
//             //       const SizedBox(height: 20),
//             //     ],
//             //   ),
//             // ),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: Container(
//                 width: 380, // max-w-md
//                 padding: EdgeInsets.all(24),
//                 decoration: BoxDecoration(
//                   gradient: AppColors.surfaceGradient,
//                   borderRadius: BorderRadius.circular(12),
//                   border: Border.all(color: AppColors.borderSoft),
//                   boxShadow: [
//                     BoxShadow(
//                       color: AppColors.primaryYellow.withOpacity(0.15),
//                       blurRadius: 40,
//                       spreadRadius: -10,
//                     ),
//                   ],
//                 ),

//                 // BoxDecoration(
//                 //   color: AppColors.surfaceDark, // same as --card
//                 //   borderRadius: BorderRadius.circular(12), // rounded-xl
//                 //   border: Border.all(color: Colors.white),
//                 //   boxShadow: [
//                 //     BoxShadow(
//                 //       color: AppColors.primary.withOpacity(
//                 //         0.15,
//                 //       ), // stat-card-glow
//                 //       blurRadius: 40,
//                 //       spreadRadius: -10,
//                 //     ),
//                 //   ],
//                 // ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     /// Email
//                     _label('Email Address'),
//                     _inputField(
//                       controller: _emailController,
//                       hint: 'admin@apex.com',
//                       keyboardType: TextInputType.emailAddress,
//                     ),

//                     //const SizedBox(height: 10),

//                     /// Password
//                     _label('Password'),
//                     _passwordField(
//                       controller: _passwordController,
//                       obscure: _obscurePassword,
//                       toggle: () {
//                         setState(() {
//                           _obscurePassword = !_obscurePassword;
//                         });
//                       },
//                     ),

//                     /// Remember Me & Forgot Password
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Flexible(
//                           child: Row(
//                             children: [
//                               SizedBox(
//                                 height: 24,
//                                 width: 24,
//                                 child: Checkbox(
//                                   value: _rememberMe,
//                                   onChanged: (value) {
//                                     setState(() {
//                                       _rememberMe = value ?? false;
//                                     });
//                                   },
//                                   activeColor: AppColors.primaryYellow,
//                                   checkColor: AppColors.black,
//                                   side: const BorderSide(
//                                     color: AppColors.textSecondary,
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(width: 8),
//                               Flexible(
//                                 child: const Text(
//                                   'Remember me',
//                                   overflow: TextOverflow.ellipsis,
//                                   style: TextStyle(
//                                     color: AppColors.textSecondary,
//                                     fontSize: 14,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         Flexible(
//                           child: TextButton(
//                             onPressed: () {
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) =>
//                                       const ForgotPasswordScreen(),
//                                 ),
//                               );
//                             },
//                             child: const Text(
//                               "Forgot password?",
//                               style: TextStyle(
//                                 color: AppColors.primaryYellow,
//                                 fontSize: 14,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),

//                     const SizedBox(height: 8),

//                     /// Button (same logic, same function)
//                     _primaryButton(),

//                     const SizedBox(height: 10),

//                     /// Signup
//                     Center(
//                       child: GestureDetector(
//                         onTap: () {
//                           Navigator.pushNamed(context, '/signup');
//                         },
//                         child: RichText(
//                           text: const TextSpan(
//                             text: "Don't have an account? ",
//                             style: TextStyle(color: AppColors.textSecondary),
//                             children: [
//                               TextSpan(
//                                 text: 'Sign Up',
//                                 style: TextStyle(
//                                   color: AppColors.primaryYellow,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _label(String text) => Padding(
//     padding: const EdgeInsets.only(bottom: 6, left: 4),
//     child: Align(
//       alignment: Alignment.centerLeft,
//       child: Text(
//         text,
//         style: const TextStyle(
//           color: AppColors.textSecondary,
//           fontSize: 14,
//           fontWeight: FontWeight.w500,
//         ),
//       ),
//     ),
//   );

//   Widget _inputField({
//     required TextEditingController controller,
//     required String hint,
//     TextInputType? keyboardType,
//   }) => Container(
//     margin: const EdgeInsets.only(bottom: 18),
//     child: TextField(
//       controller: controller,
//       keyboardType: keyboardType,
//       style: const TextStyle(color: AppColors.textPrimary),
//       decoration: _decoration(hint),
//     ),
//   );

//   Widget _passwordField({
//     required TextEditingController controller,
//     required bool obscure,
//     required VoidCallback toggle,
//   }) => Container(
//     // margin: const EdgeInsets.only(bottom: 3),
//     child: TextField(
//       controller: controller,
//       obscureText: obscure,
//       style: const TextStyle(color: AppColors.textPrimary),
//       decoration: _decoration('Password').copyWith(
//         suffixIcon: IconButton(
//           onPressed: toggle,
//           icon: Icon(
//             obscure ? Icons.visibility : Icons.visibility_off,
//             color: AppColors.textSecondary,
//           ),
//         ),
//       ),
//     ),
//   );

//   InputDecoration _decoration(String hint) => InputDecoration(
//     hintText: hint,
//     hintStyle: TextStyle(color: AppColors.textSecondary.withOpacity(0.5)),
//     filled: true,
//     //fillColor: AppColors.surfaceDark,
//     contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
//     enabledBorder: OutlineInputBorder(
//       borderRadius: BorderRadius.circular(16),
//       borderSide: const BorderSide(color: AppColors.highlight),
//     ),
//     focusedBorder: OutlineInputBorder(
//       borderRadius: BorderRadius.circular(16),
//       borderSide: const BorderSide(color: AppColors.highlight, width: 2),
//     ),
//   );

//   Widget _primaryButton() => SizedBox(
//     width: double.infinity,
//     height: 56,
//     child: Container(
//       decoration: BoxDecoration(
//         gradient: AppColors.surfaceGradient,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: AppColors.borderSoft),
//         boxShadow: [
//           BoxShadow(
//             color: const Color.fromARGB(225, 249, 215, 20).withOpacity(0.4),
//             blurRadius: 12,
//           ),
//         ],
//       ),
//       child: ElevatedButton(
//         style: ElevatedButton.styleFrom(
//           backgroundColor: Colors.transparent,
//           shadowColor: Colors.transparent,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//           elevation: 0,
//         ),
//         onPressed: _isLoading
//             ? null
//             : () async {
//                 final email = _emailController.text.trim();
//                 final password = _passwordController.text;

//                 if (email.isEmpty || password.isEmpty) {
//                   SnackBarHelper.showError(
//                     context,
//                     'Email and password are required',
//                   );
//                   return;
//                 }

//                 if (!_isValidEmail(email)) {
//                   SnackBarHelper.showError(
//                     context,
//                     'Please enter a valid email address',
//                   );
//                   return;
//                 }

//                 setState(() => _isLoading = true);

//                 try {
//                   final result = await AuthService.login(
//                     email: email,
//                     password: password,
//                   );

//                   if (!mounted) return;

//                   if (result.isEmpty) {
//                     SnackBarHelper.showError(
//                       context,
//                       'Invalid response format. Please try again.',
//                     );
//                     setState(() => _isLoading = false);
//                     return;
//                   }

//                   final success = result['success'] ?? false;
//                   final message = result['message'] ?? '';

//                   if (success) {
//                     final data = result['data'];
//                     String? token;
//                     String? userId;
//                     bool isVerified = true;

//                     if (data is Map<String, dynamic>) {
//                       token = (data['token'] ?? data['accessToken'])
//                           ?.toString();
//                       final user = data['user'];
//                       if (user is Map<String, dynamic>) {
//                         userId =
//                             (user['id'] ??
//                                     user['_id'] ??
//                                     user['userId'] ??
//                                     data['id'] ??
//                                     data['userId'] ??
//                                     data['_id'])
//                                 ?.toString();
//                         isVerified = _parseBool(
//                           user['isVerified'],
//                           fallback: true,
//                         );
//                       } else {
//                         userId = (data['userId'] ?? data['id'] ?? data['_id'])
//                             ?.toString();
//                         isVerified = _parseBool(
//                           data['isVerified'],
//                           fallback: true,
//                         );
//                       }
//                     }

//                     // Check if user is verified
//                     if (!isVerified) {
//                       SnackBarHelper.showWarning(
//                         context,
//                         'Please verify your email to continue',
//                       );
//                       await Future.delayed(const Duration(milliseconds: 300));
//                       if (!mounted) return;
//                       Navigator.pushNamedAndRemoveUntil(
//                         context,
//                         '/otp-verification',
//                         (_) => false,
//                         arguments: email,
//                       );
//                       return;
//                     }

//                     await ApiClient.saveToken(token);
//                     await ApiClient.saveUserId(userId);
//                     await _saveCredentials();

//                     SnackBarHelper.showSuccess(context, 'Login successful');

//                     await Future.delayed(const Duration(milliseconds: 300));

//                     if (!mounted) return;
//                     await _navigatePostLogin(token: token, userId: userId);
//                   } else {
//                     final statusCode = result['statusCode'] ?? 0;

//                     if (statusCode == 401 || message.contains('Invalid')) {
//                       SnackBarHelper.showError(
//                         context,
//                         'Invalid email or password',
//                       );
//                     } else if (statusCode == 403 ||
//                         message.contains('review')) {
//                       SnackBarHelper.showWarning(
//                         context,
//                         'Your account is under review',
//                       );
//                     } else if (message.contains('suspended')) {
//                       SnackBarHelper.showError(
//                         context,
//                         'Your account is suspended',
//                       );
//                     } else if (statusCode == 500) {
//                       SnackBarHelper.showError(
//                         context,
//                         'Server error. Please try again later',
//                       );
//                     } else if (message.isNotEmpty) {
//                       SnackBarHelper.showError(context, message);
//                     } else {
//                       SnackBarHelper.showError(
//                         context,
//                         'Login failed. Please try again.',
//                       );
//                     }
//                     setState(() => _isLoading = false);
//                   }
//                 } on SocketException {
//                   if (mounted) {
//                     SnackBarHelper.showError(context, 'No internet connection');
//                     setState(() => _isLoading = false);
//                   }
//                 } catch (e) {
//                   // Only show error if not already handled
//                   if (mounted) {
//                     SnackBarHelper.showError(context, 'Error: ${e.toString()}');
//                     setState(() => _isLoading = false);
//                   }
//                 }
//               },
//         child: _isLoading
//             ? const SizedBox(
//                 height: 24,
//                 width: 24,
//                 child: CircularProgressIndicator(
//                   strokeWidth: 2.5,
//                   valueColor: const AlwaysStoppedAnimation<Color>(
//                     AppColors.textPrimary,
//                   ),
//                 ),
//               )
//             : const Text(
//                 'Login',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: AppColors.textPrimary,
//                 ),
//               ),
//       ),
//     ),
//   );
// }
import 'package:flutter/material.dart';
import 'package:apex_investment_project/services/auth_service.dart';
import 'package:apex_investment_project/services/api_client.dart';
import 'package:apex_investment_project/services/api_service.dart';
import 'package:apex_investment_project/Ui/screen/Bottom_nav_bar_Screen.dart';
import 'package:apex_investment_project/Ui/screen/promo_screen.dart';
import 'package:apex_investment_project/Ui/screen/auth/forgot_password_screen.dart';
import 'package:apex_investment_project/utils/snackbar_helper.dart';
import 'package:apex_investment_project/core/theme/appcolors.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:io';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoading = false;
  bool _rememberMe = false;

  @override
  void initState() {
    super.initState();
    _loadSavedCredentials();
  }

  Future<void> _loadSavedCredentials() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedEmail = prefs.getString('saved_email') ?? '';
      final savedPassword = prefs.getString('saved_password') ?? '';
      final rememberMe = prefs.getBool('remember_me') ?? false;

      debugPrint(
        '[LoginScreen] Loading credentials - rememberMe: $rememberMe, email: $savedEmail',
      );

      if (rememberMe && savedEmail.isNotEmpty) {
        setState(() {
          _emailController.text = savedEmail;
          _passwordController.text = savedPassword;
          _rememberMe = rememberMe;
        });
        debugPrint('[LoginScreen] Credentials restored successfully');
      } else {
        debugPrint(
          '[LoginScreen] No saved credentials to restore (rememberMe: $rememberMe, emailEmpty: ${savedEmail.isEmpty})',
        );
      }
    } catch (e) {
      debugPrint('[LoginScreen] Error loading credentials: $e');
    }
  }

  Future<void> _saveCredentials() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (_rememberMe) {
        await prefs.setString('saved_email', _emailController.text.trim());
        await prefs.setString('saved_password', _passwordController.text);
        await prefs.setBool('remember_me', true);
        debugPrint(
          '[LoginScreen] Credentials saved: ${_emailController.text.trim()}',
        );
      } else {
        await prefs.remove('saved_email');
        await prefs.remove('saved_password');
        await prefs.setBool('remember_me', false);
        debugPrint('[LoginScreen] Credentials cleared (Remember Me unchecked)');
      }
    } catch (e) {
      debugPrint('[LoginScreen] Error saving credentials: $e');
    }
  }

  bool _isValidEmail(String email) {
    final emailRegex = RegExp(
      r"^[a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
    );
    return emailRegex.hasMatch(email);
  }

  bool _parseBool(dynamic value, {bool fallback = true}) {
    if (value is bool) return value;
    if (value is num) return value != 0;
    if (value is String) {
      final normalized = value.trim().toLowerCase();
      if (normalized == 'true' || normalized == '1' || normalized == 'yes')
        return true;
      if (normalized == 'false' || normalized == '0' || normalized == 'no')
        return false;
    }
    return fallback;
  }

  Future<void> _navigatePostLogin({
    required String? token,
    required String? userId,
  }) async {
    const homeScreen = BottomNav(initialIndex: 0);
    if (token == null || token.isEmpty || userId == null || userId.isEmpty) {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => homeScreen),
      );
      return;
    }
    try {
      final banner = await BannerApiService.getFirstUnseenBanner(
        token: token,
        userId: userId,
      );
      if (!mounted) return;
      if (banner != null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => PromoScreen(banner: banner, nextScreen: homeScreen),
          ),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => homeScreen),
        );
      }
    } catch (_) {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => homeScreen),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 40),

                // ── Logo ──────────────────────────────────────────
                Image.asset('assets/images/logo.png', height: 150, width: 150),
                const SizedBox(height: 18),

                // ── Heading ───────────────────────────────────────
                const Text(
                  'Welcome Back',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.4,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Login to your account to continue.',
                  style: TextStyle(
                    color: AppColors.textSecondary.withOpacity(0.8),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 36),

                // ── Card ──────────────────────────────────────────
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppColors.surface2,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: AppColors.textSecondary.withOpacity(0.15),
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryYellow.withOpacity(0.08),
                        blurRadius: 32,
                        spreadRadius: 0,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _label('Email Address'),
                      _inputField(
                        controller: _emailController,
                        hint: 'name@example.com',
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: Icons.email_outlined,
                      ),

                      _label('Password'),
                      _passwordField(),

                      const SizedBox(height: 4),

                      // Remember Me + Forgot
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              SizedBox(
                                height: 22,
                                width: 22,
                                child: Checkbox(
                                  value: _rememberMe,
                                  onChanged: (v) =>
                                      setState(() => _rememberMe = v ?? false),
                                  activeColor: AppColors.primaryYellow,
                                  checkColor: AppColors.black,
                                  side: BorderSide(
                                    color: AppColors.textSecondary.withOpacity(
                                      0.5,
                                    ),
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                'Remember me',
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                          GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const ForgotPasswordScreen(),
                              ),
                            ),
                            child: const Text(
                              'Forgot password?',
                              style: TextStyle(
                                color: AppColors.primaryYellow,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),
                      _primaryButton(),
                      const SizedBox(height: 20),

                      // Sign up link
                      Center(
                        child: GestureDetector(
                          onTap: () => Navigator.pushNamed(context, '/signup'),
                          child: RichText(
                            text: const TextSpan(
                              text: "Don't have an account? ",
                              style: TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 13,
                              ),
                              children: [
                                TextSpan(
                                  text: 'Sign Up',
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

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _label(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8, left: 2),
    child: Text(
      text,
      style: TextStyle(
        color: AppColors.textSecondary,
        fontSize: 13,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.4,
      ),
    ),
  );

  Widget _inputField({
    required TextEditingController controller,
    required String hint,
    TextInputType? keyboardType,
    IconData? prefixIcon,
  }) => Container(
    margin: const EdgeInsets.only(bottom: 18),
    child: TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(color: AppColors.textPrimary, fontSize: 15),
      decoration: _decoration(hint, prefixIcon: prefixIcon),
    ),
  );

  Widget _passwordField() => Container(
    margin: const EdgeInsets.only(bottom: 14),
    child: TextField(
      controller: _passwordController,
      obscureText: _obscurePassword,
      style: const TextStyle(color: AppColors.textPrimary, fontSize: 15),
      decoration:
          _decoration(
            'Enter your password',
            prefixIcon: Icons.lock_outline,
          ).copyWith(
            suffixIcon: IconButton(
              onPressed: () =>
                  setState(() => _obscurePassword = !_obscurePassword),
              icon: Icon(
                _obscurePassword
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: AppColors.textSecondary,
                size: 20,
              ),
            ),
          ),
    ),
  );

  InputDecoration _decoration(
    String hint, {
    IconData? prefixIcon,
  }) => InputDecoration(
    hintText: hint,
    hintStyle: TextStyle(
      color: AppColors.textSecondary.withOpacity(0.45),
      fontSize: 14,
    ),
    filled: true,
    fillColor: AppColors.backgroundDark,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    prefixIcon: prefixIcon != null
        ? Icon(
            prefixIcon,
            color: AppColors.textSecondary.withOpacity(0.5),
            size: 20,
          )
        : null,
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(
        color: AppColors.textSecondary.withOpacity(0.2),
        width: 1.5,
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: AppColors.primaryYellow, width: 1.5),
    ),
  );

  Widget _primaryButton() => SizedBox(
    width: double.infinity,
    height: 54,
    child: GestureDetector(
      onTap: _isLoading ? null : _onLoginPressed,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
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
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryYellow.withOpacity(0.35),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Center(
          child: _isLoading
              ? const SizedBox(
                  height: 22,
                  width: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.black),
                  ),
                )
              : const Text(
                  'Login',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.black,
                    letterSpacing: 0.5,
                  ),
                ),
        ),
      ),
    ),
  );

  Future<void> _onLoginPressed() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      SnackBarHelper.showError(context, 'Email and password are required');
      return;
    }
    if (!_isValidEmail(email)) {
      SnackBarHelper.showError(context, 'Please enter a valid email address');
      return;
    }

    setState(() => _isLoading = true);

    try {
      final result = await AuthService.login(email: email, password: password);

      if (!mounted) return;

      if (result.isEmpty) {
        SnackBarHelper.showError(
          context,
          'Invalid response format. Please try again.',
        );
        setState(() => _isLoading = false);
        return;
      }

      final success = result['success'] ?? false;
      final message = result['message'] ?? '';

      if (success) {
        final data = result['data'];
        String? token;
        String? userId;
        bool isVerified = true;

        if (data is Map<String, dynamic>) {
          token = (data['token'] ?? data['accessToken'])?.toString();
          final user = data['user'];
          if (user is Map<String, dynamic>) {
            userId =
                (user['id'] ??
                        user['_id'] ??
                        user['userId'] ??
                        data['id'] ??
                        data['userId'] ??
                        data['_id'])
                    ?.toString();
            isVerified = _parseBool(user['isVerified'], fallback: true);
          } else {
            userId = (data['userId'] ?? data['id'] ?? data['_id'])?.toString();
            isVerified = _parseBool(data['isVerified'], fallback: true);
          }
        }

        if (!isVerified) {
          SnackBarHelper.showWarning(
            context,
            'Please verify your email to continue',
          );
          await Future.delayed(const Duration(milliseconds: 300));
          if (!mounted) return;
          Navigator.pushNamedAndRemoveUntil(
            context,
            '/otp-verification',
            (_) => false,
            arguments: email,
          );
          return;
        }

        await ApiClient.saveToken(token);
        await ApiClient.saveUserId(userId);
        await _saveCredentials();

        SnackBarHelper.showSuccess(context, 'Login successful');
        await Future.delayed(const Duration(milliseconds: 300));

        if (!mounted) return;
        await _navigatePostLogin(token: token, userId: userId);
      } else {
        final statusCode = result['statusCode'] ?? 0;
        if (statusCode == 401 || message.contains('Invalid')) {
          SnackBarHelper.showError(context, 'Invalid email or password');
        } else if (statusCode == 403 || message.contains('review')) {
          SnackBarHelper.showWarning(context, 'Your account is under review');
        } else if (message.contains('suspended')) {
          SnackBarHelper.showError(context, 'Your account is suspended');
        } else if (statusCode == 500) {
          SnackBarHelper.showError(
            context,
            'Server error. Please try again later',
          );
        } else if (message.isNotEmpty) {
          SnackBarHelper.showError(context, message);
        } else {
          SnackBarHelper.showError(context, 'Login failed. Please try again.');
        }
        setState(() => _isLoading = false);
      }
    } on SocketException {
      if (mounted) {
        SnackBarHelper.showError(context, 'No internet connection');
        setState(() => _isLoading = false);
      }
    } catch (e) {
      if (mounted) {
        SnackBarHelper.showError(context, 'Error: ${e.toString()}');
        setState(() => _isLoading = false);
      }
    }
  }
}
