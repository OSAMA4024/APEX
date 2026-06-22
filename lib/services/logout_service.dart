import 'package:apex_investment_project/services/api_client.dart';
import 'package:apex_investment_project/viewmodels/auth_view_model.dart';
import 'package:apex_investment_project/viewmodels/home_view_model.dart';
import 'package:apex_investment_project/viewmodels/mining_view_model.dart';
import 'package:apex_investment_project/viewmodels/profile_view_model.dart';
import 'package:apex_investment_project/viewmodels/rank_view_model.dart';
import 'package:apex_investment_project/viewmodels/transaction_view_model.dart';
import 'package:apex_investment_project/viewmodels/transaction_status_view_model.dart';
import 'package:apex_investment_project/viewmodels/purchase_apex_view_model.dart';
import 'package:apex_investment_project/viewmodels/kyc_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Service to handle comprehensive logout and state cleanup
class LogoutService {
  /// Performs complete logout with state reset
  static Future<void> performLogout(BuildContext context) async {
    try {
      // Step 1: Clear API token and user data from SharedPreferences
      await _clearAllStoredData();

      // Step 2: Reset all ViewModels if context is still valid
      if (context.mounted) {
        await _resetAllViewModels(context);
      }

      // Step 3: Navigate to login screen with cleared navigation stack
      if (context.mounted) {
        Navigator.of(
          context,
          rootNavigator: true,
        ).pushNamedAndRemoveUntil('/login', (route) => false);
      }
    } catch (e) {
      debugPrint('LogoutService Error: $e');
      rethrow;
    }
  }

  /// Clears all user data from SharedPreferences (except "Remember Me" credentials)
  static Future<void> _clearAllStoredData() async {
    try {
      // Clear API client data (token, user_id, email, otp)
      await ApiClient.clearToken();

      // Clear user-specific data while preserving "Remember Me" credentials
      final prefs = await SharedPreferences.getInstance();

      // Save remember me data before clearing
      final savedEmail = prefs.getString('saved_email');
      final savedPassword = prefs.getString('saved_password');
      final rememberMe = prefs.getBool('remember_me');

      debugPrint(
        '[LogoutService] Saved RememberMe data - email: ${savedEmail != null ? '***' : 'null'}, rememberMe: $rememberMe',
      );

      // Get all keys and remove them except remember me keys
      final allKeys = prefs.getKeys();
      for (final key in allKeys) {
        // Skip remember me keys
        if (!['saved_email', 'saved_password', 'remember_me'].contains(key)) {
          await prefs.remove(key);
          debugPrint('[LogoutService] Cleared key: $key');
        }
      }

      // Restore remember me data if it was enabled
      if (rememberMe == true && savedEmail != null && savedPassword != null) {
        await prefs.setString('saved_email', savedEmail);
        await prefs.setString('saved_password', savedPassword);
        await prefs.setBool('remember_me', true);
        debugPrint('[LogoutService] Restored "Remember Me" credentials');
      }

      debugPrint('[LogoutService] User data cleared (Remember Me preserved)');
    } catch (e) {
      debugPrint('[LogoutService] Error clearing stored data: $e');
      rethrow;
    }
  }

  /// Resets all ViewModels to their initial state
  static Future<void> _resetAllViewModels(BuildContext context) async {
    try {
      // Reset MiningViewModel
      if (context.mounted) {
        final miningVM = context.read<MiningViewModel>();
        await miningVM.resetOnLogout();
      }

      // Reset HomeViewModel
      if (context.mounted) {
        final homeVM = context.read<HomeViewModel>();
        await homeVM.resetOnLogout();
      }

      // Reset ProfileViewModel
      if (context.mounted) {
        final profileVM = context.read<ProfileViewModel>();
        await profileVM.resetOnLogout();
      }

      // Reset RankViewModel
      if (context.mounted) {
        final rankVM = context.read<RankViewModel>();
        await rankVM.resetOnLogout();
      }

      // Reset TransactionViewModel
      if (context.mounted) {
        final transactionVM = context.read<TransactionViewModel>();
        await transactionVM.resetOnLogout();
      }

      // Reset TransactionStatusViewModel
      if (context.mounted) {
        final transactionStatusVM = context.read<TransactionStatusViewModel>();
        await transactionStatusVM.resetOnLogout();
      }

      // Reset PurchaseApexViewModel
      if (context.mounted) {
        final purchaseVM = context.read<PurchaseApexViewModel>();
        await purchaseVM.resetOnLogout();
      }

      // Reset KYCViewModel
      if (context.mounted) {
        final kycVM = context.read<KycViewModel>();
        await kycVM.resetOnLogout();
      }

      // Reset AuthViewModel
      if (context.mounted) {
        final authVM = context.read<AuthViewModel>();
        await authVM.resetOnLogout();
      }

      debugPrint('All ViewModels reset successfully');
    } catch (e) {
      debugPrint('Error resetting ViewModels: $e');
      // Don't rethrow here - we want to continue with navigation even if some
      // ViewModels don't have reset methods
    }
  }

  /// Gets all keys currently stored in SharedPreferences
  static Future<Set<String>> getAllStoredKeys() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getKeys();
    } catch (e) {
      debugPrint('Error getting SharedPreferences keys: $e');
      return {};
    }
  }
}
