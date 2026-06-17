import 'package:flutter/material.dart';
import 'package:apex_investment_project/core/theme/appcolors.dart';
import 'package:apex_investment_project/services/auth_service.dart';
import 'package:apex_investment_project/utils/snackbar_helper.dart';
import 'package:apex_investment_project/Ui/screen/auth/login_screen.dart';

class ResetPasswordScreen extends StatefulWidget {
  final String email;
  final String resetSessionToken;

  const ResetPasswordScreen({
    super.key,
    required this.email,
    required this.resetSessionToken,
  });

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isLoading = false;
  bool _showNewPassword = false;
  bool _showConfirmPassword = false;
  bool _passwordsMatch = true;

  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  bool _isPasswordStrong(String password) {
    if (password.length < 8) return false;
    final hasUppercase = password.contains(RegExp(r'[A-Z]'));
    final hasLowercase = password.contains(RegExp(r'[a-z]'));
    final hasDigit = password.contains(RegExp(r'\d'));
    return hasUppercase && hasLowercase && hasDigit;
  }

  Future<void> _resetPassword() async {
    final newPassword = _newPasswordController.text.trim();
    final confirmPassword = _confirmPasswordController.text.trim();

    if (newPassword.isEmpty || confirmPassword.isEmpty) {
      SnackBarHelper.showError(context, 'Please fill in all fields');
      return;
    }

    if (newPassword.length < 8) {
      SnackBarHelper.showError(
        context,
        'Password must be at least 8 characters',
      );
      return;
    }

    if (newPassword != confirmPassword) {
      SnackBarHelper.showError(context, 'Passwords do not match');
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      print('[RESET_PASSWORD] Resetting password for: ${widget.email}');

      final result = await AuthService.resetPassword(
        email: widget.email,
        resetSessionToken: widget.resetSessionToken,
        newPassword: newPassword,
        confirmPassword: confirmPassword,
      );

      print('[RESET_PASSWORD] Response: ${result['success']}');
      print('[RESET_PASSWORD] Message: ${result['message']}');

      if (!mounted) return;

      if (result['success'] == true) {
        SnackBarHelper.showSuccess(context, 'Password reset successfully!');

        print('[RESET_PASSWORD] Success - navigating to login');

        // Wait a moment for the snackbar to show
        await Future.delayed(const Duration(milliseconds: 500));

        if (!mounted) return;

        // Navigate to login screen
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen()),
          (route) => false,
        );
      } else {
        final message = result['message'] ?? 'Failed to reset password';
        SnackBarHelper.showError(context, message);
      }
    } catch (e) {
      print('[RESET_PASSWORD] Exception: $e');
      if (mounted) {
        SnackBarHelper.showError(
          context,
          'An error occurred. Please try again.',
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final passwordStrength = _newPasswordController.text.isEmpty
        ? 0
        : _isPasswordStrong(_newPasswordController.text)
        ? 3
        : _newPasswordController.text.length >= 6
        ? 2
        : 1;

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: Stack(
          children: [
            // Background gradient
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF0F0F1E), Color(0xFF1A1A2E)],
                ),
              ),
            ),

            // Content
            SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Back button
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Color(0xFF2862BA).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Color(0xFF2862BA).withOpacity(0.2),
                        ),
                      ),
                      child: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Header
                  const Text(
                    'Create New Password',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'Enter a strong password to secure your account.',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: 48),

                  // New Password Field
                  _buildPasswordField(
                    label: 'New Password',
                    controller: _newPasswordController,
                    showPassword: _showNewPassword,
                    toggleShowPassword: () {
                      setState(() {
                        _showNewPassword = !_showNewPassword;
                      });
                    },
                    onChanged: (_) {
                      setState(() {
                        _passwordsMatch =
                            _newPasswordController.text ==
                                _confirmPasswordController.text ||
                            _confirmPasswordController.text.isEmpty;
                      });
                    },
                  ),

                  const SizedBox(height: 16),

                  // Password Strength Indicator
                  if (_newPasswordController.text.isNotEmpty)
                    _buildPasswordStrengthIndicator(passwordStrength),

                  const SizedBox(height: 24),

                  // Confirm Password Field
                  _buildPasswordField(
                    label: 'Confirm Password',
                    controller: _confirmPasswordController,
                    showPassword: _showConfirmPassword,
                    toggleShowPassword: () {
                      setState(() {
                        _showConfirmPassword = !_showConfirmPassword;
                      });
                    },
                    onChanged: (_) {
                      setState(() {
                        _passwordsMatch =
                            _newPasswordController.text ==
                            _confirmPasswordController.text;
                      });
                    },
                  ),

                  const SizedBox(height: 16),

                  // Password Match Indicator
                  if (_confirmPasswordController.text.isNotEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: (_passwordsMatch ? Colors.green : Colors.red)
                            .withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: (_passwordsMatch ? Colors.green : Colors.red)
                              .withOpacity(0.3),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            _passwordsMatch
                                ? Icons.check_circle_outline
                                : Icons.error_outline,
                            color: _passwordsMatch ? Colors.green : Colors.red,
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            _passwordsMatch
                                ? 'Passwords match'
                                : 'Passwords do not match',
                            style: TextStyle(
                              fontSize: 13,
                              color: _passwordsMatch
                                  ? Colors.green
                                  : Colors.red,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),

                  const SizedBox(height: 32),

                  // Password Requirements
                  _buildPasswordRequirements(),

                  const SizedBox(height: 32),

                  // Reset Button
                  _buildResetButton(),

                  const SizedBox(height: 24),

                  // Back to login
                  Center(
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: RichText(
                        text: const TextSpan(
                          text: "Remember your password? ",
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                          ),
                          children: [
                            TextSpan(
                              text: 'Back to Login',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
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
          ],
        ),
      ),
    );
  }

  Widget _buildPasswordField({
    required String label,
    required TextEditingController controller,
    required bool showPassword,
    required VoidCallback toggleShowPassword,
    required Function(String) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          child: TextField(
            controller: controller,
            obscureText: !showPassword,
            keyboardType: TextInputType.visiblePassword,
            enabled: !_isLoading,
            style: const TextStyle(
              fontSize: 16,
              color: AppColors.textPrimary,
            ),
            decoration: InputDecoration(
              hintText: 'Enter password',
              hintStyle: TextStyle(
                color: AppColors.textSecondary.withOpacity(0.5),
              ),
              filled: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 18,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: AppColors.highlight),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: AppColors.highlight, width: 2),
              ),
              suffixIcon: GestureDetector(
                onTap: toggleShowPassword,
                child: Icon(
                  showPassword ? Icons.visibility_off : Icons.visibility,
                  color: AppColors.textSecondary.withOpacity(0.6),
                  size: 20,
                ),
              ),
            ),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordStrengthIndicator(int strength) {
    final strengthColor = strength == 1
        ? Colors.red
        : strength == 2
        ? Colors.orange
        : Colors.green;

    final strengthText = strength == 1
        ? 'Weak'
        : strength == 2
        ? 'Fair'
        : 'Strong';

    return Row(
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: strength / 3,
              minHeight: 6,
              backgroundColor: Colors.grey.withOpacity(0.2),
              valueColor: AlwaysStoppedAnimation(strengthColor),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          'Strength: $strengthText',
          style: TextStyle(
            fontSize: 12,
            color: strengthColor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordRequirements() {
    final requirements = [
      ('At least 8 characters', _newPasswordController.text.length >= 8),
      (
        'One uppercase letter',
        _newPasswordController.text.contains(RegExp(r'[A-Z]')),
      ),
      (
        'One lowercase letter',
        _newPasswordController.text.contains(RegExp(r'[a-z]')),
      ),
      ('One number', _newPasswordController.text.contains(RegExp(r'\d'))),
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF2862BA).withOpacity(0.08),
            Color(0xFF89C8FB).withOpacity(0.08),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Color(0xFF2862BA).withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Password Requirements:',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          ...requirements.map(
            (req) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Icon(
                    req.$2 ? Icons.check_circle : Icons.radio_button_unchecked,
                    size: 18,
                    color: req.$2 ? Colors.green : AppColors.textSecondary,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    req.$1,
                    style: TextStyle(
                      fontSize: 12,
                      color: req.$2 ? Colors.green : AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResetButton() {
    final isEnabled =
        _newPasswordController.text.isNotEmpty &&
        _confirmPasswordController.text.isNotEmpty &&
        _passwordsMatch &&
        _isPasswordStrong(_newPasswordController.text) &&
        !_isLoading;

    return Container(
      decoration: BoxDecoration(
        gradient: AppColors.surfaceGradient,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.4),
            blurRadius: 12,
          ),
        ],
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16),
          elevation: 0,
        ),
        onPressed: isEnabled ? _resetPassword : null,
        child: SizedBox(
          width: double.infinity,
          height: 56,
          child: _isLoading
              ? const SizedBox(
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: Colors.white,
                  ),
                )
              : const Text(
                  'Reset Password',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
        ),
      ),
    );
  }
}
