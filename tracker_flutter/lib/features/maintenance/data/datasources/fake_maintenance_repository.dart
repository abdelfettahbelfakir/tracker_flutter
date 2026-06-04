import 'dart:async';
import '../../domain/entities/maintenance.dart';
import '../../domain/repositories/maintenance_repository.dart';

class FakeMaintenanceRepository implements MaintenanceRepository {
  final List<Maintenance> _maintenances = [];
  final List<MaintenanceCategory> _categories = [];
  final StreamController<List<Maintenance>> _maintenancesController = StreamController<List<Maintenance>>.broadcast();

  FakeMaintenanceRepository() {
    _maintenancesController.add(_maintenances);
  }

  @override
  Future<List<Maintenance>> getMaintenances(String vehicleId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _maintenances.where((m) => m.vehicleId == vehicleId).toList();
  }

  @override
  Future<List<Maintenance>> getMaintenancesByMonth(String vehicleId, DateTime month) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _maintenances.where((m) => 
      m.vehicleId == vehicleId && 
      m.date.year == month.year && 
      m.date.month == month.month
    ).toList();
  }

  @override
  Future<List<Maintenance>> getMaintenancesByCategory(String vehicleId, String categoryId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _maintenances.where((m) => m.vehicleId == vehicleId && m.categoryId == categoryId).toList();
  }

  @override
  Future<Maintenance> getMaintenance(String maintenanceId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _maintenances.firstWhere((m) => m.id == maintenanceId);
  }

  @override
  Future<String> addMaintenance(Maintenance maintenance) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _maintenances.add(maintenance);
    _maintenancesController.add(List.unmodifiable(_maintenances));
    return maintenance.id;
  }

  @override
  Future<void> updateMaintenance(Maintenance maintenance) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final index = _maintenances.indexWhere((m) => m.id == maintenance.id);
    if (index != -1) {
      _maintenances[index] = maintenance;
      _maintenancesController.add(List.unmodifiable(_maintenances));
    }
  }

  @override
  Future<void> deleteMaintenance(String maintenanceId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _maintenances.removeWhere((m) => m.id == maintenanceId);
    _maintenancesController.add(List.unmodifiable(_maintenances));
  }

  @override
  Future<List<MaintenanceCategory>> getCategories(String userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _categories.where((c) => c.userId == userId).toList();
  }

  @override
  Future<List<MaintenanceCategory>> getStandardCategories() async {
    await Future.delayed(const Duration(milliseconds: 200));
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
    ];
  }

  @override
  Future<String> addCategory(MaintenanceCategory category) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _categories.add(category);
    return category.id;
  }

  @override
  Future<double> getTotalMaintenanceCost(String vehicleId, DateTime startDate, DateTime endDate) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _maintenances
        .where((m) => m.vehicleId == vehicleId && m.date.isAfter(startDate) && m.date.isBefore(endDate))
        .fold<double>(0.0, (sum, m) => sum + m.cost);
  }

  @override
  Stream<List<Maintenance>> watchMaintenances(String vehicleId) {
    return _maintenancesController.stream.map((list) => list.where((m) => m.vehicleId == vehicleId).toList());
  }
}
