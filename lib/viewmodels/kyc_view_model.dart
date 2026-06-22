import 'package:flutter/material.dart';
import 'package:apex_investment_project/services/kyc_service.dart';
import 'package:apex_investment_project/services/api_client.dart';
import 'dart:io';

class KycViewModel extends ChangeNotifier {
  bool _isLoading = false;
  bool _isSubmitting = false;
  String? _errorMessage;
  String? _successMessage;

  Map<String, dynamic>? _kycData;

  bool get isLoading => _isLoading;
  bool get isSubmitting => _isSubmitting;
  String? get errorMessage => _errorMessage;
  String? get successMessage => _successMessage;
  Map<String, dynamic>? get kycData => _kycData;

  String get kycStatus => _kycData?['status'] ?? 'not_submitted';
  bool get isKycVerified => _kycData?['isKycVerified'] ?? false;
  bool get hasSubmitted => _kycData?['hasSubmitted'] ?? false;
  String? get rejectionReason => _kycData?['rejectionReason'];
  String? get idFrontImageUrl => _kycData?['idFrontImageUrl'];
  String? get idBackImageUrl => _kycData?['idBackImageUrl'];
  String? get submittedAt => _kycData?['submittedAt'];
  String? get reviewedAt => _kycData?['reviewedAt'];

  Future<void> fetchKycStatus() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final token = await ApiClient.getToken();
      if (token == null || token.isEmpty) {
        _errorMessage = 'Authentication required';
        _isLoading = false;
        notifyListeners();
        return;
      }

      final result = await KycService.getKycStatus(token: token);

      if (result['success'] == true) {
        _kycData = result['data'] ?? {};
        _errorMessage = null;
      } else {
        _errorMessage = result['message'] ?? 'Failed to fetch KYC status';
      }
    } catch (e) {
      _errorMessage = 'Error: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> submitKyc({
    required String fullName,
    required String idPassportNumber,
    required File frontImage,
    required File backImage,
  }) async {
    _isSubmitting = true;
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();

    try {
      final token = await ApiClient.getToken();
      if (token == null || token.isEmpty) {
        _errorMessage = 'Authentication required';
        _isSubmitting = false;
        notifyListeners();
        return false;
      }

      final result = await KycService.submitKyc(
        fullName: fullName,
        idPassportNumber: idPassportNumber,
        frontImage: frontImage,
        backImage: backImage,
        token: token,
      );

      if (result['success'] == true) {
        _successMessage =
            'KYC submitted successfully! Verification takes 24-48 hours.';
        _kycData = result['data'] ?? {};
        _isSubmitting = false;
        notifyListeners();
        return true;
      } else {
        _errorMessage = result['message'] ?? 'Failed to submit KYC';
        _isSubmitting = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Error: $e';
      _isSubmitting = false;
      notifyListeners();
      return false;
    }
  }

  void clearMessages() {
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();
  }

  /// Resets all KYC state on logout
  Future<void> resetOnLogout() async {
    _isLoading = false;
    _isSubmitting = false;
    _errorMessage = null;
    _successMessage = null;
    _kycData = null;
    notifyListeners();
  }
}
