import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';

class AuthService {
  static const String baseUrl = 'https://api.getapextoken.com/api/users';

  // Helpers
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

  static bool _isValidEmail(String email) {
    final emailRegex = RegExp(
      r"^[a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
    );
    return emailRegex.hasMatch(email);
  }

  static bool _isValidPhone(String phone) {
    final phoneRegex = RegExp(r'^\+\d{8,15}$');
    return phoneRegex.hasMatch(phone);
  }

  static Future<Map<String, dynamic>> signup({
    required String fullName,
    required String email,
    required String phoneNumber,
    required String password,
    required String confirmPassword,
    required String role,
    required bool isVerified,
    String? referralCode,
    required File profilePicture,
  }) async {
    final name = fullName.trim();
    final phone = phoneNumber.trim();

    if (name.isEmpty) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Full name is required',
      );
    }
    if (!_isValidEmail(email)) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Please enter a valid email address',
      );
    }
    if (!_isValidPhone(phone)) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Please enter a valid international phone number',
      );
    }
    if (password.length < 8) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Password must be at least 8 characters',
      );
    }
    if (password != confirmPassword) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Passwords do not match',
      );
    }

    final url = Uri.parse('$baseUrl/register');

    try {
      _logDebug('SIGNUP URL: $url');
      _logDebug('SIGNUP FILE: ${profilePicture.path}');

      final request = http.MultipartRequest('POST', url);

      request.fields['fullName'] = name;
      request.fields['email'] = email;
      request.fields['phoneNumber'] = phone;
      request.fields['password'] = password;
      request.fields['confirmPassword'] = confirmPassword;

      if (referralCode != null && referralCode.isNotEmpty) {
        request.fields['referralCode'] = referralCode;
      }

      final fileExtension = profilePicture.path.split('.').last.toLowerCase();
      String contentType;

      switch (fileExtension) {
        case 'jpg':
        case 'jpeg':
          contentType = 'image/jpeg';
          break;
        case 'png':
          contentType = 'image/png';
          break;
        case 'gif':
          contentType = 'image/gif';
          break;
        case 'webp':
          contentType = 'image/webp';
          break;
        default:
          contentType = 'image/jpeg';
      }

      request.files.add(
        await http.MultipartFile.fromPath(
          'profilePicture',
          profilePicture.path,
          contentType: http.MediaType.parse(contentType),
        ),
      );

      _logDebug('SIGNUP FIELDS: ${request.fields}');
      _logDebug('SIGNUP FILE TYPE: $contentType');

      final streamedResponse = await request.send().timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          throw TimeoutException('Request timeout. Please try again.');
        },
      );

      final responseBody = await streamedResponse.stream.bytesToString();

      _logDebug('SIGNUP STATUS: ${streamedResponse.statusCode}');
      _logDebug('SIGNUP RAW: $responseBody');

      final map = _safeJsonMap(responseBody);
      final message = _extractMessage(map, 'Signup failed. Please try again.');

      if (streamedResponse.statusCode == 200 ||
          streamedResponse.statusCode == 201) {
        return _buildResponse(
          success: true,
          statusCode: streamedResponse.statusCode,
          message: message,
          data: map?['data'] ?? map,
        );
      }

      if (streamedResponse.statusCode == 400) {
        return _buildResponse(
          success: false,
          statusCode: 400,
          message: message,
        );
      }

      if (streamedResponse.statusCode == 409) {
        return _buildResponse(
          success: false,
          statusCode: 409,
          message: 'Email already registered',
        );
      }

      if (streamedResponse.statusCode == 500) {
        return _buildResponse(
          success: false,
          statusCode: 500,
          message: 'Server error, please try again later',
        );
      }

      return _buildResponse(
        success: false,
        statusCode: streamedResponse.statusCode,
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
    } catch (e) {
      return _buildResponse(
        success: false,
        statusCode: 500,
        message: 'Server error, please try again later',
      );
    }
  }

  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    if (!_isValidEmail(email)) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Please enter a valid email address',
      );
    }
    if (password.isEmpty) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Email and password are required',
      );
    }

    final url = Uri.parse('$baseUrl/auth');
    final requestBody = {'email': email, 'password': password};

    try {
      _logDebug('LOGIN URL: $url');
      _logDebug('LOGIN BODY: ${jsonEncode(requestBody)}');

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

      _logDebug('LOGIN STATUS: ${response.statusCode}');
      _logDebug('LOGIN RAW: ${response.body}');

      final map = _safeJsonMap(response.body);
      final message = _extractMessage(map, 'Login failed. Please try again.');

      if (response.statusCode == 200) {
        return _buildResponse(
          success: true,
          statusCode: 200,
          message: message,
          data: map?['data'] ?? map,
        );
      }

      if (response.statusCode == 401) {
        return _buildResponse(
          success: false,
          statusCode: 401,
          message: 'Invalid email or password',
        );
      }

      if (response.statusCode == 403) {
        final reason = map?['reason'] ?? '';
        String errorMsg = 'Your account is under review';
        if (reason.contains('suspended')) {
          errorMsg = 'Your account is suspended';
        }
        return _buildResponse(
          success: false,
          statusCode: 403,
          message: errorMsg,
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

  static Future<Map<String, dynamic>> updateProfile({
    required String userId,
    required String token,
    required String fullName,
    required String phoneNumber,
    File? profilePicture,
  }) async {
    final name = fullName.trim();
    final phone = phoneNumber.trim();

    if (name.isEmpty) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Full name is required',
      );
    }
    if (!_isValidPhone(phone)) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Please enter a valid international phone number',
      );
    }

    final url = Uri.parse('$baseUrl/$userId');

    try {
      _logDebug('UPDATE PROFILE URL: $url');
      _logDebug('UPDATE PROFILE TOKEN: $token');

      final request = http.MultipartRequest('PUT', url);

      // Add authorization header
      request.headers['Authorization'] = 'Bearer $token';

      // Add form fields
      request.fields['fullName'] = name;
      request.fields['phoneNumber'] = phone;

      // Add profile picture if provided
      if (profilePicture != null) {
        final fileExtension = profilePicture.path.split('.').last.toLowerCase();
        String contentType;

        switch (fileExtension) {
          case 'jpg':
          case 'jpeg':
            contentType = 'image/jpeg';
            break;
          case 'png':
            contentType = 'image/png';
            break;
          case 'gif':
            contentType = 'image/gif';
            break;
          case 'webp':
            contentType = 'image/webp';
            break;
          default:
            contentType = 'image/jpeg';
        }

        request.files.add(
          await http.MultipartFile.fromPath(
            'profilePicture',
            profilePicture.path,
            contentType: http.MediaType.parse(contentType),
          ),
        );

        _logDebug('UPDATE PROFILE FILE TYPE: $contentType');
      }

      _logDebug('UPDATE PROFILE FIELDS: ${request.fields}');

      final streamedResponse = await request.send().timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          throw TimeoutException('Request timeout. Please try again.');
        },
      );

      final responseBody = await streamedResponse.stream.bytesToString();

      _logDebug('UPDATE PROFILE STATUS: ${streamedResponse.statusCode}');
      _logDebug('UPDATE PROFILE RAW: $responseBody');

      final map = _safeJsonMap(responseBody);
      final message = _extractMessage(
        map,
        'Profile update failed. Please try again.',
      );

      if (streamedResponse.statusCode == 200 ||
          streamedResponse.statusCode == 201) {
        return _buildResponse(
          success: true,
          statusCode: streamedResponse.statusCode,
          message: message,
          data: map?['user'] ?? map?['data'] ?? map,
        );
      }

      if (streamedResponse.statusCode == 400) {
        return _buildResponse(
          success: false,
          statusCode: 400,
          message: message,
        );
      }

      if (streamedResponse.statusCode == 401) {
        return _buildResponse(
          success: false,
          statusCode: 401,
          message: 'Unauthorized. Please login again.',
        );
      }

      if (streamedResponse.statusCode == 404) {
        return _buildResponse(
          success: false,
          statusCode: 404,
          message: 'User not found',
        );
      }

      if (streamedResponse.statusCode == 500) {
        return _buildResponse(
          success: false,
          statusCode: 500,
          message: 'Server error, please try again later',
        );
      }

      return _buildResponse(
        success: false,
        statusCode: streamedResponse.statusCode,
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
    } catch (e) {
      return _buildResponse(
        success: false,
        statusCode: 500,
        message: 'Server error, please try again later',
      );
    }
  }

  static Future<Map<String, dynamic>> sendPasswordResetLink({
    required String email,
  }) async {
    final trimmedEmail = email.trim();

    if (trimmedEmail.isEmpty) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Email address is required',
      );
    }

    if (!_isValidEmail(trimmedEmail)) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Please enter a valid email address',
      );
    }

    final url = Uri.parse('$baseUrl/forgot-password');

    try {
      _logDebug('[FORGOT_PASSWORD] Sending reset link to: $trimmedEmail');
      _logDebug('[FORGOT_PASSWORD] URL: $url');

      final headers = {'Content-Type': 'application/json'};
      final body = jsonEncode({'email': trimmedEmail});

      _logDebug('[FORGOT_PASSWORD] Body: $body');

      final response = await http
          .post(url, headers: headers, body: body)
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw TimeoutException('Request timeout. Please try again.');
            },
          );

      _logDebug('[FORGOT_PASSWORD] Status Code: ${response.statusCode}');
      _logDebug('[FORGOT_PASSWORD] Response: ${response.body}');

      final map = _safeJsonMap(response.body);
      final message = _extractMessage(
        map,
        'Failed to send password reset link. Please try again.',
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

      if (response.statusCode == 404) {
        return _buildResponse(
          success: false,
          statusCode: 404,
          message: 'Email address not found in our system',
        );
      }

      if (response.statusCode == 429) {
        return _buildResponse(
          success: false,
          statusCode: 429,
          message: 'Too many reset attempts. Please try again later.',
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
    } catch (e) {
      _logDebug('[FORGOT_PASSWORD] Exception: $e');
      return _buildResponse(
        success: false,
        statusCode: 500,
        message: 'Server error, please try again later',
      );
    }
  }

  static Future<Map<String, dynamic>> verifyForgotPasswordOtp({
    required String email,
    required String otp,
  }) async {
    final trimmedEmail = email.trim();
    final trimmedOtp = otp.trim();

    if (trimmedEmail.isEmpty || trimmedOtp.isEmpty) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Email and OTP are required',
      );
    }

    if (!_isValidEmail(trimmedEmail)) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Please enter a valid email address',
      );
    }

    if (trimmedOtp.length != 6 || !RegExp(r'^\d+$').hasMatch(trimmedOtp)) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'OTP must be 6 digits',
      );
    }

    final url = Uri.parse('$baseUrl/verify-forgot-password-otp');

    try {
      _logDebug('[VERIFY_FORGOT_OTP] Verifying OTP for: $trimmedEmail');
      _logDebug('[VERIFY_FORGOT_OTP] URL: $url');

      final headers = {'Content-Type': 'application/json'};
      final body = jsonEncode({'email': trimmedEmail, 'otp': trimmedOtp});

      _logDebug('[VERIFY_FORGOT_OTP] Body: $body');

      final response = await http
          .post(url, headers: headers, body: body)
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw TimeoutException('Request timeout. Please try again.');
            },
          );

      _logDebug('[VERIFY_FORGOT_OTP] Status Code: ${response.statusCode}');
      _logDebug('[VERIFY_FORGOT_OTP] Response: ${response.body}');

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

      if (response.statusCode == 401) {
        return _buildResponse(
          success: false,
          statusCode: 401,
          message: 'Invalid or expired OTP',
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
    } catch (e) {
      _logDebug('[VERIFY_FORGOT_OTP] Exception: $e');
      return _buildResponse(
        success: false,
        statusCode: 500,
        message: 'Server error, please try again later',
      );
    }
  }

  static Future<Map<String, dynamic>> resetPassword({
    required String email,
    required String resetSessionToken,
    required String newPassword,
    required String confirmPassword,
  }) async {
    final trimmedEmail = email.trim();
    final trimmedToken = resetSessionToken.trim();
    final trimmedPassword = newPassword.trim();
    final trimmedConfirmPassword = confirmPassword.trim();

    if (trimmedEmail.isEmpty || trimmedToken.isEmpty) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Invalid reset session',
      );
    }

    if (!_isValidEmail(trimmedEmail)) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Please enter a valid email address',
      );
    }

    if (trimmedPassword.isEmpty) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Password is required',
      );
    }

    if (trimmedPassword.length < 8) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Password must be at least 8 characters',
      );
    }

    if (trimmedPassword != trimmedConfirmPassword) {
      return _buildResponse(
        success: false,
        statusCode: 400,
        message: 'Passwords do not match',
      );
    }

    final url = Uri.parse('$baseUrl/reset-password');

    try {
      _logDebug('[RESET_PASSWORD] Resetting password for: $trimmedEmail');
      _logDebug('[RESET_PASSWORD] URL: $url');

      final headers = {'Content-Type': 'application/json'};
      final body = jsonEncode({
        'email': trimmedEmail,
        'resetSessionToken': trimmedToken,
        'newPassword': trimmedPassword,
        'confirmPassword': trimmedConfirmPassword,
      });

      _logDebug(
        '[RESET_PASSWORD] Body: (password fields omitted for security)',
      );

      final response = await http
          .post(url, headers: headers, body: body)
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw TimeoutException('Request timeout. Please try again.');
            },
          );

      _logDebug('[RESET_PASSWORD] Status Code: ${response.statusCode}');
      _logDebug('[RESET_PASSWORD] Response: ${response.body}');

      final map = _safeJsonMap(response.body);
      final message = _extractMessage(
        map,
        'Failed to reset password. Please try again.',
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

      if (response.statusCode == 401) {
        return _buildResponse(
          success: false,
          statusCode: 401,
          message: 'Reset session expired. Please try again.',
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
    } catch (e) {
      _logDebug('[RESET_PASSWORD] Exception: $e');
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
