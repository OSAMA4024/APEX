import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:apex_investment_project/models/banner_model.dart';
import 'package:apex_investment_project/services/auth_service.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class BannerApiService {
  BannerApiService._();

  static const String _seenBannerIdsKey = 'seen_promo_banner_ids';

  static void _logDebug(String message) {
    if (kDebugMode) {
      debugPrint('[BannerApi] $message');
    }
  }

  static String get _baseUrl {
    final authUri = Uri.parse(AuthService.baseUrl);
    final port = authUri.hasPort ? ':${authUri.port}' : '';
    return '${authUri.scheme}://${authUri.host}$port';
  }

  static Future<List<BannerModel>> fetchActiveBanners({
    required String token,
    required String userId,
  }) async {
    if (token.isEmpty || userId.isEmpty) {
      throw const BannerApiException('Missing token or user id');
    }

    final uri = Uri.parse(
      '$_baseUrl/api/banners/active',
    ).replace(queryParameters: {'userId': userId});

    try {
      _logDebug('GET $uri');
      final response = await http
          .get(
            uri,
            headers: {
              'Authorization': 'Bearer $token',
              'Accept': 'application/json',
            },
          )
          .timeout(const Duration(seconds: 12));

      _logDebug('Status: ${response.statusCode}');

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw BannerApiException(
          'Banner API failed with status ${response.statusCode}',
        );
      }

      final decoded = jsonDecode(response.body);
      if (decoded is! Map<String, dynamic>) {
        throw const BannerApiException('Invalid banner API response format');
      }

      final success = decoded['success'] == true;
      if (!success) {
        return const <BannerModel>[];
      }

      final data = decoded['data'];
      if (data is! List) {
        _logDebug('No list in data field');
        return const <BannerModel>[];
      }

      final banners = data
          .whereType<Map<String, dynamic>>()
          .map(BannerModel.fromJson)
          .where((item) => item.id.isNotEmpty && item.hasValidImage)
          .toList(growable: false);

      _logDebug('Parsed banners: ${banners.length}');
      return banners;
    } on TimeoutException {
      throw const BannerApiException('Banner request timeout');
    } on SocketException {
      throw const BannerApiException('No internet connection');
    } on FormatException {
      throw const BannerApiException('Malformed banner response');
    }
  }

  static Future<BannerModel?> getFirstUnseenBanner({
    required String token,
    required String userId,
  }) async {
    final banners = await fetchActiveBanners(token: token, userId: userId);
    if (banners.isEmpty) return null;

    final seenIds = await _getSeenBannerIds();
    for (final banner in banners) {
      if (!seenIds.contains(banner.id)) {
        return banner;
      }
    }

    return banners.first;
  }

  static Future<void> markBannerAsSeen(String bannerId) async {
    if (bannerId.isEmpty) return;

    final prefs = await SharedPreferences.getInstance();
    final seenIds = prefs.getStringList(_seenBannerIdsKey) ?? <String>[];
    if (!seenIds.contains(bannerId)) {
      seenIds.add(bannerId);
      await prefs.setStringList(_seenBannerIdsKey, seenIds);
    }
  }

  static Future<Set<String>> _getSeenBannerIds() async {
    final prefs = await SharedPreferences.getInstance();
    final seen = prefs.getStringList(_seenBannerIdsKey) ?? const <String>[];
    return seen.toSet();
  }
}

class BannerApiException implements Exception {
  final String message;
  const BannerApiException(this.message);

  @override
  String toString() => message;
}
