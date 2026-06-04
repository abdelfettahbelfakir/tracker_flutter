import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.mock-tracker.com', // Placeholder URL
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 3),
    ),
  );

  // Add interceptors if needed (logging, auth, etc.)
  dio.interceptors.add(LogInterceptor(responseBody: true, requestBody: true));

  return dio;
});
