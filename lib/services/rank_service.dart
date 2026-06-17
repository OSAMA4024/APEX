import 'dart:convert';
import 'dart:io';

import 'package:apex_investment_project/services/api_client.dart';
import 'package:http/http.dart' as http;

class RankService {
  static const String _baseUrl = 'https://api.getapextoken.com/api/ranks';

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
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
    } catch (_) {}
    return null;
  }

  static String _extractMessage(Map<String, dynamic>? map, String fallback) {
    if (map == null) return fallback;
    return (map['message'] ?? map['error'] ?? map['msg'] ?? fallback)
        .toString();
  }

  static Future<Map<String, dynamic>> fetchUserRank({
    required String userId,
    required String token,
  }) async {
    final uri = Uri.parse('$_baseUrl/user/$userId');

    try {
      final headers = await ApiClient.authHeaders(token: token);
      final response = await http
          .get(uri, headers: headers)
          .timeout(const Duration(seconds: 12));

      final map = _safeJsonMap(response.body);
      final message = _extractMessage(
        map,
        'Failed to load rank details. Please try again.',
      );

      if (response.statusCode == 200 && map != null && map['success'] == true) {
        return _buildResponse(
          success: true,
          statusCode: 200,
          data: map,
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
    } on HttpException {
      return _buildResponse(
        success: false,
        statusCode: 500,
        message: 'Server error. Please try again later.',
      );
    } on FormatException {
      return _buildResponse(
        success: false,
        statusCode: 500,
        message: 'Invalid server response format.',
      );
    } catch (_) {
      return _buildResponse(
        success: false,
        statusCode: 500,
        message: 'Unable to load rank details right now.',
      );
    }
  }

  static Future<Map<String, dynamic>> fetchUserRankLegs({
    required String userId,
    required String token,
  }) async {
    final uri = Uri.parse('$_baseUrl/legs/$userId');

    try {
      final headers = await ApiClient.authHeaders(token: token);
      final response = await http
          .get(uri, headers: headers)
          .timeout(const Duration(seconds: 12));

      final map = _safeJsonMap(response.body);
      final message = _extractMessage(
        map,
        'Failed to load legs details. Please try again.',
      );

      if (response.statusCode == 200 && map != null && map['success'] == true) {
        return _buildResponse(
          success: true,
          statusCode: 200,
          data: map,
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
    } on HttpException {
      return _buildResponse(
        success: false,
        statusCode: 500,
        message: 'Server error. Please try again later.',
      );
    } on FormatException {
      return _buildResponse(
        success: false,
        statusCode: 500,
        message: 'Invalid server response format.',
      );
    } catch (_) {
      return _buildResponse(
        success: false,
        statusCode: 500,
        message: 'Unable to load legs details right now.',
      );
    }
  }

  static Future<Map<String, dynamic>> fetchAllRanks({
    required String token,
  }) async {
    final uri = Uri.parse('$_baseUrl/all');

    try {
      final headers = await ApiClient.authHeaders(token: token);
      final response = await http
          .get(uri, headers: headers)
          .timeout(const Duration(seconds: 12));

      final map = _safeJsonMap(response.body);
      final message = _extractMessage(
        map,
        'Failed to load all ranks. Please try again.',
      );

      if (response.statusCode == 200 && map != null && map['success'] == true) {
        return _buildResponse(
          success: true,
          statusCode: 200,
          data: map,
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
    } on HttpException {
      return _buildResponse(
        success: false,
        statusCode: 500,
        message: 'Server error. Please try again later.',
      );
    } on FormatException {
      return _buildResponse(
        success: false,
        statusCode: 500,
        message: 'Invalid server response format.',
      );
    } catch (_) {
      return _buildResponse(
        success: false,
        statusCode: 500,
        message: 'Unable to load all ranks right now.',
      );
    }
  }

  static Future<Map<String, dynamic>> fetchRewards({
    required String userId,
    required String token,
  }) async {
    final uri = Uri.parse('$_baseUrl/rewards/$userId');

    try {
      final headers = await ApiClient.authHeaders(token: token);
      final response = await http
          .get(uri, headers: headers)
          .timeout(const Duration(seconds: 12));

      final map = _safeJsonMap(response.body);
      final message = _extractMessage(
        map,
        'Failed to load rewards. Please try again.',
      );

      if (response.statusCode == 200 && map != null && map['success'] == true) {
        return _buildResponse(
          success: true,
          statusCode: 200,
          data: map,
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
    } on HttpException {
      return _buildResponse(
        success: false,
        statusCode: 500,
        message: 'Server error. Please try again later.',
      );
    } on FormatException {
      return _buildResponse(
        success: false,
        statusCode: 500,
        message: 'Invalid server response format.',
      );
    } catch (_) {
      return _buildResponse(
        success: false,
        statusCode: 500,
        message: 'Unable to load rewards right now.',
      );
    }
  }

  static Future<Map<String, dynamic>> claimReward({
    required String rewardId,
    required String token,
  }) async {
    final uri = Uri.parse('$_baseUrl/rewards/claim/$rewardId');

    try {
      final headers = await ApiClient.authHeaders(token: token);
      final response = await http
          .post(uri, headers: headers)
          .timeout(const Duration(seconds: 12));

      final map = _safeJsonMap(response.body);
      final message = _extractMessage(
        map,
        'Failed to claim reward. Please try again.',
      );

      if (response.statusCode == 200 && map != null && map['success'] == true) {
        return _buildResponse(
          success: true,
          statusCode: 200,
          data: map,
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
    } on HttpException {
      return _buildResponse(
        success: false,
        statusCode: 500,
        message: 'Server error. Please try again later.',
      );
    } on FormatException {
      return _buildResponse(
        success: false,
        statusCode: 500,
        message: 'Invalid server response format.',
      );
    } catch (_) {
      return _buildResponse(
        success: false,
        statusCode: 500,
        message: 'Unable to claim reward right now.',
      );
    }
  }

  static Future<Map<String, dynamic>> recalculateRank({
    required String userId,
    required String token,
  }) async {
    final uri = Uri.parse('$_baseUrl/recalculate/$userId');

    try {
      final headers = await ApiClient.authHeaders(token: token);
      final response = await http
          .post(uri, headers: headers)
          .timeout(const Duration(seconds: 12));

      final map = _safeJsonMap(response.body);
      final message = _extractMessage(
        map,
        'Failed to recalculate rank. Please try again.',
      );

      if (response.statusCode == 200 && map != null && map['success'] == true) {
        return _buildResponse(
          success: true,
          statusCode: 200,
          data: map,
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
    } on HttpException {
      return _buildResponse(
        success: false,
        statusCode: 500,
        message: 'Server error. Please try again later.',
      );
    } on FormatException {
      return _buildResponse(
        success: false,
        statusCode: 500,
        message: 'Invalid server response format.',
      );
    } catch (_) {
      return _buildResponse(
        success: false,
        statusCode: 500,
        message: 'Unable to recalculate rank right now.',
      );
    }
  }
}
