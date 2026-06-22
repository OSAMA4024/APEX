import 'package:flutter/material.dart';
import 'dart:io';
import 'package:apex_investment_project/services/api_client.dart';
import 'package:apex_investment_project/services/auth_service.dart';
import 'package:apex_investment_project/services/transaction_service.dart';

class ProfileViewModel extends ChangeNotifier {
  bool _isLoading = true;
  String? _errorMessage;
  Map<String, dynamic>? _userData;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  Map<String, dynamic>? get userData => _userData;

  String get fullName =>
      (_userData?['fullName'] ?? _userData?['name'] ?? 'APEX INVESTMENTS')
          .toString();
  String get email => (_userData?['email'] ?? 'user@email.com').toString();
  String get phoneNumber =>
      (_userData?['phoneNumber'] ?? _userData?['phone'] ?? 'N/A').toString();

  String get profilePictureUrl =>
      (_userData?['profilePictureUrl'] ?? '').toString();

  String get referralCode => (_userData?['referralCode'] ?? '').toString();

  double get apexCoins {
    final value = _userData?['apexCoins'] ?? _userData?['wallet'] ?? 0;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0.0;
  }

  bool get isKycVerified {
    final value = _userData?['isKycVerified'];
    if (value is bool) return value;
    if (value is String) return value.toLowerCase() == 'true';
    return false;
  }

  Future<void> fetchProfile() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final token = await ApiClient.getToken();
      final userId = await ApiClient.getUserId();

      if (token == null || userId == null) {
        _isLoading = false;
        _errorMessage = 'Authentication required';
        notifyListeners();
        return;
      }

      final result = await TransactionService.fetchUserDetails(
        userId: userId,
        token: token,
      );

      if (result['success'] == true) {
        final data = result['data'] ?? {};
        final user = data['user'] ?? data;
        _userData = user is Map<String, dynamic> ? user : {};
        _errorMessage = null;
      } else {
        _errorMessage = result['message'] ?? 'Failed to load profile';
      }
    } catch (e) {
      _errorMessage = 'Failed to load profile';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    await fetchProfile();
  }

  void clearProfile() {
    _userData = null;
    _isLoading = false;
    _errorMessage = null;
    notifyListeners();
  }

  /// Resets all profile state on logout
  Future<void> resetOnLogout() async {
    clearProfile();
  }

  Future<Map<String, dynamic>> updateProfile({
    required String fullName,
    required String phoneNumber,
    File? profilePicture,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final token = await ApiClient.getToken();
      final userId = await ApiClient.getUserId();

      if (token == null || userId == null) {
        _isLoading = false;
        _errorMessage = 'Authentication required';
        notifyListeners();
        return {'success': false, 'message': 'Authentication required'};
      }

      final result = await AuthService.updateProfile(
        userId: userId,
        token: token,
        fullName: fullName,
        phoneNumber: phoneNumber,
        profilePicture: profilePicture,
      );

      _isLoading = false;

      if (result['success'] == true) {
        final updatedUser = result['data'] as Map<String, dynamic>;
        _userData = updatedUser;
        _errorMessage = null;
        notifyListeners();
        return {'success': true, 'message': result['message']};
      } else {
        _errorMessage = result['message'] ?? 'Failed to update profile';
        notifyListeners();
        return {
          'success': false,
          'message': _errorMessage ?? 'Failed to update profile',
        };
      }
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Failed to update profile: $e';
      notifyListeners();
      return {'success': false, 'message': 'Failed to update profile: $e'};
    }
  }
}
