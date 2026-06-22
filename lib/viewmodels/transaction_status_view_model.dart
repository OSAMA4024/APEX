import 'package:flutter/material.dart';
import 'package:apex_investment_project/services/transaction_service.dart';
import 'package:apex_investment_project/services/api_client.dart';

class TransactionStatusViewModel extends ChangeNotifier {
  bool _isLoading = true;
  String? _errorMessage;
  Map<String, dynamic>? _transactionData;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  Map<String, dynamic>? get transactionData => _transactionData;

  String? get status => _transactionData?['status'];
  String? get amount => _transactionData?['amount']?.toString();
  String? get transactionId => _transactionData?['transactionId'];
  String? get accountName => _transactionData?['accountName'];
  String? get screenshotUrl => _transactionData?['screenshotUrl'];
  String? get createdAt => _transactionData?['createdAt'];
  String? get updatedAt => _transactionData?['updatedAt'];

  bool get isApproved =>
      (_transactionData?['status'] ?? 'pending').toLowerCase() == 'approved';

  Future<void> fetchTransactionStatus(String transactionId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final token = await ApiClient.getToken();

      if (token == null) {
        _isLoading = false;
        _errorMessage = 'Authentication required';
        notifyListeners();
        return;
      }

      if (transactionId.isEmpty) {
        _isLoading = false;
        _errorMessage = 'Transaction ID is missing';
        notifyListeners();
        return;
      }

      final result = await TransactionService.updateTransactionStatus(
        transactionId: transactionId,
        token: token,
      );

      if (result['success']) {
        final data = result['data'];
        final transaction = data['transaction'] ?? data;

        _transactionData = transaction;
        _isLoading = false;
        notifyListeners();
      } else {
        _isLoading = false;
        _errorMessage = result['message'] ?? 'Failed to load transaction';
        notifyListeners();
      }
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Network error: ${e.toString()}';
      notifyListeners();
    }
  }

  Future<void> refreshStatus(String transactionId) async {
    await fetchTransactionStatus(transactionId);
  }

  void reset() {
    _isLoading = true;
    _errorMessage = null;
    _transactionData = null;
    notifyListeners();
  }

  /// Resets all transaction status state on logout
  Future<void> resetOnLogout() async {
    reset();
  }
}
