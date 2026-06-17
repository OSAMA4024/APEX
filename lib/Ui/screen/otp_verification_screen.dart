import 'package:flutter/material.dart';
import 'package:apex_investment_project/core/theme/appcolors.dart';
import 'package:apex_investment_project/services/withdraw_service.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String withdrawalId;
  final double amount;
  final String walletAddress;
  final String network;
  final double systemFee;
  final double amountToReceive;

  const OtpVerificationScreen({
    super.key,
    required this.withdrawalId,
    required this.amount,
    required this.walletAddress,
    required this.network,
    required this.systemFee,
    required this.amountToReceive,
  });

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final _otpController = TextEditingController();
  bool _isVerifying = false;
  String? _errorMessage;
  String? _successMessage;

  @override
  void initState() {
    super.initState();
    print('[OTP_SCREEN] Initialized with withdrawalId: ${widget.withdrawalId}');
  }

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _verifyOtp() async {
    final otp = _otpController.text.trim();

    print('[OTP_SCREEN] Verify button pressed, OTP length: ${otp.length}');

    // Validation
    if (otp.isEmpty) {
      setState(() {
        _errorMessage = 'Please enter OTP';
        _successMessage = null;
      });
      print('[OTP_SCREEN] OTP is empty');
      return;
    }

    if (otp.length != 6) {
      setState(() {
        _errorMessage = 'OTP must be 6 digits';
        _successMessage = null;
      });
      print('[OTP_SCREEN] OTP length is ${otp.length}, expected 6');
      return;
    }

    if (!RegExp(r'^[0-9]+$').hasMatch(otp)) {
      setState(() {
        _errorMessage = 'OTP must contain only numbers';
        _successMessage = null;
      });
      print('[OTP_SCREEN] OTP contains non-numeric characters');
      return;
    }

    setState(() {
      _isVerifying = true;
      _errorMessage = null;
      _successMessage = null;
    });

    try {
      print(
        '[OTP_SCREEN] Calling verifyOtp API with withdrawalId: ${widget.withdrawalId}',
      );

      final result = await WithdrawService.verifyOtp(
        withdrawalId: widget.withdrawalId,
        otp: otp,
      );

      print(
        '[OTP_SCREEN] API Response - success: ${result['success']}, statusCode: ${result['statusCode']}',
      );

      if (!mounted) {
        print('[OTP_SCREEN] Widget unmounted after API call');
        return;
      }

      final message = (result['message'] ?? 'Something went wrong').toString();

      if (result['success'] == true) {
        print('[OTP_SCREEN] OTP verification successful');

        setState(() {
          _successMessage = message;
          _errorMessage = null;
        });

        // Show success for a moment then navigate back
        await Future.delayed(const Duration(milliseconds: 500));

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text(
              'Withdrawal verified successfully!',
              style: TextStyle(color: Colors.white),
            ),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 2),
          ),
        );

        // Navigate back with success result
        Navigator.pop(context, {'success': true, 'message': message});
      } else {
        print('[OTP_SCREEN] OTP verification failed: $message');

        setState(() {
          _errorMessage = message;
          _successMessage = null;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message, style: const TextStyle(color: Colors.white)),
            backgroundColor: const Color(0xFF2862BA),
            duration: const Duration(seconds: 3),
          ),
        );
      }
    } catch (e, stackTrace) {
      print('[OTP_SCREEN] Exception: $e');
      print('[OTP_SCREEN] Stack trace: $stackTrace');

      if (mounted) {
        setState(() {
          _errorMessage = 'An error occurred. Please try again.';
          _successMessage = null;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text(
              'An error occurred',
              style: TextStyle(color: Colors.white),
            ),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isVerifying = false;
        });
        print('[OTP_SCREEN] _isVerifying set to false');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: AppBar(
          backgroundColor: AppColors.surfaceGradient.colors.first,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: _isVerifying ? null : () => Navigator.pop(context),
          ),
          title: const Text(
            'Verify Withdrawal',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          centerTitle: true,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),

              // Info section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF2862BA).withOpacity(0.08),
                      Color(0xFF89C8FB).withOpacity(0.08),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Color(0xFF2862BA).withOpacity(0.1)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'An OTP has been sent to your registered email address.',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Enter the 6-digit code below to verify and process your withdrawal.',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Withdrawal Summary
              const Text(
                'Withdrawal Summary',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 16),

              _buildDetailCard(),

              const SizedBox(height: 32),

              // OTP Input Section
              const Text(
                'Enter OTP',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 12),

              _buildOtpInput(),

              const SizedBox(height: 12),

              // Error message
              if (_errorMessage != null)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.red.withOpacity(0.3)),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.error_outline, color: Colors.red, size: 20),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _errorMessage!,
                          style: const TextStyle(
                            color: Colors.red,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              // Success message
              if (_successMessage != null)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.green.withOpacity(0.3)),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.check_circle_outline,
                        color: Colors.green,
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _successMessage!,
                          style: const TextStyle(
                            color: Colors.green,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              const SizedBox(height: 32),

              // Verify Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF2862BA),
                        Color(0xFF2862BA),
                        Color(0xFF89C8FB),
                        Color(0xFF2862BA),
                        Color(0xFF2862BA),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(999),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.35),
                        blurRadius: 7,
                        offset: const Offset(0, 4),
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
                      elevation: 0,
                    ),
                    onPressed: _isVerifying ? null : _verifyOtp,
                    child: _isVerifying
                        ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              color: Colors.white,
                            ),
                          )
                        : const Text(
                            'Verify OTP',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Cancel Button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    side: BorderSide(
                      color: AppColors.textSecondary.withOpacity(0.3),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: _isVerifying ? null : () => Navigator.pop(context),
                  child: const Text(
                    'Cancel',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailCard() {
    return Container(
      width: double.infinity,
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
        children: [
          _detailRow('Amount:', '\$${widget.amount.toStringAsFixed(2)}'),
          const SizedBox(height: 12),
          _detailRow('System Fee:', '\$${widget.systemFee.toStringAsFixed(2)}'),
          const SizedBox(height: 12),
          Container(height: 1, color: Color(0xFF2862BA).withOpacity(0.1)),
          const SizedBox(height: 12),
          _detailRow(
            'To Receive:',
            '\$${widget.amountToReceive.toStringAsFixed(2)}',
            isPrimary: true,
          ),
          const SizedBox(height: 12),
          _detailRow('Network:', widget.network),
          const SizedBox(height: 12),
          _detailRow(
            'Wallet:',
            widget.walletAddress.length > 25
                ? '${widget.walletAddress.substring(0, 25)}...'
                : widget.walletAddress,
          ),
        ],
      ),
    );
  }

  Widget _detailRow(String label, String value, {bool isPrimary = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isPrimary ? AppColors.primary : AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildOtpInput() {
    return Container(
      height: 64,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF2862BA),
            Color(0xFF2862BA),
            Color(0xFF89C8FB),
            Color(0xFF2862BA),
            Color(0xFF2862BA),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: TextField(
        controller: _otpController,
        keyboardType: TextInputType.number,
        maxLength: 6,
        textAlign: TextAlign.center,
        enabled: !_isVerifying,
        onChanged: (value) {
          setState(() {
            _errorMessage = null;
          });
          if (value.length == 6) {
            print('[OTP_SCREEN] Full OTP entered: length=6');
          }
        },
        style: const TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
          letterSpacing: 12,
        ),
        decoration: const InputDecoration(
          hintText: '000000',
          hintStyle: TextStyle(color: AppColors.textSecondary, fontSize: 32),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          counterText: '',
        ),
      ),
    );
  }
}
