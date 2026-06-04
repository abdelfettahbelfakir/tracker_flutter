import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../core/config/firebase_config.dart';
import '../../features/auth/data/datasources/fake_auth_repository.dart';
import '../../features/auth/data/datasources/firebase_auth_repository.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/entities/user.dart' as user_entity;
import '../../features/vehicles/data/datasources/firebase_vehicle_repository.dart';
import '../../features/vehicles/domain/repositories/vehicle_repository.dart';
import '../../features/fuel_entries/data/datasources/firebase_fuel_entry_repository.dart';
import '../../features/fuel_entries/domain/repositories/fuel_entry_repository.dart';
import '../../features/maintenance/data/datasources/firebase_maintenance_repository.dart';
import '../../features/maintenance/domain/repositories/maintenance_repository.dart';
import '../../features/maintenance/data/datasources/category_remote_datasource.dart';
import '../../core/network/dio_client.dart';

import '../../features/vehicles/data/datasources/fake_vehicle_repository.dart';
import '../../features/fuel_entries/data/datasources/fake_fuel_entry_repository.dart';
import '../../features/maintenance/data/datasources/fake_maintenance_repository.dart';

// Firebase instances
final firebaseAuthProvider = Provider<FirebaseAuth>((ref) {
  return FirebaseAuth.instance;
});

final firebaseFirestoreProvider = Provider<FirebaseFirestore>((ref) {
  return FirebaseFirestore.instance;
});

// Singleton fake repositories to preserve state across provider rebuilds
final _fakeVehicleRepository = FakeVehicleRepository();
final _fakeFuelEntryRepository = FakeFuelEntryRepository();
final _fakeMaintenanceRepository = FakeMaintenanceRepository();

// Repository providers
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  if (FirebaseConfig.isConfigured) {
    return FirebaseAuthRepository(
      firebaseAuth: ref.watch(firebaseAuthProvider),
      firestore: ref.watch(firebaseFirestoreProvider),
    );
  }

  return FakeAuthRepository();
});

final vehicleRepositoryProvider = Provider<VehicleRepository>((ref) {
  if (FirebaseConfig.isConfigured) {
    return FirebaseVehicleRepository(
      firestore: ref.watch(firebaseFirestoreProvider),
    );
  }
  return _fakeVehicleRepository;
});

final fuelEntryRepositoryProvider = Provider<FuelEntryRepository>((ref) {
  if (FirebaseConfig.isConfigured) {
    return FirebaseFuelEntryRepository(
      firestore: ref.watch(firebaseFirestoreProvider),
    );
  }
  return _fakeFuelEntryRepository;
});

final categoryRemoteDataSourceProvider = Provider<CategoryRemoteDataSource>((ref) {
  return DioCategoryRemoteDataSource(ref.watch(dioProvider));
});

final maintenanceRepositoryProvider = Provider<MaintenanceRepository>((ref) {
  if (FirebaseConfig.isConfigured) {
    return FirebaseMaintenanceRepository(
      firestore: ref.watch(firebaseFirestoreProvider),
      remoteDataSource: ref.watch(categoryRemoteDataSourceProvider),
    );
  }
  return _fakeMaintenanceRepository;
});

// Auth state provider
final authStateProvider = StreamProvider<user_entity.User?>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return authRepository.authStateChanges();
});

// Current user provider
final currentUserProvider = FutureProvider<user_entity.User?>((ref) async {
  final authRepository = ref.watch(authRepositoryProvider);
  return authRepository.getCurrentUser();
});

// Auth loading state
final authLoadingProvider = StateProvider<bool>((ref) {
  return false;
});
