import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:apex_investment_project/services/api_client.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class WithdrawService {
  static const String baseUrl = 'https://api.getapextoken.com/api/withdrawals';

  static void _logDebug(String message) {
    if (kDebugMode) {
      print(message);
    }
  }

  static Map<String, dynamic> _buildResponse({
    required bool success,
    required int statusCode,
    String? message,
    Map<String, dynamic>? data,
  }) {
    return {
      'success': success,
      'statusCode': statusCode,
      'message': message ?? '',
      'data': data,
    };
  }

  static Map<String, dynamic>? _safeJsonMap(String body) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map<String, dynamic>) return decoded;
    } catch (_) {}
    return null;
  }

  static String _extractMessage(Map<String, dynamic>? map, String fallback) {
    if (map == null) return fallback;
    return (map['message'] ?? map['error'] ?? map['msg'] ?? fallback)
        .toString();
  }

  static Future<Map<String, dynamic>> requestWithdrawal({
    required double amount,
    required String walletAddress,
    required String network,
    String? token,
  }) async {
    if (amount <= 0) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Amount must be greater than 0',
      );
    }

    final trimmedWalletAddress = walletAddress.trim();
    if (trimmedWalletAddress.isEmpty) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Wallet address is required',
      );
    }

    final url = Uri.parse('$baseUrl/requestWithdrawal');

    try {
      _logDebug('REQUEST WITHDRAWAL URL: $url');

      final headers = await ApiClient.authHeaders(token: token);
      final body = jsonEncode({
        'amount': amount,
        'walletAddress': trimmedWalletAddress,
        'network': network,
      });

      _logDebug('REQUEST WITHDRAWAL BODY: $body');

      final response = await http
          .post(url, headers: headers, body: body)
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw TimeoutException('Request timeout. Please try again.');
            },
          );

      _logDebug('REQUEST WITHDRAWAL STATUS: ${response.statusCode}');
      _logDebug('REQUEST WITHDRAWAL RAW: ${response.body}');

      final map = _safeJsonMap(response.body);
      final responseData = map == null ? null : map['data'];
      final message = _extractMessage(
        map,
        'Withdrawal request failed. Please try again.',
      );

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 202) {
        return _buildResponse(
          success: true,
          statusCode: response.statusCode,
          message: message,
          data: responseData is Map<String, dynamic> ? responseData : map,
        );
      }

      if (response.statusCode == 401) {
        return _buildResponse(
          success: false,
          statusCode: 401,
          message: 'Authentication required. Please login again.',
        );
      }

      if (response.statusCode == 500) {
        return _buildResponse(
          success: false,
          statusCode: 500,
          message: 'Server error, please try again later',
        );
      }

      return _buildResponse(
        success: false,
        statusCode: response.statusCode,
        message: message,
      );
    } on SocketException {
      return _buildResponse(
        success: false,
        statusCode: 503,
        message: 'Network error. Please check your internet connection.',
      );
    } on TimeoutException catch (e) {
      return _buildResponse(
        success: false,
        statusCode: 408,
        message: e.message,
      );
    } catch (_) {
      return _buildResponse(
        success: false,
        statusCode: 500,
        message: 'Server error, please try again later',
      );
    }
  }

  static Future<Map<String, dynamic>> verifyOtp({
    required String withdrawalId,
    required String otp,
    String? token,
  }) async {
    if (withdrawalId.trim().isEmpty) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Withdrawal ID is required',
      );
    }

    if (otp.trim().isEmpty) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'OTP is required',
      );
    }

    final url = Uri.parse('$baseUrl/verify-otp');

    try {
      _logDebug('VERIFY OTP URL: $url');

      final headers = await ApiClient.authHeaders(token: token);
      final body = jsonEncode({
        'withdrawalId': withdrawalId.trim(),
        'otp': otp.trim(),
      });

      _logDebug('VERIFY OTP BODY: $body');

      final response = await http
          .post(url, headers: headers, body: body)
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw TimeoutException('Request timeout. Please try again.');
            },
          );

      _logDebug('VERIFY OTP STATUS: ${response.statusCode}');
      _logDebug('VERIFY OTP RAW: ${response.body}');

      final map = _safeJsonMap(response.body);
      final responseData = map == null ? null : map['data'];
      final message = _extractMessage(
        map,
        'OTP verification failed. Please try again.',
      );

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 202) {
        return _buildResponse(
          success: true,
          statusCode: response.statusCode,
          message: message,
          data: responseData is Map<String, dynamic> ? responseData : map,
        );
      }

      if (response.statusCode == 400) {
        return _buildResponse(
          success: false,
          statusCode: 400,
          message: message,
        );
      }

      if (response.statusCode == 401) {
        return _buildResponse(
          success: false,
          statusCode: 401,
          message: 'Authentication required. Please login again.',
        );
      }

      if (response.statusCode == 500) {
        return _buildResponse(
          success: false,
          statusCode: 500,
          message: 'Server error, please try again later',
        );
      }

      return _buildResponse(
        success: false,
        statusCode: response.statusCode,
        message: message,
      );
    } on SocketException {
      return _buildResponse(
        success: false,
        statusCode: 503,
        message: 'Network error. Please check your internet connection.',
      );
    } on TimeoutException catch (e) {
      return _buildResponse(
        success: false,
        statusCode: 408,
        message: e.message,
      );
    } catch (_) {
      return _buildResponse(
        success: false,
        statusCode: 500,
        message: 'Server error, please try again later',
      );
    }
  }

  static Future<Map<String, dynamic>> getMyWithdrawals({String? token}) async {
    final url = Uri.parse('$baseUrl/myWithdrawals');

    try {
      _logDebug('GET MY WITHDRAWALS URL: $url');

      final headers = await ApiClient.authHeaders(token: token);

      final response = await http
          .get(url, headers: headers)
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw TimeoutException('Request timeout. Please try again.');
            },
          );

      _logDebug('GET MY WITHDRAWALS STATUS: ${response.statusCode}');
      _logDebug('GET MY WITHDRAWALS RAW: ${response.body}');

      final map = _safeJsonMap(response.body);
      final responseData = map == null ? null : map['data'];
      final message = _extractMessage(
        map,
        'Failed to fetch withdrawal history. Please try again.',
      );

      if (response.statusCode == 200) {
        return _buildResponse(
          success: true,
          statusCode: response.statusCode,
          message: message,
          data: responseData is Map<String, dynamic> ? responseData : map,
        );
      }

      if (response.statusCode == 401) {
        return _buildResponse(
          success: false,
          statusCode: 401,
          message: 'Authentication required. Please login again.',
        );
      }

      if (response.statusCode == 500) {
        return _buildResponse(
          success: false,
          statusCode: 500,
          message: 'Server error, please try again later',
        );
      }

      return _buildResponse(
        success: false,
        statusCode: response.statusCode,
        message: message,
      );
    } on SocketException {
      return _buildResponse(
        success: false,
        statusCode: 503,
        message: 'Network error. Please check your internet connection.',
      );
    } on TimeoutException catch (e) {
      return _buildResponse(
        success: false,
        statusCode: 408,
        message: e.message,
      );
    } catch (_) {
      return _buildResponse(
        success: false,
        statusCode: 500,
        message: 'Server error, please try again later',
      );
    }
  }
}
