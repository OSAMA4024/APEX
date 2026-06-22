import 'package:flutter/material.dart';
import 'package:apex_investment_project/services/api_client.dart';
import 'package:apex_investment_project/services/transaction_service.dart';

class PurchaseApexViewModel extends ChangeNotifier {
  bool _isLoading = false;
  bool _isProfileLoading = false;
  String? _errorMessage;
  num _accountBalance = 0;
  num _p2pWalletBalance = 0;
  num _apexCoins = 0;
  double _apexCoinToDollarRate = 1.0;

  bool get isLoading => _isLoading;
  bool get isProfileLoading => _isProfileLoading;
  String? get errorMessage => _errorMessage;
  num get accountBalance => _accountBalance;
  num get p2pWalletBalance => _p2pWalletBalance;
  num get apexCoins => _apexCoins;
  double get apexCoinToDollarRate => _apexCoinToDollarRate;

  num _toNum(dynamic value) {
    if (value is num) return value;
    return num.tryParse(value?.toString() ?? '') ?? 0;
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  Future<void> fetchProfile() async {
    _isProfileLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final token = await ApiClient.getToken();
      final userId = await ApiClient.getUserId();

      if (token == null || token.isEmpty || userId == null || userId.isEmpty) {
        _errorMessage = 'Authentication required';
        _isProfileLoading = false;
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

        try {
          // Parse account balance safely
          final balance = user['accountBalance'];
          if (balance is num) {
            _accountBalance = balance;
          } else if (balance is String) {
            _accountBalance = double.tryParse(balance) ?? 0;
          } else {
            _accountBalance = 0;
          }

          // Parse apex coins safely
          final coins = user['apexCoins'];
          if (coins is num) {
            _apexCoins = coins;
          } else if (coins is String) {
            _apexCoins = double.tryParse(coins) ?? 0;
          } else {
            _apexCoins = 0;
          }

          final p2pWallet = user['p2pWallet'];
          if (p2pWallet is num) {
            _p2pWalletBalance = p2pWallet;
          } else if (p2pWallet is String) {
            _p2pWalletBalance = double.tryParse(p2pWallet) ?? 0;
          } else {
            _p2pWalletBalance = 0;
          }
        } catch (parseError) {
          print('Error parsing balance/coins: $parseError');
          _errorMessage = 'Failed to parse account data';
          _isProfileLoading = false;
          notifyListeners();
          return;
        }

        // Get apexCoinToDollarRate from roiData
        try {
          final roiData = user['roiData'];
          if (roiData is Map<String, dynamic>) {
            final rate = roiData['apexCoinToDollarRate'];
            if (rate is num) {
              _apexCoinToDollarRate = rate.toDouble();
            }
          }
        } catch (e) {
          print('Error parsing roiData: $e');
          // Don't fail completely, use default rate
          _apexCoinToDollarRate = 1.0;
        }

        _errorMessage = null;
      } else {
        _errorMessage = result['message'] ?? 'Failed to load profile';
      }
    } catch (e) {
      print('PurchaseApex fetchProfile error: $e');
      _errorMessage = 'Failed to load account data: ${e.toString()}';
    } finally {
      _isProfileLoading = false;
      notifyListeners();
    }
  }

  Future<Map<String, dynamic>> purchaseApex(
    num amount, {
    required String paymentSource,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final token = await ApiClient.getToken();
      if (token == null || token.isEmpty) {
        _errorMessage = 'Authentication required';
        return {'success': false, 'statusCode': 401, 'message': _errorMessage};
      }

      final result = await TransactionService.purchaseApex(
        apexCoinsAmount: amount,
        paymentSource: paymentSource,
        token: token,
      );

      if (result['success'] == true) {
        final payload = result['data'] ?? {};
        final data = payload is Map<String, dynamic>
            ? (payload['data'] is Map<String, dynamic>
                  ? payload['data']
                  : payload)
            : <String, dynamic>{};
        _accountBalance = _toNum(data['newAccountBalance'] ?? _accountBalance);
        _p2pWalletBalance = _toNum(data['newP2PBalance'] ?? _p2pWalletBalance);
        _apexCoins = _toNum(data['newApexCoins'] ?? _apexCoins);
        _errorMessage = null;
      } else {
        final payload = result['data'];
        final data = payload is Map<String, dynamic>
            ? (payload['data'] is Map<String, dynamic>
                  ? payload['data']
                  : payload)
            : <String, dynamic>{};

        final baseMessage = (result['message'] ?? 'Purchase failed').toString();
        final currentBalance = data['currentBalance'];
        final requiredAmount = data['requiredAmount'];

        if (currentBalance != null && requiredAmount != null) {
          _errorMessage =
              '$baseMessage (Current: $currentBalance, Required: $requiredAmount)';
        } else {
          _errorMessage = baseMessage;
        }

        if (result['statusCode'] == 401) {
          await ApiClient.clearToken();
        }
      }

      return result;
    } catch (_) {
      _errorMessage = 'Network error occurred';
      return {'success': false, 'statusCode': 503, 'message': _errorMessage};
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Resets all purchase apex state on logout
  Future<void> resetOnLogout() async {
    _isLoading = false;
    _isProfileLoading = false;
    _errorMessage = null;
    _accountBalance = 0;
    _p2pWalletBalance = 0;
    _apexCoins = 0;
    _apexCoinToDollarRate = 1.0;
    notifyListeners();
  }
}
