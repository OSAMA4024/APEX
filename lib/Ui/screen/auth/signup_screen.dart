// import 'package:flutter/material.dart';
// import 'package:apex_investment_project/services/auth_service.dart';
// import 'package:flutter/services.dart';
// import 'package:intl_phone_field/country_picker_dialog.dart';
// import 'package:intl_phone_field/intl_phone_field.dart';
// import 'package:apex_investment_project/utils/snackbar_helper.dart';
// import 'package:apex_investment_project/core/theme/appcolors.dart'
//     as app_colors;
// import 'dart:io'; // For SocketException
// import 'package:image_picker/image_picker.dart';

// class SignupScreen extends StatefulWidget {
//   const SignupScreen({super.key});

//   @override
//   State<SignupScreen> createState() => _SignupScreenState();
// }

// class _SignupScreenState extends State<SignupScreen> {
//   final _nameController = TextEditingController();
//   final _emailController = TextEditingController();
//   final _phoneController = TextEditingController();
//   final _referralCodeController = TextEditingController();
//   final _passwordController = TextEditingController();
//   final _confirmPasswordController = TextEditingController();
//   File? _profileImage;

//   bool _obscurePassword = true;
//   bool _obscureConfirmPassword = true;

//   // Validation helpers
//   bool _isValidEmail(String email) {
//     final emailRegex = RegExp(
//       r"^[a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
//     );
//     return emailRegex.hasMatch(email);
//   }

//   void _clearForm() {
//     _nameController.clear();
//     _emailController.clear();
//     _phoneController.clear();
//     _referralCodeController.clear();
//     _passwordController.clear();
//     _confirmPasswordController.clear();
//     _profileImage = null;
//   }

//   Future<void> _pickProfileImage() async {
//     final picker = ImagePicker();
//     final picked = await picker.pickImage(
//       source: ImageSource.gallery,
//       imageQuality: 85,
//     );
//     if (picked == null) return;
//     setState(() {
//       _profileImage = File(picked.path);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: app_colors.AppColors.backgroundDark,
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               /// 🔹 Top Bar
//               Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 4),
//                 child: Column(
//                   children: [
//                     Image(
//                       image: AssetImage('assets/images/logo.png'),
//                       height: 150,
//                       width: 150,
//                     ),

//                     const Text(
//                       'Get Started',
//                       style: TextStyle(
//                         color: app_colors.AppColors.textPrimary,
//                         fontSize: 28,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(height: 10),

//               /// 🔹 Hero Section

//               /// 🔹 Form
//               Padding(
//                 padding: const EdgeInsets.only(left: 15.0, right: 15.0),
//                 child: Column(
//                   children: [
//                     _label('Full Name'),
//                     _inputField(
//                       controller: _nameController,
//                       hint: 'Enter your full name',
//                       keyboardType: TextInputType.name,
//                     ),

//                     _label('Email Address'),
//                     _inputField(
//                       controller: _emailController,
//                       hint: 'name@example.com',
//                       keyboardType: TextInputType.emailAddress,
//                     ),

//                     _label('Phone Number'),
//                     Container(
//                       margin: const EdgeInsets.only(bottom: 18),
//                       child: IntlPhoneField(
//                         style: const TextStyle(
//                           color: app_colors.AppColors.textPrimary,
//                           fontSize: 16,
//                         ),

//                         initialCountryCode: 'PK',

//                         dropdownTextStyle: const TextStyle(
//                           color: app_colors.AppColors.textPrimary,
//                           fontSize: 16,
//                           fontWeight: FontWeight.w500,
//                         ),

//                         // ⭐ IMPORTANT PART
//                         pickerDialogStyle: PickerDialogStyle(
//                           backgroundColor: Color(
//                             0xFF0F2A4A,
//                           ), // dialog background
//                           countryCodeStyle: TextStyle(
//                             color: app_colors.AppColors.textPrimary,
//                           ),
//                           countryNameStyle: TextStyle(
//                             color: app_colors.AppColors.textPrimary,
//                           ),
//                           searchFieldInputDecoration: InputDecoration(
//                             hintText: 'Search country',
//                             hintStyle: TextStyle(
//                               color: app_colors.AppColors.textMuted,
//                             ),
//                             filled: true,
//                             fillColor: app_colors.AppColors.surface2,
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(12),
//                               borderSide: BorderSide.none,
//                             ),
//                           ),
//                         ),

//                         decoration: _decoration(
//                           'Phone Number',
//                         ).copyWith(counterText: ''),

//                         onChanged: (phone) {
//                           _phoneController.text = phone.completeNumber;
//                         },
//                       ),
//                     ),

//                     _label('Profile Picture'),
//                     _profilePicturePicker(),

//                     _label('Referral Code '),
//                     _inputField(
//                       controller: _referralCodeController,
//                       hint: 'Enter referral code',
//                       keyboardType: TextInputType.text,
//                     ),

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

//                     _label('Confirm Password'),
//                     _passwordField(
//                       controller: _confirmPasswordController,
//                       obscure: _obscureConfirmPassword,
//                       toggle: () {
//                         setState(() {
//                           _obscureConfirmPassword = !_obscureConfirmPassword;
//                         });
//                       },
//                     ),

//                     const SizedBox(height: 20),

//                     _primaryButton(),

//                     const SizedBox(height: 30),

//                     /// Footer
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.pushNamed(context, '/login');
//                       },
//                       child: RichText(
//                         text: const TextSpan(
//                           text: 'Already have an account? ',
//                           style: TextStyle(
//                             color: app_colors.AppColors.textSecondary,
//                           ),
//                           children: [
//                             TextSpan(
//                               text: 'Login',
//                               style: TextStyle(
//                                 color: app_colors.AppColors.primary,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),

//                     const SizedBox(height: 20),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   /// 🔹 Shared Widgets (same as login)
//   Widget _label(String text) => Padding(
//     padding: const EdgeInsets.only(bottom: 6, left: 4),
//     child: Align(
//       alignment: Alignment.centerLeft,
//       child: Text(
//         text,
//         style: const TextStyle(
//           color: app_colors.AppColors.textSecondary,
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
//     List<TextInputFormatter>? inputFormatters,
//   }) => Container(
//     margin: const EdgeInsets.only(bottom: 18),
//     child: TextField(
//       controller: controller,
//       keyboardType: keyboardType,
//       inputFormatters: inputFormatters,
//       style: const TextStyle(color: app_colors.AppColors.textPrimary),
//       decoration: _decoration(hint),
//     ),
//   );

//   Widget _passwordField({
//     required TextEditingController controller,
//     required bool obscure,
//     required VoidCallback toggle,
//   }) => Container(
//     margin: const EdgeInsets.only(bottom: 18),
//     child: TextField(
//       controller: controller,
//       obscureText: obscure,
//       style: const TextStyle(color: app_colors.AppColors.textPrimary),
//       decoration: _decoration('Password').copyWith(
//         suffixIcon: IconButton(
//           onPressed: toggle,
//           icon: Icon(
//             obscure ? Icons.visibility : Icons.visibility_off,
//             color: app_colors.AppColors.textSecondary,
//           ),
//         ),
//       ),
//     ),
//   );

//   InputDecoration _decoration(String hint) => InputDecoration(
//     hintText: hint,
//     hintStyle: TextStyle(
//       color: app_colors.AppColors.textSecondary.withOpacity(0.5),
//     ),
//     filled: true,
//     fillColor: app_colors.AppColors.surface2,
//     contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
//     enabledBorder: OutlineInputBorder(
//       borderRadius: BorderRadius.circular(16),
//       borderSide: const BorderSide(color: app_colors.AppColors.highlight),
//     ),
//     focusedBorder: OutlineInputBorder(
//       borderRadius: BorderRadius.circular(16),
//       borderSide: const BorderSide(color: app_colors.AppColors.primary),
//     ),
//     prefixStyle: const TextStyle(
//       color: Color.fromARGB(255, 0, 0, 0),
//       fontSize: 16,
//     ),
//   );

//   Widget _primaryButton() => Container(
//     decoration: BoxDecoration(
//       gradient: app_colors.AppColors.surfaceGradient,
//       borderRadius: BorderRadius.circular(16),
//       boxShadow: [
//         BoxShadow(
//           color: app_colors.AppColors.primary.withOpacity(0.4),
//           blurRadius: 8,
//           offset: const Offset(0, 4),
//         ),
//       ],
//     ),
//     width: double.infinity,
//     height: 56,
//     child: ElevatedButton(
//       style: ElevatedButton.styleFrom(
//         // backgroundColor: app_colors.AppColors.primary,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         elevation: 8,
//         shadowColor: app_colors.AppColors.primary.withOpacity(0.4),
//       ),
//       onPressed: () async {
//         final fullName = _nameController.text.trim();
//         final email = _emailController.text.trim();
//         final phone = _phoneController.text.trim();
//         final referralCode = _referralCodeController.text.trim();
//         final password = _passwordController.text;
//         final confirmPassword = _confirmPasswordController.text;

//         // Field validations
//         if (fullName.isEmpty ||
//             email.isEmpty ||
//             phone.isEmpty ||
//             password.isEmpty ||
//             confirmPassword.isEmpty) {
//           SnackBarHelper.showError(context, 'All fields are required');
//           return;
//         }
//         if (_profileImage == null) {
//           SnackBarHelper.showError(context, 'Profile picture is required');
//           return;
//         }
//         if (fullName.length < 3) {
//           SnackBarHelper.showError(
//             context,
//             'Full name must be at least 3 characters',
//           );
//           return;
//         }
//         if (!_isValidEmail(email)) {
//           SnackBarHelper.showError(
//             context,
//             'Please enter a valid email address',
//           );
//           return;
//         }
//         if (password.length < 8) {
//           SnackBarHelper.showError(
//             context,
//             'Password must be at least 8 characters',
//           );
//           return;
//         }
//         if (password != confirmPassword) {
//           SnackBarHelper.showError(context, 'Passwords do not match');
//           return;
//         }

//         try {
//           final result = await AuthService.signup(
//             profilePicture: _profileImage!,
//             fullName: fullName,
//             email: email,
//             phoneNumber: phone,
//             password: password,
//             confirmPassword: confirmPassword,
//             role: 'user',
//             isVerified: false,
//             referralCode: referralCode.isNotEmpty ? referralCode : null,
//           );

//           final statusCode = result['status'] ?? result['statusCode'] ?? 0;
//           final success = result['success'] ?? false;
//           final message = result['message'] ?? result['error'] ?? '';

//           if (success && (statusCode == 200 || statusCode == 201)) {
//             SnackBarHelper.showSuccess(
//               context,
//               'Account created successfully! Please verify your email.',
//             );
//             _clearForm();
//             if (!mounted) return;
//             Navigator.pushNamed(context, '/otp-verification', arguments: email);
//             return;
//           }

//           if (message.toString().isNotEmpty) {
//             SnackBarHelper.showError(context, message.toString());
//           } else {
//             SnackBarHelper.showError(
//               context,
//               'Something went wrong. Please try again later',
//             );
//           }
//         } on SocketException {
//           SnackBarHelper.showError(context, 'No internet connection');
//         } catch (_) {
//           SnackBarHelper.showError(
//             context,
//             'Something went wrong. Please try again later',
//           );
//         }
//       },
//       child: const Text(
//         'Create Account',
//         style: TextStyle(
//           fontSize: 18,
//           fontWeight: FontWeight.bold,
//           color: app_colors.AppColors.textPrimary,
//         ),
//       ),
//     ),
//   );

//   Widget _profilePicturePicker() => Container(
//     margin: const EdgeInsets.only(bottom: 18),
//     padding: const EdgeInsets.all(12),
//     decoration: BoxDecoration(
//       gradient: app_colors.AppColors.surfaceGradient,
//       borderRadius: BorderRadius.circular(16),
//       border: Border.all(color: app_colors.AppColors.highlight),
//     ),
//     child: Row(
//       children: [
//         CircleAvatar(
//           radius: 28,
//           backgroundColor: app_colors.AppColors.primaryYellow,
//           backgroundImage: _profileImage != null
//               ? FileImage(_profileImage!)
//               : null,
//           child: _profileImage == null
//               ? const Icon(
//                   Icons.person,
//                   color: app_colors.AppColors.black,
//                   size: 28,
//                 )
//               : null,
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: Text(
//             _profileImage == null ? 'No image selected' : 'Image selected',
//             style: const TextStyle(
//               color: app_colors.AppColors.textSecondary,
//               fontSize: 14,
//             ),
//           ),
//         ),
//         TextButton.icon(
//           onPressed: _pickProfileImage,
//           icon: const Icon(
//             Icons.upload,
//             color: app_colors.AppColors.black,
//             size: 18,
//           ),
//           label: const Text(
//             'Upload',
//             style: TextStyle(
//               color: app_colors.AppColors.black,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//       ],
//     ),
//   );

//   // ...existing code...
// }
import 'package:flutter/material.dart';
import 'package:apex_investment_project/services/auth_service.dart';
import 'package:flutter/services.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:apex_investment_project/utils/snackbar_helper.dart';
import 'package:apex_investment_project/core/theme/appcolors.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _referralCodeController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  File? _profileImage;

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  bool _isValidEmail(String email) {
    final emailRegex = RegExp(
      r"^[a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
    );
    return emailRegex.hasMatch(email);
  }

  void _clearForm() {
    _nameController.clear();
    _emailController.clear();
    _phoneController.clear();
    _referralCodeController.clear();
    _passwordController.clear();
    _confirmPasswordController.clear();
    setState(() => _profileImage = null);
  }

  Future<void> _pickProfileImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (picked == null) return;
    setState(() => _profileImage = File(picked.path));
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
                const SizedBox(height: 32),

                // ── Logo ──────────────────────────────────────────
                Image.asset('assets/images/logo.png', height: 150, width: 150),
                const SizedBox(height: 18),

                // ── Heading ───────────────────────────────────────
                const Text(
                  'Get Started',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.4,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Create your account to begin investing.',
                  style: TextStyle(
                    color: AppColors.textSecondary.withOpacity(0.8),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 28),

                // ── Form Card ─────────────────────────────────────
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
                      _label('Full Name'),
                      _inputField(
                        controller: _nameController,
                        hint: 'Enter your full name',
                        keyboardType: TextInputType.name,
                        prefixIcon: Icons.person_outline,
                      ),

                      _label('Email Address'),
                      _inputField(
                        controller: _emailController,
                        hint: 'name@example.com',
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: Icons.email_outlined,
                      ),

                      _label('Phone Number'),
                      _phoneField(),

                      _label('Profile Picture'),
                      _profilePicturePicker(),

                      _label('Referral Code '),
                      _inputField(
                        controller: _referralCodeController,
                        hint: 'Enter referral code',
                        keyboardType: TextInputType.text,
                        prefixIcon: Icons.card_giftcard_outlined,
                      ),

                      _label('Password'),
                      _passwordField(
                        controller: _passwordController,
                        obscure: _obscurePassword,
                        toggle: () => setState(
                          () => _obscurePassword = !_obscurePassword,
                        ),
                      ),

                      _label('Confirm Password'),
                      _passwordField(
                        controller: _confirmPasswordController,
                        obscure: _obscureConfirmPassword,
                        toggle: () => setState(
                          () => _obscureConfirmPassword =
                              !_obscureConfirmPassword,
                        ),
                        isLast: true,
                      ),

                      const SizedBox(height: 24),
                      _primaryButton(),
                      const SizedBox(height: 20),

                      Center(
                        child: GestureDetector(
                          onTap: () => Navigator.pushNamed(context, '/login'),
                          child: RichText(
                            text: const TextSpan(
                              text: 'Already have an account? ',
                              style: TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 13,
                              ),
                              children: [
                                TextSpan(
                                  text: 'Login',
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
    List<TextInputFormatter>? inputFormatters,
    IconData? prefixIcon,
  }) => Container(
    margin: const EdgeInsets.only(bottom: 18),
    child: TextField(
      controller: controller,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      style: const TextStyle(color: AppColors.textPrimary, fontSize: 15),
      decoration: _decoration(hint, prefixIcon: prefixIcon),
    ),
  );

  Widget _passwordField({
    required TextEditingController controller,
    required bool obscure,
    required VoidCallback toggle,
    bool isLast = false,
  }) => Container(
    margin: EdgeInsets.only(bottom: isLast ? 0 : 18),
    child: TextField(
      controller: controller,
      obscureText: obscure,
      style: const TextStyle(color: AppColors.textPrimary, fontSize: 15),
      decoration: _decoration('Enter password', prefixIcon: Icons.lock_outline)
          .copyWith(
            suffixIcon: IconButton(
              onPressed: toggle,
              icon: Icon(
                obscure
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: AppColors.textSecondary,
                size: 20,
              ),
            ),
          ),
    ),
  );

  Widget _phoneField() => Container(
    margin: const EdgeInsets.only(bottom: 18),
    child: IntlPhoneField(
      style: const TextStyle(color: AppColors.textPrimary, fontSize: 15),
      initialCountryCode: 'PK',
      dropdownTextStyle: const TextStyle(
        color: AppColors.textPrimary,
        fontSize: 15,
        fontWeight: FontWeight.w500,
      ),
      pickerDialogStyle: PickerDialogStyle(
        backgroundColor: const Color(0xFF0F2A4A),
        countryCodeStyle: const TextStyle(color: AppColors.textPrimary),
        countryNameStyle: const TextStyle(color: AppColors.textPrimary),
        searchFieldInputDecoration: InputDecoration(
          hintText: 'Search country',
          hintStyle: TextStyle(color: AppColors.textSecondary.withOpacity(0.5)),
          filled: true,
          fillColor: AppColors.surface2,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
      decoration: _decoration('Phone number').copyWith(counterText: ''),
      onChanged: (phone) {
        _phoneController.text = phone.completeNumber;
      },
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

  Widget _profilePicturePicker() => Container(
    margin: const EdgeInsets.only(bottom: 18),
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    decoration: BoxDecoration(
      color: AppColors.backgroundDark,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(
        color: AppColors.textSecondary.withOpacity(0.2),
        width: 1.5,
      ),
    ),
    child: Row(
      children: [
        // Avatar preview
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primaryYellow.withOpacity(0.15),
            border: Border.all(
              color: AppColors.primaryYellow.withOpacity(0.4),
              width: 1.5,
            ),
            image: _profileImage != null
                ? DecorationImage(
                    image: FileImage(_profileImage!),
                    fit: BoxFit.cover,
                  )
                : null,
          ),
          child: _profileImage == null
              ? const Icon(
                  Icons.person_outline,
                  color: AppColors.primaryYellow,
                  size: 24,
                )
              : null,
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _profileImage == null
                    ? 'No image selected'
                    : 'Image selected ✓',
                style: TextStyle(
                  color: _profileImage == null
                      ? AppColors.textSecondary.withOpacity(0.6)
                      : AppColors.primaryYellow,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'JPG, PNG up to 5MB',
                style: TextStyle(
                  color: AppColors.textSecondary.withOpacity(0.4),
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: _pickProfileImage,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.primaryYellow.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: AppColors.primaryYellow.withOpacity(0.4),
                width: 1,
              ),
            ),
            child: const Text(
              'Upload',
              style: TextStyle(
                color: AppColors.primaryYellow,
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.4,
              ),
            ),
          ),
        ),
      ],
    ),
  );

  Widget _primaryButton() => SizedBox(
    width: double.infinity,
    height: 54,
    child: GestureDetector(
      onTap: _onSignupPressed,
      child: Container(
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
        child: const Center(
          child: Text(
            'Create Account',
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

  Future<void> _onSignupPressed() async {
    final fullName = _nameController.text.trim();
    final email = _emailController.text.trim();
    final phone = _phoneController.text.trim();
    final referralCode = _referralCodeController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    if (fullName.isEmpty ||
        email.isEmpty ||
        phone.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty) {
      SnackBarHelper.showError(context, 'All fields are required');
      return;
    }
    if (_profileImage == null) {
      SnackBarHelper.showError(context, 'Profile picture is required');
      return;
    }
    if (fullName.length < 3) {
      SnackBarHelper.showError(
        context,
        'Full name must be at least 3 characters',
      );
      return;
    }
    if (!_isValidEmail(email)) {
      SnackBarHelper.showError(context, 'Please enter a valid email address');
      return;
    }
    if (password.length < 8) {
      SnackBarHelper.showError(
        context,
        'Password must be at least 8 characters',
      );
      return;
    }
    if (password != confirmPassword) {
      SnackBarHelper.showError(context, 'Passwords do not match');
      return;
    }

    try {
      final result = await AuthService.signup(
        profilePicture: _profileImage!,
        fullName: fullName,
        email: email,
        phoneNumber: phone,
        password: password,
        confirmPassword: confirmPassword,
        role: 'user',
        isVerified: false,
        referralCode: referralCode.isNotEmpty ? referralCode : null,
      );

      final statusCode = result['status'] ?? result['statusCode'] ?? 0;
      final success = result['success'] ?? false;
      final message = result['message'] ?? result['error'] ?? '';

      if (success && (statusCode == 200 || statusCode == 201)) {
        SnackBarHelper.showSuccess(
          context,
          'Account created! Please verify your email.',
        );
        _clearForm();
        if (!mounted) return;
        Navigator.pushNamed(context, '/otp-verification', arguments: email);
        return;
      }

      if (message.toString().isNotEmpty) {
        SnackBarHelper.showError(context, message.toString());
      } else {
        SnackBarHelper.showError(
          context,
          'Something went wrong. Please try again.',
        );
      }
    } on SocketException {
      SnackBarHelper.showError(context, 'No internet connection');
    } catch (_) {
      SnackBarHelper.showError(
        context,
        'Something went wrong. Please try again.',
      );
    }
  }
}
