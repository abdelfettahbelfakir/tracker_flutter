import '../entities/maintenance.dart';

abstract class MaintenanceRepository {
  Future<List<Maintenance>> getMaintenances(String vehicleId);
  Future<List<Maintenance>> getMaintenancesByMonth(String vehicleId, DateTime month);
  Future<List<Maintenance>> getMaintenancesByCategory(String vehicleId, String categoryId);
  Future<Maintenance> getMaintenance(String maintenanceId);
  Future<String> addMaintenance(Maintenance maintenance);
  Future<void> updateMaintenance(Maintenance maintenance);
  Future<void> deleteMaintenance(String maintenanceId);
  Future<List<MaintenanceCategory>> getCategories(String userId);
  Future<List<MaintenanceCategory>> getStandardCategories();
  Future<String> addCategory(MaintenanceCategory category);
  Future<double> getTotalMaintenanceCost(String vehicleId, DateTime startDate, DateTime endDate);
  Stream<List<Maintenance>> watchMaintenances(String vehicleId);
}
