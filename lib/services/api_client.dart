import 'package:shared_preferences/shared_preferences.dart';

class ApiClient {
  static const String _tokenKey = 'auth_token';
  static const String _userIdKey = 'user_id';
  static const String _emailKey = 'user_email';
  static const String _otpKey = 'user_otp';

  static SharedPreferences? _prefs;
  static Future<SharedPreferences>? _prefsFuture;

  static String? _cachedToken;
  static String? _cachedUserId;
  static String? _cachedEmail;
  static String? _cachedOtp;

  static bool _tokenLoaded = false;
  static bool _userIdLoaded = false;
  static bool _emailLoaded = false;
  static bool _otpLoaded = false;

  static Future<SharedPreferences> _getPrefs() async {
    if (_prefs != null) return _prefs!;
    _prefsFuture ??= SharedPreferences.getInstance();
    _prefs = await _prefsFuture!;
    return _prefs!;
  }

  static Future<void> saveToken(String? token) async {
    if (token == null || token.isEmpty) return;
    final prefs = await _getPrefs();
    await prefs.setString(_tokenKey, token);
    _cachedToken = token;
    _tokenLoaded = true;
  }

  static Future<void> saveUserId(String? userId) async {
    if (userId == null || userId.isEmpty) return;
    final prefs = await _getPrefs();
    await prefs.setString(_userIdKey, userId);
    _cachedUserId = userId;
    _userIdLoaded = true;
  }

  static Future<void> saveUserEmail(String? email) async {
    if (email == null || email.isEmpty) return;
    final prefs = await _getPrefs();
    await prefs.setString(_emailKey, email);
    _cachedEmail = email;
    _emailLoaded = true;
  }

  static Future<void> saveUserOtp(String? otp) async {
    if (otp == null || otp.isEmpty) return;
    final prefs = await _getPrefs();
    await prefs.setString(_otpKey, otp);
    _cachedOtp = otp;
    _otpLoaded = true;
  }

  static Future<String?> getToken() async {
    if (_tokenLoaded) return _cachedToken;
    final prefs = await _getPrefs();
    _cachedToken = prefs.getString(_tokenKey);
    _tokenLoaded = true;
    return _cachedToken;
  }

  static Future<String?> getUserId() async {
    if (_userIdLoaded) return _cachedUserId;
    final prefs = await _getPrefs();
    _cachedUserId = prefs.getString(_userIdKey);
    _userIdLoaded = true;
    return _cachedUserId;
  }

  static Future<String?> getUserEmail() async {
    if (_emailLoaded) return _cachedEmail;
    final prefs = await _getPrefs();
    _cachedEmail = prefs.getString(_emailKey);
    _emailLoaded = true;
    return _cachedEmail;
  }

  static Future<String?> getUserOtp() async {
    if (_otpLoaded) return _cachedOtp;
    final prefs = await _getPrefs();
    _cachedOtp = prefs.getString(_otpKey);
    _otpLoaded = true;
    return _cachedOtp;
  }

  static Future<void> clearToken() async {
    final prefs = await _getPrefs();
    await prefs.remove(_tokenKey);
    await prefs.remove(_userIdKey);
    await prefs.remove(_emailKey);
    await prefs.remove(_otpKey);

    _cachedToken = null;
    _cachedUserId = null;
    _cachedEmail = null;
    _cachedOtp = null;

    _tokenLoaded = true;
    _userIdLoaded = true;
    _emailLoaded = true;
    _otpLoaded = true;
  }

  static Future<Map<String, String>> authHeaders({String? token}) async {
    final resolvedToken = token ?? await getToken();
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if (resolvedToken != null && resolvedToken.isNotEmpty) {
      headers['Authorization'] = 'Bearer $resolvedToken';
    }

    return headers;
  }
}
