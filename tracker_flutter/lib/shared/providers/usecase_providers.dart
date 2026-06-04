import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'providers.dart';
import '../../features/auth/domain/usecases/sign_in_usecase.dart';
import '../../features/auth/domain/usecases/sign_up_usecase.dart';
import '../../features/auth/domain/usecases/sign_out_usecase.dart';
import '../../features/vehicles/domain/usecases/add_vehicle_usecase.dart';
import '../../features/vehicles/domain/usecases/get_vehicles_usecase.dart';
import '../../features/fuel_entries/domain/usecases/add_fuel_entry_usecase.dart';
import '../../features/maintenance/domain/usecases/add_maintenance_usecase.dart';
import '../../features/maintenance/domain/usecases/get_maintenance_categories_usecase.dart';
import '../../features/dashboard/domain/usecases/get_dashboard_data_usecase.dart';

// Auth UseCases
final signInUseCaseProvider = Provider<SignInUseCase>((ref) {
  return SignInUseCase(ref.watch(authRepositoryProvider));
});

final signUpUseCaseProvider = Provider<SignUpUseCase>((ref) {
  return SignUpUseCase(ref.watch(authRepositoryProvider));
});

final signOutUseCaseProvider = Provider<SignOutUseCase>((ref) {
  return SignOutUseCase(ref.watch(authRepositoryProvider));
});

// Vehicle UseCases
final addVehicleUseCaseProvider = Provider<AddVehicleUseCase>((ref) {
  return AddVehicleUseCase(ref.watch(vehicleRepositoryProvider));
});

final getVehiclesUseCaseProvider = Provider<GetVehiclesUseCase>((ref) {
  return GetVehiclesUseCase(ref.watch(vehicleRepositoryProvider));
});

// Fuel Entry UseCases
final addFuelEntryUseCaseProvider = Provider<AddFuelEntryUseCase>((ref) {
  return AddFuelEntryUseCase(ref.watch(fuelEntryRepositoryProvider));
});

// Maintenance UseCases
final addMaintenanceUseCaseProvider = Provider<AddMaintenanceUseCase>((ref) {
  return AddMaintenanceUseCase(ref.watch(maintenanceRepositoryProvider));
});

final getMaintenanceCategoriesUseCaseProvider = Provider<GetMaintenanceCategoriesUseCase>((ref) {
  return GetMaintenanceCategoriesUseCase(ref.watch(maintenanceRepositoryProvider));
});

// Dashboard UseCases
final getDashboardDataUseCaseProvider = Provider<GetDashboardDataUseCase>((ref) {
  return GetDashboardDataUseCase(
    ref.watch(vehicleRepositoryProvider),
    ref.watch(fuelEntryRepositoryProvider),
    ref.watch(maintenanceRepositoryProvider),
  );
});
