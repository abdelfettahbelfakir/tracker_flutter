import 'package:flutter/foundation.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

class FirebaseConfig {
  static bool _isConfigured = false;

  static bool get isConfigured => _isConfigured;

  static Future<void> initialize() async {
    final options = DefaultFirebaseOptions.currentPlatform;
    final invalidFields = _findInvalidFields(options);

    if (invalidFields.isNotEmpty) {
      _isConfigured = false;
      if (kDebugMode) {
        print(
          '⚠️ Firebase configuration is not complete. Invalid option(s): ${invalidFields.join(', ')}. '
          'App will run in demo auth mode.',
        );
      }
      return;
    }

    await Firebase.initializeApp(
      options: options,
    );
    _isConfigured = true;
  }

  static List<String> _findInvalidFields(FirebaseOptions options) {
    final invalidFields = <String>[];

    if (options.apiKey.startsWith('YOUR_')) {
      invalidFields.add('apiKey');
    }
    if (options.appId.startsWith('YOUR_')) {
      invalidFields.add('appId');
    }
    if (options.projectId.startsWith('YOUR_')) {
      invalidFields.add('projectId');
    }

    return invalidFields;
  }
}
