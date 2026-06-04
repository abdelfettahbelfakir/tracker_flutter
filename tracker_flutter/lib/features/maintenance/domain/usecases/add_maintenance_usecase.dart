import '../entities/maintenance.dart';
import '../repositories/maintenance_repository.dart';

class AddMaintenanceUseCase {
  final MaintenanceRepository _repository;

  AddMaintenanceUseCase(this._repository);

  Future<String> execute(Maintenance maintenance) {
    return _repository.addMaintenance(maintenance);
  }
}
