import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';

class KycService {
  static const String _baseUrl = 'https://api.getapextoken.com/api/kyc';
  static const List<String> _allowedImageFormats = [
    'jpg',
    'jpeg',
    'png',
    'webp',
    'gif',
  ];

  /// Validate image file format
  static Map<String, dynamic> _validateImage(File imageFile, String fieldName) {
    if (!imageFile.existsSync()) {
      return {'valid': false, 'message': '$fieldName file does not exist'};
    }

    final extension = imageFile.path.split('.').last.toLowerCase();
    if (!_allowedImageFormats.contains(extension)) {
      return {
        'valid': false,
        'message': 'Only image files are allowed (jpg, jpeg, png, webp, gif)',
      };
    }

    return {'valid': true, 'extension': extension};
  }

  /// Map file extension to MIME type
  static String _getMimeType(String extension) {
    switch (extension.toLowerCase()) {
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      case 'png':
        return 'image/png';
      case 'gif':
        return 'image/gif';
      case 'webp':
        return 'image/webp';
      default:
        return 'image/jpeg';
    }
  }

  /// Submit KYC documents
  static Future<Map<String, dynamic>> submitKyc({
    required String fullName,
    required String idPassportNumber,
    required File frontImage,
    required File backImage,
    required String token,
  }) async {
    try {
      // Validate front image
      final frontValidation = _validateImage(frontImage, 'Front image');
      if (!frontValidation['valid']) {
        return {
          'success': false,
          'statusCode': 400,
          'message': frontValidation['message'],
          'data': null,
        };
      }

      // Validate back image
      final backValidation = _validateImage(backImage, 'Back image');
      if (!backValidation['valid']) {
        return {
          'success': false,
          'statusCode': 400,
          'message': backValidation['message'],
          'data': null,
        };
      }

      final frontMimeType = _getMimeType(frontValidation['extension']);
      final backMimeType = _getMimeType(backValidation['extension']);

      final request =
          http.MultipartRequest('POST', Uri.parse('$_baseUrl/submit'))
            ..headers['Authorization'] = 'Bearer $token'
            ..fields['fullName'] = fullName
            ..fields['idPassportNumber'] = idPassportNumber
            ..files.add(
              await http.MultipartFile.fromPath(
                'frontImage',
                frontImage.path,
                contentType: http.MediaType.parse(frontMimeType),
              ),
            )
            ..files.add(
              await http.MultipartFile.fromPath(
                'backImage',
                backImage.path,
                contentType: http.MediaType.parse(backMimeType),
              ),
            );

      final response = await request.send();
      final responseBody = await response.stream.bytesToString();
      final jsonResponse = json.decode(responseBody);

      return {
        'success': response.statusCode == 200 || response.statusCode == 201,
        'statusCode': response.statusCode,
        'message': jsonResponse['message'] ?? 'Unexpected error',
        'data': jsonResponse['data'],
      };
    } catch (e) {
      return {
        'success': false,
        'statusCode': 0,
        'message': 'Network error: $e',
        'data': null,
      };
    }
  }

  /// Fetch KYC status
  static Future<Map<String, dynamic>> getKycStatus({
    required String token,
  }) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/myStatus'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      final jsonResponse = json.decode(response.body);

      return {
        'success': response.statusCode == 200,
        'statusCode': response.statusCode,
        'message': jsonResponse['message'] ?? 'Unexpected error',
        'data': jsonResponse['data'],
      };
    } catch (e) {
      return {
        'success': false,
        'statusCode': 0,
        'message': 'Network error: $e',
        'data': null,
      };
    }
  }
}
