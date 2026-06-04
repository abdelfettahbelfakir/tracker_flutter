import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/maintenance.dart';
import '../../domain/repositories/maintenance_repository.dart';
import 'category_remote_datasource.dart';
import '../../../../core/utils/logger.dart';
import '../../../../core/constants/app_constants.dart';

class FirebaseMaintenanceRepository implements MaintenanceRepository {
  final FirebaseFirestore _firestore;
  final CategoryRemoteDataSource _remoteDataSource;

  FirebaseMaintenanceRepository({
    required FirebaseFirestore firestore,
    required CategoryRemoteDataSource remoteDataSource,
  })  : _firestore = firestore,
        _remoteDataSource = remoteDataSource;

  @override
  Future<List<Maintenance>> getMaintenances(String vehicleId) async {
    try {
      Logger.info('Fetching maintenances for vehicle: $vehicleId');

      final snapshot = await _firestore
          .collectionGroup(AppConstants.maintenanceCollection)
          .where('vehicleId', isEqualTo: vehicleId)
          .orderBy('date', descending: true)
          .get();

      final maintenances = snapshot.docs
          .map((doc) => Maintenance.fromMap({...doc.data(), 'id': doc.id}))
          .toList();

      Logger.success('Fetched ${maintenances.length} maintenances');
      return maintenances;
    } catch (e) {
      Logger.error('Error fetching maintenances: $e');
      throw Exception('Failed to fetch maintenances');
    }
  }

  @override
  Future<List<Maintenance>> getMaintenancesByMonth(String vehicleId, DateTime month) async {
    try {
      Logger.info('Fetching maintenances for vehicle: $vehicleId for month: ${month.month}/${month.year}');

      final startOfMonth = DateTime(month.year, month.month, 1);
      final endOfMonth = DateTime(month.year, month.month + 1, 0, 23, 59, 59);

      final snapshot = await _firestore
          .collectionGroup(AppConstants.maintenanceCollection)
          .where('vehicleId', isEqualTo: vehicleId)
          .where('date', isGreaterThanOrEqualTo: startOfMonth.toIso8601String())
          .where('date', isLessThanOrEqualTo: endOfMonth.toIso8601String())
          .orderBy('date', descending: true)
          .get();

      final maintenances = snapshot.docs
          .map((doc) => Maintenance.fromMap({...doc.data(), 'id': doc.id}))
          .toList();

      Logger.success('Fetched ${maintenances.length} maintenances for month');
      return maintenances;
    } catch (e) {
      Logger.error('Error fetching maintenances by month: $e');
      throw Exception('Failed to fetch maintenances');
    }
  }

  @override
  Future<List<Maintenance>> getMaintenancesByCategory(String vehicleId, String categoryId) async {
    try {
      Logger.info('Fetching maintenances for vehicle: $vehicleId, category: $categoryId');

      final snapshot = await _firestore
          .collectionGroup(AppConstants.maintenanceCollection)
          .where('vehicleId', isEqualTo: vehicleId)
          .where('categoryId', isEqualTo: categoryId)
          .orderBy('date', descending: true)
          .get();

      final maintenances = snapshot.docs
          .map((doc) => Maintenance.fromMap({...doc.data(), 'id': doc.id}))
          .toList();

      return maintenances;
    } catch (e) {
      Logger.error('Error fetching maintenances by category: $e');
      throw Exception('Failed to fetch maintenances');
    }
  }

  @override
  Future<Maintenance> getMaintenance(String maintenanceId) async {
    try {
      Logger.info('Fetching maintenance: $maintenanceId');

      final snapshot = await _firestore
          .collectionGroup(AppConstants.maintenanceCollection)
          .where(FieldPath.documentId, isEqualTo: maintenanceId)
          .limit(1)
          .get();

      if (snapshot.docs.isEmpty) {
        throw Exception('Maintenance not found');
      }

      return Maintenance.fromMap({...snapshot.docs.first.data(), 'id': maintenanceId});
    } catch (e) {
      Logger.error('Error fetching maintenance: $e');
      throw Exception('Failed to fetch maintenance');
    }
  }

  @override
  Future<String> addMaintenance(Maintenance maintenance) async {
    try {
      Logger.info('Adding maintenance for vehicle: ${maintenance.vehicleId}');

      final ref = _firestore
          .collection('users')
          .doc(maintenance.userId)
          .collection(AppConstants.maintenanceCollection)
          .doc(maintenance.id);

      await ref.set(maintenance.toMap());

      Logger.success('Maintenance added: ${maintenance.id}');
      return maintenance.id;
    } catch (e) {
      Logger.error('Error adding maintenance: $e');
      throw Exception('Failed to add maintenance');
    }
  }

  @override
  Future<void> updateMaintenance(Maintenance maintenance) async {
    try {
      Logger.info('Updating maintenance: ${maintenance.id}');

      await _firestore
          .collection('users')
          .doc(maintenance.userId)
          .collection(AppConstants.maintenanceCollection)
          .doc(maintenance.id)
          .update(maintenance.toMap());

      Logger.success('Maintenance updated: ${maintenance.id}');
    } catch (e) {
      Logger.error('Error updating maintenance: $e');
      throw Exception('Failed to update maintenance');
    }
  }

  @override
  Future<void> deleteMaintenance(String maintenanceId) async {
    try {
      Logger.info('Deleting maintenance: $maintenanceId');

      await _firestore
          .collectionGroup(AppConstants.maintenanceCollection)
          .where(FieldPath.documentId, isEqualTo: maintenanceId)
          .get()
          .then((snapshot) {
        for (var doc in snapshot.docs) {
          doc.reference.delete();
        }
      });

      Logger.success('Maintenance deleted: $maintenanceId');
    } catch (e) {
      Logger.error('Error deleting maintenance: $e');
      throw Exception('Failed to delete maintenance');
    }
  }

  @override
  Future<List<MaintenanceCategory>> getStandardCategories() async {
    return _remoteDataSource.getStandardCategories();
  }

  @override
  Future<List<MaintenanceCategory>> getCategories(String userId) async {
    try {
      Logger.info('Fetching maintenance categories for user: $userId');

      final snapshot = await _firestore
          .collection('users')
          .doc(userId)
          .collection(AppConstants.maintenanceCategoriesCollection)
          .get();

      final categories = snapshot.docs
          .map((doc) => MaintenanceCategory.fromMap({...doc.data(), 'id': doc.id}))
          .toList();

      Logger.success('Fetched ${categories.length} categories');
      return categories;
    } catch (e) {
      Logger.error('Error fetching categories: $e');
      throw Exception('Failed to fetch categories');
    }
  }

  @override
  Future<String> addCategory(MaintenanceCategory category) async {
    try {
      Logger.info('Adding maintenance category: ${category.name}');

      final ref = _firestore
          .collection('users')
          .doc(category.userId)
          .collection(AppConstants.maintenanceCategoriesCollection)
          .doc(category.id);

      await ref.set(category.toMap());

      Logger.success('Category added: ${category.name}');
      return category.id;
    } catch (e) {
      Logger.error('Error adding category: $e');
      throw Exception('Failed to add category');
    }
  }

  @override
  Future<double> getTotalMaintenanceCost(String vehicleId, DateTime startDate, DateTime endDate) async {
    try {
      final snapshot = await _firestore
          .collectionGroup(AppConstants.maintenanceCollection)
          .where('vehicleId', isEqualTo: vehicleId)
          .where('date', isGreaterThanOrEqualTo: startDate.toIso8601String())
          .where('date', isLessThanOrEqualTo: endDate.toIso8601String())
          .get();

      double total = 0;
      for (var doc in snapshot.docs) {
        total += (doc.data()['cost'] as num).toDouble();
      }

      return total;
    } catch (e) {
      Logger.error('Error calculating total maintenance cost: $e');
      return 0;
    }
  }

  @override
  Stream<List<Maintenance>> watchMaintenances(String vehicleId) {
    return _firestore
        .collectionGroup(AppConstants.maintenanceCollection)
        .where('vehicleId', isEqualTo: vehicleId)
        .orderBy('date', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Maintenance.fromMap({...doc.data(), 'id': doc.id}))
            .toList());
  }
}
