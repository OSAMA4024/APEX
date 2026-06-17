import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:apex_investment_project/services/api_client.dart';
import 'package:http_parser/http_parser.dart';

class TransactionService {
  static const String baseUrl = 'https://api.getapextoken.com/api/transactions';
  static const String gatewayUrl = 'https://api.getapextoken.com/api/gateways';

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

  /// Aggregates recent activity from existing endpoints.
  /// No new backend route required — reuses myTransactions,
  /// bonusHistory, and profitShareHistory.
  static Future<Map<String, dynamic>> fetchWalletHistory({
    required String token,
  }) async {
    const String url = 'https://api.getapextoken.com/api/wallet-history/my';

    if (token.isEmpty) {
      return _buildResponse(
        success: false,
        statusCode: 401,
        message: 'Authentication required.',
      );
    }

    try {
      _logDebug('FETCH WALLET HISTORY URL: $url');

      final headers = await ApiClient.authHeaders(token: token);
      final response = await http
          .get(Uri.parse(url), headers: headers)
          .timeout(
            const Duration(seconds: 12),
            onTimeout: () {
              throw TimeoutException('Request timeout. Please try again.');
            },
          );

      _logDebug('FETCH WALLET HISTORY CODE: ${response.statusCode}');
      _logDebug('FETCH WALLET HISTORY RAW: ${response.body}');

      if (response.statusCode == 200) {
        final map = _safeJsonMap(response.body);
        if (map != null) {
          return _buildResponse(
            success: true,
            statusCode: 200,
            message: 'Wallet history fetched successfully',
            data: map['data'] ?? map,
          );
        }
      }

      if (response.statusCode == 401) {
        return _buildResponse(
          success: false,
          statusCode: 401,
          message: 'Unauthorized. Invalid or expired token.',
        );
      }

      final map = _safeJsonMap(response.body);
      return _buildResponse(
        success: false,
        statusCode: response.statusCode,
        message: _extractMessage(map, 'Failed to fetch wallet history'),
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

  static Future<Map<String, dynamic>> fetchRecentTransactions({
    required String token,
  }) async {
    if (token.isEmpty) {
      return _buildResponse(
        success: false,
        statusCode: 401,
        message: 'Authentication required.',
      );
    }

    try {
      // Fire all calls in parallel
      final results = await Future.wait([
        fetchBonusHistory(token: token).timeout(
          const Duration(seconds: 10),
          onTimeout: () => {'success': false, 'data': null},
        ),
        fetchProfitShareHistory(token: token, page: 1, limit: 10).timeout(
          const Duration(seconds: 10),
          onTimeout: () => {'success': false, 'data': null},
        ),
        fetchWalletHistory(token: token).timeout(
          const Duration(seconds: 12),
          onTimeout: () => {'success': false, 'data': null},
        ),
      ]);

      final bonusResult = results[0];
      final profitResult = results[1];
      final walletResult = results[2];

      // ── wallet history entries → deposits, withdrawals, p2p ──────────────────
      final List<dynamic> allEntries =
          (walletResult['data']?['entries'] as List?) ?? [];

      final List<dynamic> deposits = [];
      final List<dynamic> withdrawals = [];
      final List<dynamic> p2pSent = [];
      final List<dynamic> p2pReceived = [];

      for (final entry in allEntries) {
        if (entry is! Map<String, dynamic>) continue;

        final walletType = (entry['walletType'] ?? '').toString().toLowerCase();
        final entryType = (entry['entryType'] ?? '').toString().toLowerCase();
        final sourceType = (entry['sourceType'] ?? '').toString().toLowerCase();

        if (sourceType.contains('p2p')) {
          if (entryType == 'debit') {
            p2pSent.add(entry);
          } else {
            p2pReceived.add(entry);
          }
        } else if (sourceType.contains('deposit') ||
            sourceType.contains('transaction') ||
            (entryType == 'credit' &&
                walletType == 'account_balance' &&
                !sourceType.contains('bonus') &&
                !sourceType.contains('roi') &&
                !sourceType.contains('profit'))) {
          deposits.add(entry);
        } else if (sourceType.contains('withdraw') ||
            (entryType == 'debit' && walletType == 'account_balance')) {
          withdrawals.add(entry);
        }
      }

      // ── bonuses ───────────────────────────────────────────────────────────────
      final bonusData = bonusResult['data'];
      final List<dynamic> bonuses =
          (bonusData?['bonuses'] as List?) ??
          (bonusData?['bonusHistory'] as List?) ??
          [];
      final List<dynamic> roiClaims = (bonusData?['roiClaims'] as List?) ?? [];

      // ── profit shares ─────────────────────────────────────────────────────────
      final profitData = profitResult['data'];
      final List<dynamic> profitShares =
          (profitData?['profitShares'] as List?) ??
          (profitData?['history'] as List?) ??
          [];

      return _buildResponse(
        success: true,
        statusCode: 200,
        message: 'Recent transactions fetched successfully',
        data: {
          'deposits': deposits,
          'withdrawals': withdrawals,
          'p2pSent': p2pSent,
          'p2pReceived': p2pReceived,
          'bonuses': bonuses,
          'roiClaims': roiClaims,
          'profitShares': profitShares,
        },
      );
    } on SocketException {
      return _buildResponse(
        success: false,
        statusCode: 503,
        message: 'Network error. Please check your internet connection.',
      );
    } catch (e) {
      _logDebug('FETCH RECENT TRANSACTIONS ERROR: $e');
      return _buildResponse(
        success: false,
        statusCode: 500,
        message: 'Failed to load recent activity.',
      );
    }
  }

  static Future<Map<String, dynamic>> createTransaction({
    required String amount,
    required String screenshot,
    required String accountName,
    required String transactionid,
    String status = 'pending',
    String? token,
  }) async {
    if (token == null || token.isEmpty) {
      return _buildResponse(
        success: false,
        statusCode: 401,
        message: 'Authentication required. Please login again.',
      );
    }

    if (amount.isEmpty) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Amount is required',
      );
    }

    final url = Uri.parse('$baseUrl/createTransaction');

    final file = File(screenshot);
    if (!file.existsSync()) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Screenshot file not found',
      );
    }

    final lowerPath = screenshot.toLowerCase();
    final ext = lowerPath.contains('.') ? lowerPath.split('.').last : '';
    final isImage = ['jpg', 'jpeg', 'png', 'webp', 'gif'].contains(ext);
    if (!isImage) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Only image files are allowed',
      );
    }

    try {
      _logDebug('CREATE TRANSACTION URL: $url');
      _logDebug(
        'CREATE TRANSACTION FIELDS - amount: $amount, accountName: $accountName, transactionId: $transactionid',
      );

      final headers = await ApiClient.authHeaders(token: token);
      headers.remove('Content-Type');

      final request = http.MultipartRequest('POST', url);
      request.headers.addAll(headers);
      request.fields['accountName'] = accountName;
      request.fields['transactionId'] = transactionid;
      request.fields['amount'] = amount;
      request.fields['status'] = status;

      _logDebug('CREATE TRANSACTION REQUEST FIELDS: ${request.fields}');

      final contentType = ext == 'png'
          ? MediaType('image', 'png')
          : ext == 'webp'
          ? MediaType('image', 'webp')
          : ext == 'gif'
          ? MediaType('image', 'gif')
          : MediaType('image', 'jpeg');

      request.files.add(
        await http.MultipartFile.fromPath(
          'screenshot',
          screenshot,
          filename: 'screenshot.$ext',
          contentType: contentType,
        ),
      );

      final streamedResponse = await request.send().timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          throw TimeoutException('Request timeout. Please try again.');
        },
      );

      final response = await http.Response.fromStream(streamedResponse);

      _logDebug('CREATE TRANSACTION STATUS: ${response.statusCode}');
      _logDebug('CREATE TRANSACTION RAW: ${response.body}');

      final map = _safeJsonMap(response.body);
      final message = _extractMessage(
        map,
        'Transaction creation failed. Please try again.',
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final transaction = map?['transaction'] ?? map?['data']?['transaction'];

        return _buildResponse(
          success: true,
          statusCode: response.statusCode,
          message: message,
          data: {'transaction': transaction},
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
    } on SocketException catch (e) {
      _logDebug('FETCH AVAILABLE DOWNCHAIN PROFIT SHARES ERROR: $e');
      return _buildResponse(
        success: false,
        statusCode: 503,
        message: 'Network error. Please check your internet connection.',
      );
    } on TimeoutException catch (e) {
      _logDebug('FETCH AVAILABLE DOWNCHAIN PROFIT SHARES TIMEOUT: $e');
      return _buildResponse(
        success: false,
        statusCode: 408,
        message: e.message,
      );
    } catch (e) {
      _logDebug('FETCH AVAILABLE DOWNCHAIN PROFIT SHARES ERROR: $e');
      return _buildResponse(
        success: false,
        statusCode: 500,
        message: 'Server error, please try again later',
      );
    }
  }

  static Future<Map<String, dynamic>> getAllGateways({String? token}) async {
    final url = Uri.parse('$gatewayUrl/getAllGateways');

    try {
      _logDebug('FETCH GATEWAYS URL: $url');

      final headers = await ApiClient.authHeaders(token: token);

      final response = await http
          .get(url, headers: headers)
          .timeout(
            const Duration(seconds: 30),
            onTimeout: () {
              throw TimeoutException(
                'Request timeout. Please try again. The profit share data is taking longer than usual to load.',
              );
            },
          );

      _logDebug('FETCH GATEWAYS STATUS: ${response.statusCode}');
      _logDebug('FETCH GATEWAYS RAW: ${response.body}');

      if (response.statusCode == 200) {
        List<dynamic> gateways = [];
        try {
          final decoded = jsonDecode(response.body);
          if (decoded is List) {
            gateways = decoded;
          } else if (decoded is Map<String, dynamic>) {
            gateways =
                decoded['gateways'] ?? decoded['data']?['gateways'] ?? [];
          }
        } catch (_) {
          gateways = [];
        }

        return _buildResponse(
          success: true,
          statusCode: 200,
          message: 'Gateways fetched successfully',
          data: {'gateways': gateways},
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

      final map = _safeJsonMap(response.body);
      final message = _extractMessage(
        map,
        'Failed to fetch gateways. Please try again.',
      );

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

  static Future<Map<String, dynamic>> getRoiDetails({
    required String email,
    required String otp,
  }) async {
    const String roiUrl = 'https://api.getapextoken.com/api/roi';
    final url = Uri.parse(roiUrl);

    try {
      _logDebug('FETCH ROI URL: $url');

      final headers = {'Content-Type': 'application/json'};

      final body = jsonEncode({'email': email, 'otp': otp});

      final response = await http
          .post(url, headers: headers, body: body)
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw TimeoutException('Request timeout. Please try again.');
            },
          );

      _logDebug('FETCH ROI STATUS: ${response.statusCode}');
      _logDebug('FETCH ROI RAW: ${response.body}');

      if (response.statusCode == 200) {
        final map = _safeJsonMap(response.body);
        if (map != null) {
          final isActive = map['isActive'] ?? false;
          final rate = map['rate'] ?? 0;
          return _buildResponse(
            success: true,
            statusCode: 200,
            message: 'ROI details fetched successfully',
            data: {'isActive': isActive, 'rate': rate},
          );
        }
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
        message: 'Failed to fetch ROI details',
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

  static Future<Map<String, dynamic>> getMyTransactions({
    required String token,
  }) async {
    if (token.isEmpty) {
      return _buildResponse(
        success: false,
        statusCode: 401,
        message: 'Authentication required. Please login again.',
      );
    }

    const String baseLocalUrl = 'https://api.getapextoken.com/api/transactions';
    final url = Uri.parse('$baseLocalUrl/myTransactions');

    try {
      _logDebug('GET MY TRANSACTIONS URL: $url');

      final headers = await ApiClient.authHeaders(token: token);

      final response = await http
          .get(url, headers: headers)
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw TimeoutException('Request timeout. Please try again.');
            },
          );

      _logDebug('GET MY TRANSACTIONS CODE: ${response.statusCode}');
      _logDebug('GET MY TRANSACTIONS RAW: ${response.body}');

      if (response.statusCode == 200) {
        final map = _safeJsonMap(response.body);
        if (map != null) {
          final transactions = map['transactions'] ?? [];
          final count = map['count'] ?? 0;
          return _buildResponse(
            success: true,
            statusCode: 200,
            message: map['message']?.toString() ?? 'Success',
            data: {'transactions': transactions, 'count': count},
          );
        }
      }

      if (response.statusCode == 401) {
        return _buildResponse(
          success: false,
          statusCode: 401,
          message: 'Unauthorized. Invalid or expired token.',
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
        message: 'Failed to load transactions',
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

  static Future<Map<String, dynamic>> updateTransactionStatus({
    required String transactionId,
    required String token,
  }) async {
    const String baseLocalUrl = 'http://localhost:5000/api/transactions';
    final url = Uri.parse(
      '$baseLocalUrl/updateTransactionStatus/$transactionId',
    );

    try {
      _logDebug('UPDATE TRANSACTION STATUS URL: $url');

      final headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };

      final body = jsonEncode({'token': token});

      final response = await http
          .put(url, headers: headers, body: body)
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw TimeoutException('Request timeout. Please try again.');
            },
          );

      _logDebug('UPDATE TRANSACTION STATUS CODE: ${response.statusCode}');
      _logDebug('UPDATE TRANSACTION STATUS RAW: ${response.body}');

      if (response.statusCode == 200) {
        final map = _safeJsonMap(response.body);
        if (map != null) {
          final user = map['user'] ?? map;
          return _buildResponse(
            success: true,
            statusCode: 200,
            message: 'Transaction status updated successfully',
            data: {'user': user},
          );
        }
      }

      if (response.statusCode == 401) {
        return _buildResponse(
          success: false,
          statusCode: 401,
          message: 'Unauthorized. Invalid or expired token.',
        );
      }

      if (response.statusCode == 404) {
        return _buildResponse(
          success: false,
          statusCode: 404,
          message: 'Transaction not found.',
        );
      }

      if (response.statusCode == 500) {
        return _buildResponse(
          success: false,
          statusCode: 500,
          message: 'Server error, please try again later',
        );
      }

      final map = _safeJsonMap(response.body);
      final message = _extractMessage(
        map,
        'Failed to update transaction status',
      );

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

  static Future<Map<String, dynamic>> fetchUserDetails({
    required String userId,
    required String token,
  }) async {
    const String baseUrl = 'https://api.getapextoken.com/api/users';
    final urls = <Uri>[
      Uri.parse('$baseUrl/$userId'),
      Uri.parse(baseUrl),
      Uri.parse('$baseUrl/me'),
    ];

    try {
      final headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };

      int? lastStatusCode;
      Map<String, dynamic>? lastMap;

      for (final url in urls) {
        _logDebug('FETCH USER DETAILS URL: $url');

        final response = await http
            .get(url, headers: headers)
            .timeout(
              const Duration(seconds: 10),
              onTimeout: () {
                throw TimeoutException('Request timeout. Please try again.');
              },
            );

        _logDebug('FETCH USER DETAILS CODE: ${response.statusCode}');
        _logDebug('FETCH USER DETAILS RAW: ${response.body}');

        lastStatusCode = response.statusCode;
        lastMap = _safeJsonMap(response.body);

        if (response.statusCode == 200 && lastMap != null) {
          return _buildResponse(
            success: true,
            statusCode: 200,
            message: 'User details fetched successfully',
            data: lastMap,
          );
        }

        if (response.statusCode == 401) {
          return _buildResponse(
            success: false,
            statusCode: 401,
            message: 'Unauthorized. Invalid or expired token.',
          );
        }
      }

      final message = _extractMessage(lastMap, 'Failed to fetch user details');

      return _buildResponse(
        success: false,
        statusCode: lastStatusCode ?? 500,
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

  static Future<Map<String, dynamic>> purchaseApex({
    required num apexCoinsAmount,
    required String paymentSource,
    String? token,
  }) async {
    const String baseUrl = 'https://api.getapextoken.com/api/users';
    final url = Uri.parse('$baseUrl/purchaseApex');

    if (token == null || token.isEmpty) {
      return _buildResponse(
        success: false,
        statusCode: 401,
        message: 'Authentication required. Please login again.',
      );
    }

    if (apexCoinsAmount <= 0) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Apex coins amount must be greater than zero.',
      );
    }

    if (paymentSource != 'accountBalance' && paymentSource != 'p2pWallet') {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Invalid payment source.',
      );
    }

    try {
      _logDebug('PURCHASE APEX URL: $url');
      _logDebug(
        'PURCHASE APEX BODY: {"apexCoinsAmount": $apexCoinsAmount, "paymentSource": "$paymentSource"}',
      );

      final headers = await ApiClient.authHeaders(token: token);

      final response = await http
          .post(
            url,
            headers: headers,
            body: jsonEncode({
              'apexCoinsAmount': apexCoinsAmount,
              'paymentSource': paymentSource,
            }),
          )
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw TimeoutException('Request timeout. Please try again.');
            },
          );

      _logDebug('PURCHASE APEX STATUS: ${response.statusCode}');
      _logDebug('PURCHASE APEX RAW: ${response.body}');

      final map = _safeJsonMap(response.body);
      final message = _extractMessage(
        map,
        'Purchase failed. Please try again.',
      );

      if (response.statusCode == 200) {
        return _buildResponse(
          success: true,
          statusCode: response.statusCode,
          message: message,
          data: map ?? {},
        );
      }

      if (response.statusCode == 401) {
        return _buildResponse(
          success: false,
          statusCode: 401,
          message: 'Unauthorized. Invalid or expired token.',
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
        data: map ?? {},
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

  static Future<Map<String, dynamic>> lockApexCoins({
    required num amount,
    String? token,
  }) async {
    const String baseUrl = 'https://api.getapextoken.com/api/users';
    final url = Uri.parse('$baseUrl/lockApexCoins');

    if (token == null || token.isEmpty) {
      return _buildResponse(
        success: false,
        statusCode: 401,
        message: 'Authentication required. Please login again.',
      );
    }

    if (amount <= 0) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Lock amount must be greater than zero.',
      );
    }

    try {
      _logDebug('LOCK APEX COINS URL: $url');
      _logDebug('LOCK APEX COINS BODY: {"amount": $amount}');

      final headers = await ApiClient.authHeaders(token: token);

      final response = await http
          .post(url, headers: headers, body: jsonEncode({'amount': amount}))
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw TimeoutException('Request timeout. Please try again.');
            },
          );

      _logDebug('LOCK APEX COINS STATUS: ${response.statusCode}');
      _logDebug('LOCK APEX COINS RAW: ${response.body}');

      final map = _safeJsonMap(response.body);
      final message = _extractMessage(
        map,
        'Failed to lock ApexCoins. Please try again.',
      );

      if (response.statusCode == 200) {
        return _buildResponse(
          success: true,
          statusCode: response.statusCode,
          message: message,
          data: map ?? {},
        );
      }

      if (response.statusCode == 401) {
        return _buildResponse(
          success: false,
          statusCode: 401,
          message: 'Unauthorized. Invalid or expired token.',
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

  static Future<Map<String, dynamic>> requestUnlockApexCoins({
    required String entryId,
    String? token,
  }) async {
    const String baseUrl = 'https://api.getapextoken.com/api/users';
    final url = Uri.parse('$baseUrl/requestUnlock');

    if (token == null || token.isEmpty) {
      return _buildResponse(
        success: false,
        statusCode: 401,
        message: 'Authentication required. Please login again.',
      );
    }

    if (entryId.isEmpty) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Entry ID is required.',
      );
    }

    try {
      _logDebug('REQUEST UNLOCK APEX COINS URL: $url');
      _logDebug('REQUEST UNLOCK APEX COINS BODY: {"entryId": "$entryId"}');

      final headers = await ApiClient.authHeaders(token: token);

      final response = await http
          .post(url, headers: headers, body: jsonEncode({'entryId': entryId}))
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw TimeoutException('Request timeout. Please try again.');
            },
          );

      _logDebug('REQUEST UNLOCK APEX COINS STATUS: ${response.statusCode}');
      _logDebug('REQUEST UNLOCK APEX COINS RAW: ${response.body}');

      final map = _safeJsonMap(response.body);
      final message = _extractMessage(
        map,
        'Failed to request unlock. Please try again.',
      );

      if (response.statusCode == 200) {
        return _buildResponse(
          success: true,
          statusCode: response.statusCode,
          message: message,
          data: map ?? {},
        );
      }

      if (response.statusCode == 401) {
        return _buildResponse(
          success: false,
          statusCode: 401,
          message: 'Unauthorized. Invalid or expired token.',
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

  static Future<Map<String, dynamic>> fetchMyUnlockRequestStatus({
    required String token,
  }) async {
    const String baseUrl = 'https://api.getapextoken.com/api/users';
    final url = Uri.parse('$baseUrl/myUnlockRequestStatus');

    if (token.isEmpty) {
      return _buildResponse(
        success: false,
        statusCode: 401,
        message: 'Authentication required. Please login again.',
      );
    }

    try {
      _logDebug('FETCH MY UNLOCK REQUEST STATUS URL: $url');

      final headers = await ApiClient.authHeaders(token: token);

      final response = await http
          .get(url, headers: headers)
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw TimeoutException('Request timeout. Please try again.');
            },
          );

      _logDebug('FETCH MY UNLOCK REQUEST STATUS CODE: ${response.statusCode}');
      _logDebug('FETCH MY UNLOCK REQUEST STATUS RAW: ${response.body}');

      final map = _safeJsonMap(response.body);
      final message = _extractMessage(
        map,
        'Failed to fetch unlock request status.',
      );

      if (response.statusCode == 200) {
        return _buildResponse(
          success: true,
          statusCode: 200,
          message: message,
          data: map ?? {},
        );
      }

      if (response.statusCode == 401) {
        return _buildResponse(
          success: false,
          statusCode: 401,
          message: 'Unauthorized. Invalid or expired token.',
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

  // Legacy method - redirects to requestUnlockApexCoins for backward compatibility
  static Future<Map<String, dynamic>> unstakeApexCoins({
    required num amount,
    required String entryId,
    String? token,
  }) async {
    return requestUnlockApexCoins(entryId: entryId, token: token);
  }

  static Future<Map<String, dynamic>> claimDailyProfits({
    required String token,
  }) async {
    const url = 'https://api.getapextoken.com/api/users/claimDailyProfits';
    final uri = Uri.parse(url);

    try {
      _logDebug('CLAIM DAILY PROFITS URL: $url');

      final headers = await ApiClient.authHeaders(token: token);

      final response = await http
          .post(uri, headers: headers)
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw TimeoutException('Request timeout. Please try again.');
            },
          );

      _logDebug('CLAIM DAILY PROFITS STATUS: ${response.statusCode}');
      _logDebug('CLAIM DAILY PROFITS RAW: ${response.body}');

      final map = _safeJsonMap(response.body);
      final message = _extractMessage(
        map,
        'Failed to claim daily profits. Please try again.',
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return _buildResponse(
          success: true,
          statusCode: response.statusCode,
          message: message,
          data: map?['data'],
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

  static Future<Map<String, dynamic>> fetchReferralStats({
    required String token,
  }) async {
    const String baseUrl = 'https://api.getapextoken.com/api/users';
    final url = Uri.parse('$baseUrl/referralStats');

    try {
      _logDebug('FETCH REFERRAL STATS URL: $url');

      final headers = await ApiClient.authHeaders(token: token);

      final response = await http
          .get(url, headers: headers)
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw TimeoutException('Request timeout. Please try again.');
            },
          );

      _logDebug('FETCH REFERRAL STATS CODE: ${response.statusCode}');
      _logDebug('FETCH REFERRAL STATS RAW: ${response.body}');

      if (response.statusCode == 200) {
        final map = _safeJsonMap(response.body);
        if (map != null) {
          return _buildResponse(
            success: true,
            statusCode: 200,
            message: 'Referral stats fetched successfully',
            data: map['data'] ?? map,
          );
        }
      }

      if (response.statusCode == 401) {
        return _buildResponse(
          success: false,
          statusCode: 401,
          message: 'Unauthorized. Invalid or expired token.',
        );
      }

      if (response.statusCode == 500) {
        return _buildResponse(
          success: false,
          statusCode: 500,
          message: 'Server error, please try again later',
        );
      }

      final map = _safeJsonMap(response.body);
      final message = _extractMessage(map, 'Failed to fetch referral stats');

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

  static Future<Map<String, dynamic>> fetchBonusHistory({
    required String token,
  }) async {
    const String baseUrl = 'https://api.getapextoken.com/api/users';
    final url = Uri.parse('$baseUrl/bonusHistory');

    try {
      _logDebug('FETCH BONUS HISTORY URL: $url');

      final headers = await ApiClient.authHeaders(token: token);

      final response = await http
          .get(url, headers: headers)
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw TimeoutException('Request timeout. Please try again.');
            },
          );

      _logDebug('FETCH BONUS HISTORY CODE: ${response.statusCode}');
      _logDebug('FETCH BONUS HISTORY RAW: ${response.body}');

      if (response.statusCode == 200) {
        final map = _safeJsonMap(response.body);
        if (map != null) {
          return _buildResponse(
            success: true,
            statusCode: 200,
            message: 'Bonus history fetched successfully',
            data: map['data'] ?? map,
          );
        }
      }

      if (response.statusCode == 401) {
        return _buildResponse(
          success: false,
          statusCode: 401,
          message: 'Unauthorized. Invalid or expired token.',
        );
      }

      if (response.statusCode == 500) {
        return _buildResponse(
          success: false,
          statusCode: 500,
          message: 'Server error, please try again later',
        );
      }

      final map = _safeJsonMap(response.body);
      final message = _extractMessage(map, 'Failed to fetch bonus history');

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

  static Future<Map<String, dynamic>> fetchUnclaimedBonuses({
    required String token,
  }) async {
    const String baseUrl = 'https://api.getapextoken.com/api/users';
    final url = Uri.parse('$baseUrl/unclaimedBonuses');

    try {
      _logDebug('FETCH UNCLAIMED BONUSES URL: $url');

      final headers = await ApiClient.authHeaders(token: token);

      final response = await http
          .get(url, headers: headers)
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw TimeoutException('Request timeout. Please try again.');
            },
          );

      _logDebug('FETCH UNCLAIMED BONUSES CODE: ${response.statusCode}');
      _logDebug('FETCH UNCLAIMED BONUSES RAW: ${response.body}');

      if (response.statusCode == 200) {
        final map = _safeJsonMap(response.body);
        if (map != null) {
          return _buildResponse(
            success: true,
            statusCode: 200,
            message: 'Unclaimed bonuses fetched successfully',
            data: map['data'] ?? map,
          );
        }
      }

      if (response.statusCode == 401) {
        return _buildResponse(
          success: false,
          statusCode: 401,
          message: 'Unauthorized. Invalid or expired token.',
        );
      }

      if (response.statusCode == 500) {
        return _buildResponse(
          success: false,
          statusCode: 500,
          message: 'Server error, please try again later',
        );
      }

      final map = _safeJsonMap(response.body);
      final message = _extractMessage(map, 'Failed to fetch unclaimed bonuses');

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

  static Future<Map<String, dynamic>> claimBonuses({
    required String token,
  }) async {
    const url = 'https://api.getapextoken.com/api/users/claimBonuses';
    final uri = Uri.parse(url);

    try {
      _logDebug('CLAIM BONUSES URL: $url');

      final headers = await ApiClient.authHeaders(token: token);

      final response = await http
          .post(uri, headers: headers)
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw TimeoutException('Request timeout. Please try again.');
            },
          );

      _logDebug('CLAIM BONUSES STATUS: ${response.statusCode}');
      _logDebug('CLAIM BONUSES RAW: ${response.body}');

      final map = _safeJsonMap(response.body);
      final message = _extractMessage(
        map,
        'Failed to claim bonuses. Please try again.',
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return _buildResponse(
          success: true,
          statusCode: response.statusCode,
          message: message,
          data: map?['data'],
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

  static Future<Map<String, dynamic>> fetchAvailableDownchainProfitShares({
    required String token,
  }) async {
    const String baseUrl = 'https://api.getapextoken.com/api/users';
    final url = Uri.parse('$baseUrl/availableDownchainProfitShares');

    if (token.isEmpty) {
      return _buildResponse(
        success: false,
        statusCode: 401,
        message: 'Authentication required. Please login again.',
      );
    }

    try {
      _logDebug('FETCH AVAILABLE DOWNCHAIN PROFIT SHARES URL: $url');

      final headers = await ApiClient.authHeaders(token: token);

      http.Response? response;
      TimeoutException? lastTimeout;

      for (var attempt = 1; attempt <= 2; attempt++) {
        try {
          response = await http
              .get(url, headers: headers)
              .timeout(
                const Duration(seconds: 45),
                onTimeout: () {
                  throw TimeoutException(
                    'Request timeout on attempt $attempt. Please try again.',
                  );
                },
              );
          break;
        } on TimeoutException catch (e) {
          lastTimeout = e;
          _logDebug(
            'FETCH AVAILABLE DOWNCHAIN PROFIT SHARES TIMEOUT ATTEMPT $attempt: ${e.message}',
          );
          if (attempt == 2) rethrow;
        }
      }

      if (response == null) {
        throw lastTimeout ??
            TimeoutException('Request timeout. Please try again.');
      }

      _logDebug(
        'FETCH AVAILABLE DOWNCHAIN PROFIT SHARES CODE: ${response.statusCode}',
      );
      _logDebug(
        'FETCH AVAILABLE DOWNCHAIN PROFIT SHARES RAW: ${response.body}',
      );

      if (response.statusCode == 200) {
        final map = _safeJsonMap(response.body);
        if (map != null) {
          return _buildResponse(
            success: true,
            statusCode: 200,
            message: 'Available downchain profit shares fetched successfully',
            data: map['data'] ?? map,
          );
        }
      }

      if (response.statusCode == 401) {
        return _buildResponse(
          success: false,
          statusCode: 401,
          message: 'Unauthorized. Invalid or expired token.',
        );
      }

      if (response.statusCode == 500) {
        return _buildResponse(
          success: false,
          statusCode: 500,
          message: 'Server error, please try again later',
        );
      }

      final map = _safeJsonMap(response.body);
      final message = _extractMessage(
        map,
        'Failed to fetch available downchain profit shares',
      );

      return _buildResponse(
        success: false,
        statusCode: response.statusCode,
        message: message,
      );
    } on SocketException catch (e) {
      _logDebug('FETCH AVAILABLE DOWNCHAIN PROFIT SHARES SOCKET ERROR: $e');
      return _buildResponse(
        success: false,
        statusCode: 503,
        message: 'Network error. Please check your internet connection.',
      );
    } on TimeoutException catch (e) {
      _logDebug('FETCH AVAILABLE DOWNCHAIN PROFIT SHARES TIMEOUT FINAL: $e');
      return _buildResponse(
        success: false,
        statusCode: 408,
        message:
            'Request timed out while loading downchain profit shares. Please retry.',
      );
    } catch (e) {
      _logDebug('FETCH AVAILABLE DOWNCHAIN PROFIT SHARES ERROR: $e');
      return _buildResponse(
        success: false,
        statusCode: 500,
        message: 'Server error, please try again later',
      );
    }
  }

  // Deprecated: Use fetchAvailableDownchainProfitShares instead
  static Future<Map<String, dynamic>> fetchUnclaimedProfitShares({
    required String token,
  }) async {
    return fetchAvailableDownchainProfitShares(token: token);
  }

  static Future<Map<String, dynamic>> claimDownchainProfitShares({
    required String token,
  }) async {
    const url =
        'https://api.getapextoken.com/api/users/claimDownchainProfitShares';
    final uri = Uri.parse(url);

    try {
      _logDebug('CLAIM DOWNCHAIN PROFIT SHARES URL: $url');

      final headers = await ApiClient.authHeaders(token: token);

      final response = await http
          .post(uri, headers: headers)
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw TimeoutException('Request timeout. Please try again.');
            },
          );

      _logDebug('CLAIM DOWNCHAIN PROFIT SHARES STATUS: ${response.statusCode}');
      _logDebug('CLAIM DOWNCHAIN PROFIT SHARES RAW: ${response.body}');

      final map = _safeJsonMap(response.body);
      final message = _extractMessage(
        map,
        'Failed to claim downchain profit shares. Please try again.',
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return _buildResponse(
          success: true,
          statusCode: response.statusCode,
          message: message,
          data: map?['data'],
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

  // Deprecated: Use claimDownchainProfitShares instead
  static Future<Map<String, dynamic>> claimProfitShares({
    required String token,
  }) async {
    return claimDownchainProfitShares(token: token);
  }

  static Future<Map<String, dynamic>> fetchProfitShareHistory({
    required String token,
    int page = 1,
    int limit = 20,
  }) async {
    const String baseUrl = 'https://api.getapextoken.com/api/users';
    final url = Uri.parse(
      '$baseUrl/profitShareHistory?page=$page&limit=$limit',
    );

    try {
      _logDebug(
        'FETCH PROFIT SHARE HISTORY URL: $url (page=$page, limit=$limit)',
      );

      final headers = await ApiClient.authHeaders(token: token);

      final response = await http
          .get(url, headers: headers)
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw TimeoutException('Request timeout. Please try again.');
            },
          );

      _logDebug('FETCH PROFIT SHARE HISTORY CODE: ${response.statusCode}');
      _logDebug('FETCH PROFIT SHARE HISTORY RAW: ${response.body}');

      if (response.statusCode == 200) {
        final map = _safeJsonMap(response.body);
        if (map != null) {
          return _buildResponse(
            success: true,
            statusCode: 200,
            message: 'Profit share history fetched successfully',
            data: map['data'] ?? map,
          );
        }
      }

      if (response.statusCode == 401) {
        return _buildResponse(
          success: false,
          statusCode: 401,
          message: 'Unauthorized. Invalid or expired token.',
        );
      }

      if (response.statusCode == 500) {
        return _buildResponse(
          success: false,
          statusCode: 500,
          message: 'Server error, please try again later',
        );
      }

      final map = _safeJsonMap(response.body);
      final message = _extractMessage(
        map,
        'Failed to fetch profit share history',
      );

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

  static Future<Map<String, dynamic>> fetchReferralLevels({
    required String token,
  }) async {
    const String baseUrl = 'https://api.getapextoken.com/api/users';
    final url = Uri.parse('$baseUrl/referralLevels');

    try {
      _logDebug('FETCH REFERRAL LEVELS URL: $url');

      final headers = await ApiClient.authHeaders(token: token);

      final response = await http
          .get(url, headers: headers)
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw TimeoutException('Request timeout. Please try again.');
            },
          );

      _logDebug('FETCH REFERRAL LEVELS CODE: ${response.statusCode}');
      _logDebug('FETCH REFERRAL LEVELS RAW: ${response.body}');

      if (response.statusCode == 200) {
        final map = _safeJsonMap(response.body);
        if (map != null) {
          return _buildResponse(
            success: true,
            statusCode: 200,
            message: 'Referral levels fetched successfully',
            data: map['data'] ?? map,
          );
        }
      }

      if (response.statusCode == 401) {
        return _buildResponse(
          success: false,
          statusCode: 401,
          message: 'Unauthorized. Invalid or expired token.',
        );
      }

      if (response.statusCode == 500) {
        return _buildResponse(
          success: false,
          statusCode: 500,
          message: 'Server error, please try again later',
        );
      }

      final map = _safeJsonMap(response.body);
      final message = _extractMessage(map, 'Failed to fetch referral levels');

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

class TimeoutException implements Exception {
  final String message;
  TimeoutException(this.message);
}
