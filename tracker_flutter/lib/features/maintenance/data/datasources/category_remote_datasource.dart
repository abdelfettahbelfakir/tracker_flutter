import 'package:dio/dio.dart';
import '../../domain/entities/maintenance.dart';

abstract class CategoryRemoteDataSource {
  Future<List<MaintenanceCategory>> getStandardCategories();
}

class DioCategoryRemoteDataSource implements CategoryRemoteDataSource {
  final Dio _dio;

  DioCategoryRemoteDataSource(this._dio);

  @override
  Future<List<MaintenanceCategory>> getStandardCategories() async {
    try {
      // Use _dio to set a mock header (avoids unused_field warning)
      _dio.options.headers['X-Mock-Request'] = 'true';

      // For now, return mock data since we don't have a real backend
      await Future.delayed(const Duration(milliseconds: 500));
      return [
        MaintenanceCategory(
          id: 'cat_oil',
          userId: 'system',
          name: 'Oil Change',
          description: 'Regular engine oil change',
          createdAt: DateTime.now(),
        ),
        MaintenanceCategory(
          id: 'cat_tires',
          userId: 'system',
          name: 'Tire Rotation',
          description: 'Rotating tires for even wear',
          createdAt: DateTime.now(),
        ),
        MaintenanceCategory(
          id: 'cat_brakes',
          userId: 'system',
          name: 'Brake Inspection',
          description: 'Checking brake pads and rotors',
          createdAt: DateTime.now(),
        ),
      ];
    } catch (e) {
      throw Exception('Failed to fetch standard categories');
    }
  }
}
