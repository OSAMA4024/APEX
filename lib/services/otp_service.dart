import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';

class OtpService {
  static const String baseUrl = 'https://api.getapextoken.com/api/users';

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

  static Future<Map<String, dynamic>> verifyOtp({
    required String email,
    required String otp,
  }) async {
    if (email.isEmpty || otp.isEmpty) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Email and OTP are required',
      );
    }

    final url = Uri.parse('$baseUrl/verify-otp');
    final requestBody = {'email': email, 'otp': otp};

    try {
      _logDebug('VERIFY OTP URL: $url');
      _logDebug('VERIFY OTP BODY: ${jsonEncode(requestBody)}');

      final response = await http
          .post(
            url,
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode(requestBody),
          )
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw TimeoutException('Request timeout. Please try again.');
            },
          );

      _logDebug('VERIFY OTP STATUS: ${response.statusCode}');
      _logDebug('VERIFY OTP RAW: ${response.body}');

      final map = _safeJsonMap(response.body);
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
          data: map?['data'] ?? map,
        );
      }

      if (response.statusCode == 400) {
        return _buildResponse(
          success: false,
          statusCode: 400,
          message: message,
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
        message: 'No internet connection',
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

  static Future<Map<String, dynamic>> resendOtp({required String email}) async {
    if (email.isEmpty) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Email is required',
      );
    }

    final url = Uri.parse('$baseUrl/resend-otp');
    final requestBody = {'email': email};

    try {
      _logDebug('RESEND OTP URL: $url');
      _logDebug('RESEND OTP BODY: ${jsonEncode(requestBody)}');

      final response = await http
          .post(
            url,
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode(requestBody),
          )
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw TimeoutException('Request timeout. Please try again.');
            },
          );

      _logDebug('RESEND OTP STATUS: ${response.statusCode}');
      _logDebug('RESEND OTP RAW: ${response.body}');

      final map = _safeJsonMap(response.body);
      final message = _extractMessage(
        map,
        'Failed to resend OTP. Please try again.',
      );

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 202) {
        return _buildResponse(
          success: true,
          statusCode: response.statusCode,
          message: message,
          data: map?['data'] ?? map,
        );
      }

      if (response.statusCode == 400) {
        return _buildResponse(
          success: false,
          statusCode: 400,
          message: message,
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
        message: 'No internet connection',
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

class TimeoutException implements Exception {
  final String message;
  TimeoutException(this.message);
}
