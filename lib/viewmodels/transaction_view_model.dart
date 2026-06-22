import 'package:flutter/material.dart';
import 'package:apex_investment_project/services/transaction_service.dart';
import 'package:apex_investment_project/services/api_client.dart';
import 'dart:io';

class TransactionViewModel extends ChangeNotifier {
  bool _isLoading = false;
  bool _isPickingImage = false;
  bool _showMessage = false;
  bool _isFormMode = true;
  bool _isGatewaySelectionMode = true;
  String? _transactionId;
  String? _amount;
  String? _screenshotUrl;
  String? _userId;
  String? _errorMessage;
  File? _selectedImage;
  List<Map<String, dynamic>> _gateways = [];
  Map<String, dynamic>? _selectedGateway;

  bool get isLoading => _isLoading;
  bool get isPickingImage => _isPickingImage;
  bool get showMessage => _showMessage;
  bool get isFormMode => _isFormMode;
  bool get isGatewaySelectionMode => _isGatewaySelectionMode;
  String? get transactionId => _transactionId;
  String? get amount => _amount;
  String? get screenshotUrl => _screenshotUrl;
  String? get userId => _userId;
  String? get errorMessage => _errorMessage;
  File? get selectedImage => _selectedImage;
  List<Map<String, dynamic>> get gateways => _gateways;
  Map<String, dynamic>? get selectedGateway => _selectedGateway;

  void initialize({
    String? transactionId,
    String? amount,
    String? screenshotUrl,
    String? userId,
  }) {
    if (transactionId != null && amount != null && screenshotUrl != null) {
      _transactionId = transactionId;
      _amount = amount;
      _screenshotUrl = screenshotUrl;
      _userId = userId;
      _isFormMode = false;
      notifyListeners();
    }
  }

  Future<void> fetchGateways() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final token = await ApiClient.getToken();
      final result = await TransactionService.getAllGateways(token: token);

      if (result['success']) {
        final gatewaysList = result['data']['gateways'] ?? [];
        _gateways = List<Map<String, dynamic>>.from(
          gatewaysList.where((g) => g['allowAsPaymentMethod'] == true),
        );
        _isLoading = false;
        notifyListeners();
      } else {
        _isLoading = false;
        _errorMessage = result['message'];
        notifyListeners();
      }
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Failed to load gateways';
      notifyListeners();
    }
  }

  void selectGateway(Map<String, dynamic> gateway) {
    _selectedGateway = gateway;
    notifyListeners();
  }

  void continueToDetails() {
    _isGatewaySelectionMode = false;
    notifyListeners();
  }

  void backToGatewaySelection() {
    _isGatewaySelectionMode = true;
    _selectedGateway = null;
    notifyListeners();
  }

  Future<void> pickImage() async {
    if (_isPickingImage) return;
    _isPickingImage = true;
    notifyListeners();

    try {
      _isPickingImage = false;
      notifyListeners();
    } catch (e) {
      _isPickingImage = false;
      _errorMessage = 'Failed to pick image: $e';
      notifyListeners();
    }
  }

  void setSelectedImage(File? image) {
    _selectedImage = image;
    notifyListeners();
  }

  void setPickingImage(bool value) {
    _isPickingImage = value;
    notifyListeners();
  }

  Future<Map<String, dynamic>> submitTransaction({
    required String depositName,
    required String transactionId,
    required String amount,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final token = await ApiClient.getToken();

      if (token == null || token.isEmpty) {
        _isLoading = false;
        notifyListeners();
        return {
          'success': false,
          'message': 'Please log in again. Missing token.',
        };
      }

      final result = await TransactionService.createTransaction(
        accountName: depositName,
        transactionid: transactionId,
        amount: amount,
        status: 'pending',
        screenshot: _selectedImage!.path,
        token: token,
      );

      _isLoading = false;
      notifyListeners();

      if (result['success']) {
        return {'success': true, 'data': result['data']};
      } else {
        _errorMessage = result['message'];
        notifyListeners();
        return {'success': false, 'message': result['message']};
      }
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Failed to submit transaction: $e';
      notifyListeners();
      return {'success': false, 'message': 'Failed to submit transaction'};
    }
  }

  void reset() {
    _isLoading = false;
    _isPickingImage = false;
    _showMessage = false;
    _isFormMode = true;
    _isGatewaySelectionMode = true;
    _transactionId = null;
    _amount = null;
    _screenshotUrl = null;
    _userId = null;
    _errorMessage = null;
    _selectedImage = null;
    _gateways = [];
    _selectedGateway = null;
    notifyListeners();
  }

  /// Resets all transaction state on logout
  Future<void> resetOnLogout() async {
    reset();
  }

  @override
  void dispose() {
    super.dispose();
  }
}
