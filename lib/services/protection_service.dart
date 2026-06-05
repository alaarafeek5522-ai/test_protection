import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import '../utils/constants.dart';

enum VerificationResult { verified, tampered, networkError }

class ProtectionService {
  static const _channel = MethodChannel(AppConstants.channelName);

  /// يجيب SHA-256 للتوقيع من الـ native Kotlin
  static Future<String?> getLocalSignature() async {
    try {
      final String hash = await _channel.invokeMethod('getSignatureHash');
      return hash;
    } catch (e) {
      return null;
    }
  }

  /// يجيب الـ hash المسموح بيه من الـ Gist
  static Future<String?> getRemoteHash() async {
    try {
      final response = await http
          .get(
            Uri.parse(AppConstants.gistUrl),
            headers: {'Accept': 'application/vnd.github.v3+json'},
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final gistData = jsonDecode(response.body);
        final fileContent =
            gistData['files'][AppConstants.gistFileName]['content'];
        final jsonData = jsonDecode(fileContent);
        return jsonData['allowed_hash'] as String?;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// التحقق الكامل
  static Future<VerificationResult> verify() async {
    final localHash = await getLocalSignature();
    if (localHash == null) return VerificationResult.tampered;

    final remoteHash = await getRemoteHash();
    if (remoteHash == null) return VerificationResult.networkError;

    if (localHash.toLowerCase() == remoteHash.toLowerCase()) {
      return VerificationResult.verified;
    }
    return VerificationResult.tampered;
  }
}
