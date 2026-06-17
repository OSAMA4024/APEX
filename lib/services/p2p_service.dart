import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:apex_investment_project/services/api_client.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class P2PService {
  static const String baseUrl = 'https://api.getapextoken.com/api/p2p';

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

  static Future<Map<String, dynamic>> transfer({
    required String recipientEmail,
    required double amount,
    String? note,
    String? token,
  }) async {
    final normalizedEmail = recipientEmail.trim();
    if (normalizedEmail.isEmpty) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Recipient email is required',
      );
    }

    if (amount <= 0) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Amount must be greater than 0',
      );
    }

    final url = Uri.parse('$baseUrl/transfer');

    try {
      _logDebug('P2P TRANSFER URL: $url');

      final headers = await ApiClient.authHeaders(token: token);

      final requestBody = <String, dynamic>{
        'recipientEmail': normalizedEmail,
        'amount': amount,
      };

      if (note != null && note.trim().isNotEmpty) {
        requestBody['note'] = note.trim();
      }

      final body = jsonEncode(requestBody);
      _logDebug('P2P TRANSFER BODY: $body');

      final response = await http
          .post(url, headers: headers, body: body)
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw TimeoutException('Request timeout. Please try again.');
            },
          );

      _logDebug('P2P TRANSFER STATUS: ${response.statusCode}');
      _logDebug('P2P TRANSFER RAW: ${response.body}');

      final map = _safeJsonMap(response.body);
      final responseData = map == null ? null : map['data'];
      final message = _extractMessage(
        map,
        'Transfer failed. Please try again.',
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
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

  static Future<Map<String, dynamic>> getHistory({String? token}) async {
    final url = Uri.parse('$baseUrl/history');

    try {
      _logDebug('P2P HISTORY URL: $url');

      final headers = await ApiClient.authHeaders(token: token);

      final response = await http
          .get(url, headers: headers)
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw TimeoutException('Request timeout. Please try again.');
            },
          );

      _logDebug('P2P HISTORY STATUS: ${response.statusCode}');
      _logDebug('P2P HISTORY RAW: ${response.body}');

      final map = _safeJsonMap(response.body);
      final responseData = map == null ? null : map['data'];
      final message = _extractMessage(
        map,
        'Failed to fetch P2P transfer history. Please try again.',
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
