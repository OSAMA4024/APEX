import 'package:flutter/material.dart';
import 'dart:io';
import 'package:apex_investment_project/services/auth_service.dart';
import 'package:apex_investment_project/services/otp_service.dart';
import 'package:apex_investment_project/services/api_client.dart';

class AuthViewModel extends ChangeNotifier {
  bool _isLoading = false;
  String? _errorMessage;
  bool _isPasswordVisible = false;
  String? _savedEmail;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isPasswordVisible => _isPasswordVisible;
  String? get savedEmail => _savedEmail;

  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await AuthService.login(email: email, password: password);

      _isLoading = false;

      if (result['success']) {
        final token = result['data']?['token'];
        final userId = result['data']?['_id'] ?? result['data']?['id'];

        if (token != null) {
          await ApiClient.saveToken(token);
        }
        if (userId != null) {
          await ApiClient.saveUserId(userId);
        }

        _savedEmail = email;
        notifyListeners();

        return {'success': true, 'data': result['data']};
      } else {
        _errorMessage = result['message'];
        notifyListeners();
        return {'success': false, 'message': result['message']};
      }
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Login failed: $e';
      notifyListeners();
      return {'success': false, 'message': 'Login failed'};
    }
  }

  Future<Map<String, dynamic>> signup({
    required String fullName,
    required String email,
    required String phoneNumber,
    required File profilePicture,
    required String password,
    required String confirmPassword,
    String? referralCode,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await AuthService.signup(
        fullName: fullName,
        email: email,
        phoneNumber: phoneNumber,
        password: password,
        confirmPassword: confirmPassword,
        profilePicture: profilePicture, // ✅ NEW FIELD PASSED
        role: 'user',
        isVerified: false,
        referralCode: referralCode,
      );

      _isLoading = false;

      if (result['success']) {
        _savedEmail = email;
        notifyListeners();
        return {'success': true, 'data': result['data']};
      } else {
        _errorMessage = result['message'];
        notifyListeners();
        return {'success': false, 'message': result['message']};
      }
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Signup failed: $e';
      notifyListeners();
      return {'success': false, 'message': 'Signup failed'};
    }
  }

  Future<Map<String, dynamic>> verifyOtp({
    required String email,
    required String otp,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await OtpService.verifyOtp(email: email, otp: otp);

      _isLoading = false;

      if (result['success']) {
        final token = result['data']?['token'];
        final userId =
            result['data']?['userId'] ??
            result['data']?['_id'] ??
            result['data']?['id'];

        if (token != null) {
          await ApiClient.saveToken(token);
        }
        if (userId != null) {
          await ApiClient.saveUserId(userId);
        }
        await ApiClient.saveUserEmail(email);
        await ApiClient.saveUserOtp(otp);

        notifyListeners();
        return {'success': true, 'data': result['data']};
      } else {
        _errorMessage = result['message'];
        notifyListeners();
        return {'success': false, 'message': result['message']};
      }
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'OTP verification failed: $e';
      notifyListeners();
      return {'success': false, 'message': 'OTP verification failed'};
    }
  }

  void reset() {
    _isLoading = false;
    _errorMessage = null;
    _isPasswordVisible = false;
    _savedEmail = null;
    notifyListeners();
  }

  /// Resets all auth state on logout
  Future<void> resetOnLogout() async {
    reset();
  }
}
