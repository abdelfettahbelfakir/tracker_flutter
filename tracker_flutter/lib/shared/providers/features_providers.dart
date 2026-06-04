import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/domain/entities/user.dart';
import '../../features/vehicles/domain/entities/vehicle.dart';
import '../../features/fuel_entries/domain/entities/fuel_entry.dart';
import '../../features/maintenance/domain/entities/maintenance.dart';
import '../../features/dashboard/domain/usecases/get_dashboard_data_usecase.dart';
import 'providers.dart';
import 'usecase_providers.dart';

// Vehicle providers
final vehiclesProvider = StreamProvider.family<List<Vehicle>, String>((ref, userId) {
  final getVehiclesUseCase = ref.watch(getVehiclesUseCaseProvider);
  return getVehiclesUseCase.execute(userId);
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

final maintenanceCategoriesProvider = FutureProvider.family<List<MaintenanceCategory>, String>((ref, userId) async {
  final getMaintenanceCategoriesUseCase = ref.watch(getMaintenanceCategoriesUseCaseProvider);
  return getMaintenanceCategoriesUseCase.execute(userId);
});

// Dashboard data provider (combined fuel and maintenance data)
final dashboardDataProvider = FutureProvider.family<DashboardData, String>((ref, userId) async {
  // Use authStateProvider to get current user's role for role-based data fetching
  final authState = ref.watch(authStateProvider);
  final currentUser = authState.asData?.value;
  
  final isTeamView = currentUser?.role.canViewTeamVehicles ?? false;
  
  // Watch the appropriate vehicles stream to make this provider reactive
  if (isTeamView) {
    ref.watch(allVehiclesProvider);
  } else {
    ref.watch(vehiclesProvider(userId));
  }
  
  final getDashboardDataUseCase = ref.watch(getDashboardDataUseCaseProvider);
  return getDashboardDataUseCase.execute(userId, isTeamView: isTeamView);
});
