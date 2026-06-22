import 'package:flutter/material.dart';
import 'package:apex_investment_project/services/transaction_service.dart';
import 'package:apex_investment_project/services/api_client.dart';

class HomeViewModel extends ChangeNotifier {
  int _selectedIndex = 0;
  int? _roiRate;
  bool _roiIsActive = false;
  bool _isLoading = true;
  String? _errorMessage;
  int _apexCoins = 0;

  final List<String> _titles = [
    "Main Wallet",
    "ROI Wallet",
    "Bonus Wallet",
    "Profit Share",
  ];

  List<String> _amounts = ["\$0", "\$0", "\$0", "\$0"];
  List<String> _subtitles = [
    "Total Available Balance",
    "Monthly Earnings",
    "Referral Rewards",
    "Pool Dividends",
  ];

  int get selectedIndex => _selectedIndex;
  int? get roiRate => _roiRate;
  bool get roiIsActive => _roiIsActive;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  int get apexCoins => _apexCoins;
  List<String> get titles => _titles;
  List<String> get amounts => _amounts;
  List<String> get subtitles => _subtitles;

  void updateSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  Future<void> fetchUserData() async {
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

      if (result['success']) {
        final data = result['data'] ?? {};
        final user = data['user'] ?? data;
        final coins = user['apexCoins'] ?? 0;

        _apexCoins = coins;
        _amounts[0] = '\$${coins.toString()}';
        _errorMessage = null;

        await fetchRoiDetails();
      } else {
        _errorMessage = result['message'] ?? 'Failed to load wallet';
      }
    } catch (e) {
      _errorMessage = 'Network error occurred';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchRoiDetails() async {
    try {
      final email = await ApiClient.getUserEmail();
      final otp = await ApiClient.getUserOtp();

      if (email == null || otp == null) {
        return;
      }

      final result = await TransactionService.getRoiDetails(
        email: email,
        otp: otp,
      );

      if (result['success']) {
        final data = result['data'];
        final isActive = data?['isActive'] ?? false;
        final rate = data?['rate'] ?? 0;

        _roiIsActive = isActive;
        _roiRate = rate;

        if (_roiIsActive && rate > 0) {
          _subtitles[1] = "Monthly Earnings ($rate% ROI)";
        } else {
          _subtitles[1] = "ROI is currently inactive";
        }
        notifyListeners();
      }
    } catch (e) {
      // Silent fail for ROI
    }
  }

  void reset() {
    _selectedIndex = 0;
    _roiRate = null;
    _roiIsActive = false;
    _isLoading = true;
    _errorMessage = null;
    _apexCoins = 0;
    _amounts = ["\$0", "\$0", "\$0", "\$0"];
    _subtitles = [
      "Total Available Balance",
      "Monthly Earnings",
      "Referral Rewards",
      "Pool Dividends",
    ];
    notifyListeners();
  }

  /// Resets all home view state on logout
  Future<void> resetOnLogout() async {
    reset();
  }
}
