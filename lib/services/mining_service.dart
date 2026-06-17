// // import 'dart:convert';
// // import 'dart:io';

// // import 'package:apex_investment_project/services/api_client.dart';
// // import 'package:http/http.dart' as http;
// // import 'package:crypto/crypto.dart';

// // class MiningService {
// //   static const String _baseUrl = 'https://api.getapextoken.com/api/mining';

// //   static Map<String, dynamic> _response({
// //     required bool success,
// //     required int statusCode,
// //     String? message,
// //     Map<String, dynamic>? data,
// //   }) {
// //     return {
// //       'success': success,
// //       'statusCode': statusCode,
// //       'message': message ?? '',
// //       'data': data,
// //     };
// //   }

// //   static Map<String, dynamic>? _toMap(String raw) {
// //     try {
// //       final decoded = jsonDecode(raw);
// //       if (decoded is Map<String, dynamic>) return decoded;
// //     } catch (_) {}
// //     return null;
// //   }

// //   static String _extractMessage(Map<String, dynamic>? map, String fallback) {
// //     if (map == null) return fallback;
// //     return (map['message'] ?? map['error'] ?? map['msg'] ?? fallback)
// //         .toString();
// //   }

// //   static Future<Map<String, dynamic>> _handleHttp(
// //     Future<http.Response> request,
// //   ) async {
// //     try {
// //       final response = await request.timeout(const Duration(seconds: 15));
// //       final bodyMap = _toMap(response.body);
// //       final ok = response.statusCode >= 200 && response.statusCode < 300;

// //       if (ok && bodyMap != null) {
// //         return _response(
// //           success: true,
// //           statusCode: response.statusCode,
// //           message: _extractMessage(bodyMap, 'Success'),
// //           data: bodyMap,
// //         );
// //       }

// //       return _response(
// //         success: false,
// //         statusCode: response.statusCode,
// //         message: _extractMessage(bodyMap, 'Request failed. Please try again.'),
// //         data: bodyMap,
// //       );
// //     } on SocketException {
// //       return _response(
// //         success: false,
// //         statusCode: 503,
// //         message: 'Network error. Please check your internet connection.',
// //       );
// //     } on HttpException {
// //       return _response(
// //         success: false,
// //         statusCode: 500,
// //         message: 'Server error. Please try again later.',
// //       );
// //     } on FormatException {
// //       return _response(
// //         success: false,
// //         statusCode: 500,
// //         message: 'Invalid server response format.',
// //       );
// //     } catch (_) {
// //       return _response(
// //         success: false,
// //         statusCode: 500,
// //         message: 'Something went wrong. Please try again.',
// //       );
// //     }
// //   }

// //   static Future<Map<String, dynamic>> fetchConfig() async {
// //     final uri = Uri.parse('$_baseUrl/config');
// //     return _handleHttp(http.get(uri));
// //   }

// //   static Future<Map<String, dynamic>> _authedGet(String path) async {
// //     final token = await ApiClient.getToken();
// //     if (token == null || token.isEmpty) {
// //       return _response(
// //         success: false,
// //         statusCode: 401,
// //         message: 'Authentication required. Please login again.',
// //       );
// //     }

// //     final headers = await ApiClient.authHeaders(token: token);
// //     final uri = Uri.parse('$_baseUrl$path');
// //     return _handleHttp(http.get(uri, headers: headers));
// //   }

// //   static Future<Map<String, dynamic>> _authedPost(
// //     String path, {
// //     Map<String, dynamic>? body,
// //   }) async {
// //     final token = await ApiClient.getToken();
// //     if (token == null || token.isEmpty) {
// //       return _response(
// //         success: false,
// //         statusCode: 401,
// //         message: 'Authentication required. Please login again.',
// //       );
// //     }

// //     final headers = await ApiClient.authHeaders(token: token);
// //     final uri = Uri.parse('$_baseUrl$path');

// //     if (body == null) {
// //       return _handleHttp(http.post(uri, headers: headers));
// //     }

// //     return _handleHttp(
// //       http.post(uri, headers: headers, body: jsonEncode(body)),
// //     );
// //   }

// //   static Future<Map<String, dynamic>> status() => _authedGet('/status');

// //   static Future<Map<String, dynamic>> start() => _authedPost('/start');

// //   static Future<Map<String, dynamic>> ping() => _authedPost('/ping');

// //   static Future<Map<String, dynamic>> stop() => _authedPost('/stop');

// //   static Future<Map<String, dynamic>> boost({
// //     required String userId,
// //     required int adsCompleted,
// //     required bool boostActive,
// //     required String rewardType,
// //     required int tokenMultiplier,
// //   }) {
// //     return _authedPost(
// //       '/boost',
// //       body: {
// //         'user_id': userId,
// //         'ads_completed': adsCompleted,
// //         'boost_active': boostActive,
// //         'reward_type': rewardType,
// //         'token_multiplier': tokenMultiplier,
// //       },
// //     );
// //   }

// //   static Future<Map<String, dynamic>> adWatched({
// //     required String rewardId,
// //     required String adUnitId,
// //     String adNetwork = 'admob',
// //   }) {
// //     return _authedPost(
// //       '/ad-watched',
// //       body: {
// //         'adNetwork': adNetwork,
// //         'rewardId': rewardId,
// //         'adUnitId': adUnitId,
// //       },
// //     );
// //   }

// //   // Generate HMAC-SHA256 token for AdMob SSV using the provided secret.
// //   // IMPORTANT: Never embed production secrets in client apps. This helper
// //   // is provided to support local/dev testing only. Server-side generation
// //   // and verification is strongly recommended for production.
// //   static String generateToken(Map<String, String> params, String secret) {
// //     // Sort keys alphabetically and url-encode values
// //     final keys = params.keys.toList()..sort();
// //     final parts = <String>[];
// //     for (final k in keys) {
// //       final v = params[k] ?? '';
// //       parts.add('$k=${Uri.encodeQueryComponent(v)}');
// //     }
// //     final sorted = parts.join('&');

// //     final key = utf8.encode(secret);
// //     final bytes = utf8.encode(sorted);
// //     final hmac = Hmac(sha256, key);
// //     final digest = hmac.convert(bytes);
// //     return digest.toString(); // hex digest
// //   }

// //   // Call the backend SSV endpoint for AdMob.
// //   static Future<Map<String, dynamic>> sendAdmobSsv({
// //     required String adUnitId,
// //     required String rewardAmount,
// //     required String rewardType,
// //     required String userId,
// //     required int timestamp,
// //     String? secret, // optional dev secret for local testing only
// //   }) async {
// //     final token = await ApiClient.getToken();
// //     if (token == null || token.isEmpty) {
// //       return _response(
// //         success: false,
// //         statusCode: 401,
// //         message: 'Authentication required. Please login again.',
// //       );
// //     }

// //     final headers = await ApiClient.authHeaders(token: token);

// //     final params = {
// //       'ad_unit_id': adUnitId,
// //       'reward_amount': rewardAmount,
// //       'reward_type': rewardType,
// //       'timestamp': timestamp.toString(),
// //       'user_id': userId,
// //     };

// //     if (secret != null && secret.isNotEmpty) {
// //       final t = generateToken(params, secret);
// //       params['token'] = t;
// //     }

// //     final uri = Uri.parse(
// //       '$_baseUrl/admob/ssv',
// //     ).replace(queryParameters: params);
// //     return _handleHttp(http.get(uri, headers: headers));
// //   }
// // }
// // Mining Service

// import 'dart:convert';
// import 'dart:io';

// import 'package:apex_investment_project/services/api_client.dart';
// import 'package:http/http.dart' as http;

// class MiningService {
//   static const String _baseUrl = 'https://api.getapextoken.com/api/mining';

//   static Map<String, dynamic> _response({
//     required bool success,
//     required int statusCode,
//     String? message,
//     Map<String, dynamic>? data,
//   }) {
//     return {
//       'success': success,
//       'statusCode': statusCode,
//       'message': message ?? '',
//       'data': data,
//     };
//   }

//   static Map<String, dynamic>? _toMap(String raw) {
//     try {
//       final decoded = jsonDecode(raw);
//       if (decoded is Map<String, dynamic>) return decoded;
//     } catch (_) {}
//     return null;
//   }

//   static Future<Map<String, dynamic>> getMyMigrationRequests() =>
//       _authedGet('/migration/my-requests');

//   static Future<Map<String, dynamic>> submitMigrationRequest() =>
//       _authedPost('/migration/request');
//   static String _extractMessage(Map<String, dynamic>? map, String fallback) {
//     if (map == null) return fallback;
//     return (map['message'] ?? map['error'] ?? map['msg'] ?? fallback)
//         .toString();
//   }

//   static Future<Map<String, dynamic>> _handleHttp(
//     Future<http.Response> request,
//   ) async {
//     try {
//       final response = await request.timeout(const Duration(seconds: 15));
//       final bodyMap = _toMap(response.body);
//       final ok = response.statusCode >= 200 && response.statusCode < 300;

//       if (ok && bodyMap != null) {
//         return _response(
//           success: true,
//           statusCode: response.statusCode,
//           message: _extractMessage(bodyMap, 'Success'),
//           data: bodyMap,
//         );
//       }

//       return _response(
//         success: false,
//         statusCode: response.statusCode,
//         message: _extractMessage(bodyMap, 'Request failed. Please try again.'),
//         data: bodyMap,
//       );
//     } on SocketException {
//       return _response(
//         success: false,
//         statusCode: 503,
//         message: 'Network error. Please check your internet connection.',
//       );
//     } on HttpException {
//       return _response(
//         success: false,
//         statusCode: 500,
//         message: 'Server error. Please try again later.',
//       );
//     } on FormatException {
//       return _response(
//         success: false,
//         statusCode: 500,
//         message: 'Invalid server response format.',
//       );
//     } catch (_) {
//       return _response(
//         success: false,
//         statusCode: 500,
//         message: 'Something went wrong. Please try again.',
//       );
//     }
//   }

//   static Future<Map<String, dynamic>> fetchConfig() async {
//     final uri = Uri.parse('$_baseUrl/config');
//     return _handleHttp(http.get(uri));
//   }

//   static Future<Map<String, dynamic>> _authedGet(String path) async {
//     final token = await ApiClient.getToken();
//     if (token == null || token.isEmpty) {
//       return _response(
//         success: false,
//         statusCode: 401,
//         message: 'Authentication required. Please login again.',
//       );
//     }

//     final headers = await ApiClient.authHeaders(token: token);
//     final uri = Uri.parse('$_baseUrl$path');
//     return _handleHttp(http.get(uri, headers: headers));
//   }

//   static Future<Map<String, dynamic>> _authedPost(
//     String path, {
//     Map<String, dynamic>? body,
//   }) async {
//     final token = await ApiClient.getToken();
//     if (token == null || token.isEmpty) {
//       return _response(
//         success: false,
//         statusCode: 401,
//         message: 'Authentication required. Please login again.',
//       );
//     }

//     final baseHeaders = await ApiClient.authHeaders(token: token);
//     final uri = Uri.parse('$_baseUrl$path');

//     if (body == null) {
//       return _handleHttp(http.post(uri, headers: baseHeaders));
//     }

//     final headers = {...baseHeaders, 'Content-Type': 'application/json'};
//     return _handleHttp(
//       http.post(uri, headers: headers, body: jsonEncode(body)),
//     );
//   }

//   static Future<Map<String, dynamic>> status() => _authedGet('/status');

//   static Future<Map<String, dynamic>> start() => _authedPost('/start');

//   static Future<Map<String, dynamic>> ping() => _authedPost('/ping');

//   static Future<Map<String, dynamic>> stop() => _authedPost('/stop');

//   static Future<Map<String, dynamic>> adWatched({
//     required String rewardId,
//     required String adUnitId,
//     String adNetwork = 'admob',
//   }) {
//     return _authedPost(
//       '/ad-watched',
//       body: {
//         'adNetwork': adNetwork,
//         'rewardId': rewardId,
//         'adUnitId': adUnitId,
//       },
//     );
//   }
// }
// Mining Service

import 'dart:convert';
import 'dart:io';

import 'package:apex_investment_project/services/api_client.dart';
import 'package:http/http.dart' as http;

class MiningService {
  static const String _baseUrl = 'https://api.getapextoken.com/api/mining';

  static Map<String, dynamic> _response({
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

  static Map<String, dynamic>? _toMap(String raw) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) return decoded;
    } catch (_) {}
    return null;
  }

  static String _extractMessage(Map<String, dynamic>? map, String fallback) {
    if (map == null) return fallback;
    return (map['message'] ?? map['error'] ?? map['msg'] ?? fallback)
        .toString();
  }

  static Future<Map<String, dynamic>> _handleHttp(
    Future<http.Response> request,
  ) async {
    try {
      final response = await request.timeout(const Duration(seconds: 15));
      final bodyMap = _toMap(response.body);
      final ok = response.statusCode >= 200 && response.statusCode < 300;

      if (ok && bodyMap != null) {
        return _response(
          success: true,
          statusCode: response.statusCode,
          message: _extractMessage(bodyMap, 'Success'),
          data: bodyMap,
        );
      }

      return _response(
        success: false,
        statusCode: response.statusCode,
        message: _extractMessage(bodyMap, 'Request failed. Please try again.'),
        data: bodyMap,
      );
    } on SocketException {
      return _response(
        success: false,
        statusCode: 503,
        message: 'Network error. Please check your internet connection.',
      );
    } on HttpException {
      return _response(
        success: false,
        statusCode: 500,
        message: 'Server error. Please try again later.',
      );
    } on FormatException {
      return _response(
        success: false,
        statusCode: 500,
        message: 'Invalid server response format.',
      );
    } catch (_) {
      return _response(
        success: false,
        statusCode: 500,
        message: 'Something went wrong. Please try again.',
      );
    }
  }

  static Future<Map<String, dynamic>> fetchConfig() async {
    final uri = Uri.parse('$_baseUrl/config');
    return _handleHttp(http.get(uri));
  }

  static Future<Map<String, dynamic>> _authedGet(String path) async {
    final token = await ApiClient.getToken();
    if (token == null || token.isEmpty) {
      return _response(
        success: false,
        statusCode: 401,
        message: 'Authentication required. Please login again.',
      );
    }

    final headers = await ApiClient.authHeaders(token: token);
    final uri = Uri.parse('$_baseUrl$path');
    return _handleHttp(http.get(uri, headers: headers));
  }

  static Future<Map<String, dynamic>> _authedPost(
    String path, {
    Map<String, dynamic>? body,
  }) async {
    final token = await ApiClient.getToken();
    if (token == null || token.isEmpty) {
      return _response(
        success: false,
        statusCode: 401,
        message: 'Authentication required. Please login again.',
      );
    }

    final baseHeaders = await ApiClient.authHeaders(token: token);
    final uri = Uri.parse('$_baseUrl$path');

    if (body == null) {
      return _handleHttp(http.post(uri, headers: baseHeaders));
    }

    final headers = {...baseHeaders, 'Content-Type': 'application/json'};
    return _handleHttp(
      http.post(uri, headers: headers, body: jsonEncode(body)),
    );
  }

  // ── Mining lifecycle ───────────────────────────────────────────────────────

  static Future<Map<String, dynamic>> status() => _authedGet('/status');

  static Future<Map<String, dynamic>> start() => _authedPost('/start');

  static Future<Map<String, dynamic>> ping() => _authedPost('/ping');

  static Future<Map<String, dynamic>> stop() => _authedPost('/stop');

  static Future<Map<String, dynamic>> adWatched({
    required String rewardId,
    required String adUnitId,
    String adNetwork = 'admob',
  }) {
    return _authedPost(
      '/ad-watched',
      body: {
        'adNetwork': adNetwork,
        'rewardId': rewardId,
        'adUnitId': adUnitId,
      },
    );
  }

  // ── Mining Migration ───────────────────────────────────────────────────────

  /// Fetch the current user's migration request history (latest first).
  static Future<Map<String, dynamic>> myMigrationRequests() =>
      _authedGet('/migration/my-requests');

  /// Submit a new migration request. No body required — backend reads the
  /// user's current Mining Wallet balance.
  static Future<Map<String, dynamic>> createMigrationRequest() =>
      _authedPost('/migration/request');
}
