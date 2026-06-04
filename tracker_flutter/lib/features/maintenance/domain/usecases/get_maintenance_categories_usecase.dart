import '../entities/maintenance.dart';
import '../repositories/maintenance_repository.dart';

class GetMaintenanceCategoriesUseCase {
  final MaintenanceRepository _repository;

  GetMaintenanceCategoriesUseCase(this._repository);

  Future<List<MaintenanceCategory>> execute(String userId) async {
    final userCategories = await _repository.getCategories(userId);
    final standardCategories = await _repository.getStandardCategories();
    
    // Combine both, avoiding duplicates by ID or name if necessary
    return [...standardCategories, ...userCategories];
  }
}
