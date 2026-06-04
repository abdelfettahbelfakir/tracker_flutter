import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/vehicles/domain/entities/vehicle.dart';
import '../../features/fuel_entries/domain/entities/fuel_entry.dart';
import '../../features/maintenance/domain/entities/maintenance.dart';
import 'providers.dart';

// Vehicle providers
final vehiclesProvider = StreamProvider.family<List<Vehicle>, String>((ref, userId) {
  final vehicleRepository = ref.watch(vehicleRepositoryProvider);
  return vehicleRepository.watchVehicles(userId);
});

final allVehiclesProvider = StreamProvider<List<Vehicle>>((ref) {
  final vehicleRepository = ref.watch(vehicleRepositoryProvider);
  return vehicleRepository.watchAllVehicles();
});

final vehicleProvider = FutureProvider.family<Vehicle, String>((ref, vehicleId) async {
  final vehicleRepository = ref.watch(vehicleRepositoryProvider);
  return vehicleRepository.getVehicle(vehicleId);
});

final selectedVehicleProvider = StateProvider<Vehicle?>((ref) {
  return null;
});

// Fuel Entry providers
final fuelEntriesProvider = StreamProvider.family<List<FuelEntry>, String>((ref, vehicleId) {
  final fuelEntryRepository = ref.watch(fuelEntryRepositoryProvider);
  return fuelEntryRepository.watchFuelEntries(vehicleId);
});

final fuelEntriesByMonthProvider = FutureProvider.family<List<FuelEntry>, (String, DateTime)>((ref, params) async {
  final fuelEntryRepository = ref.watch(fuelEntryRepositoryProvider);
  return fuelEntryRepository.getFuelEntriesByMonth(params.$1, params.$2);
});

final totalFuelCostProvider = FutureProvider.family<double, (String, DateTime, DateTime)>((ref, params) async {
  final fuelEntryRepository = ref.watch(fuelEntryRepositoryProvider);
  return fuelEntryRepository.getTotalFuelCost(params.$1, params.$2, params.$3);
});

final totalFuelLitersProvider = FutureProvider.family<double, (String, DateTime, DateTime)>((ref, params) async {
  final fuelEntryRepository = ref.watch(fuelEntryRepositoryProvider);
  return fuelEntryRepository.getTotalFuelLiters(params.$1, params.$2, params.$3);
});

// Maintenance providers
final maintenancesProvider = StreamProvider.family<List<Maintenance>, String>((ref, vehicleId) {
  final maintenanceRepository = ref.watch(maintenanceRepositoryProvider);
  return maintenanceRepository.watchMaintenances(vehicleId);
});

final maintenancesByMonthProvider = FutureProvider.family<List<Maintenance>, (String, DateTime)>((ref, params) async {
  final maintenanceRepository = ref.watch(maintenanceRepositoryProvider);
  return maintenanceRepository.getMaintenancesByMonth(params.$1, params.$2);
});

final totalMaintenanceCostProvider = FutureProvider.family<double, (String, DateTime, DateTime)>((ref, params) async {
  final maintenanceRepository = ref.watch(maintenanceRepositoryProvider);
  return maintenanceRepository.getTotalMaintenanceCost(params.$1, params.$2, params.$3);
});

// Dashboard data provider (combined fuel and maintenance data)
final dashboardDataProvider = FutureProvider.family<DashboardData, String>((ref, userId) async {
  final vehicleRepository = ref.watch(vehicleRepositoryProvider);
  final vehicles = await vehicleRepository.getVehicles(userId);
  
  if (vehicles.isEmpty) {
    return DashboardData(
      vehicles: [],
      totalExpenses: 0,
      fuelExpenses: 0,
      maintenanceExpenses: 0,
      fuelPercentage: 0,
      maintenancePercentage: 0,
    );
  }

  final fuelEntryRepository = ref.watch(fuelEntryRepositoryProvider);
  final maintenanceRepository = ref.watch(maintenanceRepositoryProvider);

  final now = DateTime.now();
  final startOfMonth = DateTime(now.year, now.month, 1);
  final endOfMonth = DateTime(now.year, now.month + 1, 0, 23, 59, 59);

  double totalFuelCost = 0;
  double totalMaintenanceCost = 0;

  for (var vehicle in vehicles) {
    totalFuelCost += await fuelEntryRepository.getTotalFuelCost(vehicle.id, startOfMonth, endOfMonth);
    totalMaintenanceCost += await maintenanceRepository.getTotalMaintenanceCost(vehicle.id, startOfMonth, endOfMonth);
  }

  final totalExpenses = totalFuelCost + totalMaintenanceCost;
  double fuelPercentage = 0;
  double maintenancePercentage = 0;

  if (totalExpenses > 0) {
    fuelPercentage = (totalFuelCost / totalExpenses) * 100;
    maintenancePercentage = (totalMaintenanceCost / totalExpenses) * 100;
  }

  return DashboardData(
    vehicles: vehicles,
    totalExpenses: totalExpenses,
    fuelExpenses: totalFuelCost,
    maintenanceExpenses: totalMaintenanceCost,
    fuelPercentage: fuelPercentage,
    maintenancePercentage: maintenancePercentage,
  );
});

class DashboardData {
  final List<Vehicle> vehicles;
  final double totalExpenses;
  final double fuelExpenses;
  final double maintenanceExpenses;
  final double fuelPercentage;
  final double maintenancePercentage;

  DashboardData({
    required this.vehicles,
    required this.totalExpenses,
    required this.fuelExpenses,
    required this.maintenanceExpenses,
    required this.fuelPercentage,
    required this.maintenancePercentage,
  });
}
