import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/fuel_entry.dart';
import '../../domain/repositories/fuel_entry_repository.dart';
import '../../../../core/utils/logger.dart';
import '../../../../core/constants/app_constants.dart';

class FirebaseFuelEntryRepository implements FuelEntryRepository {
  final FirebaseFirestore _firestore;

  FirebaseFuelEntryRepository({required FirebaseFirestore firestore})
      : _firestore = firestore;

  @override
  Future<List<FuelEntry>> getFuelEntries(String vehicleId) async {
    try {
      Logger.info('Fetching fuel entries for vehicle: $vehicleId');

      final snapshot = await _firestore
          .collectionGroup(AppConstants.fuelEntriesCollection)
          .where('vehicleId', isEqualTo: vehicleId)
          .orderBy('date', descending: true)
          .get();

      final fuelEntries = snapshot.docs
          .map((doc) => FuelEntry.fromMap({...doc.data(), 'id': doc.id}))
          .toList();

      Logger.success('Fetched ${fuelEntries.length} fuel entries');
      return fuelEntries;
    } catch (e) {
      Logger.error('Error fetching fuel entries: $e');
      throw Exception('Failed to fetch fuel entries');
    }
  }

  @override
  Future<List<FuelEntry>> getFuelEntriesByMonth(String vehicleId, DateTime month) async {
    try {
      Logger.info('Fetching fuel entries for vehicle: $vehicleId for month: ${month.month}/${month.year}');

      final startOfMonth = DateTime(month.year, month.month, 1);
      final endOfMonth = DateTime(month.year, month.month + 1, 0, 23, 59, 59);

      final snapshot = await _firestore
          .collectionGroup(AppConstants.fuelEntriesCollection)
          .where('vehicleId', isEqualTo: vehicleId)
          .where('date', isGreaterThanOrEqualTo: startOfMonth.toIso8601String())
          .where('date', isLessThanOrEqualTo: endOfMonth.toIso8601String())
          .orderBy('date', descending: true)
          .get();

      final fuelEntries = snapshot.docs
          .map((doc) => FuelEntry.fromMap({...doc.data(), 'id': doc.id}))
          .toList();

      Logger.success('Fetched ${fuelEntries.length} fuel entries for month');
      return fuelEntries;
    } catch (e) {
      Logger.error('Error fetching fuel entries by month: $e');
      throw Exception('Failed to fetch fuel entries');
    }
  }

  @override
  Future<FuelEntry> getFuelEntry(String fuelEntryId) async {
    try {
      Logger.info('Fetching fuel entry: $fuelEntryId');

      final snapshot = await _firestore
          .collectionGroup(AppConstants.fuelEntriesCollection)
          .where(FieldPath.documentId, isEqualTo: fuelEntryId)
          .limit(1)
          .get();

      if (snapshot.docs.isEmpty) {
        throw Exception('Fuel entry not found');
      }

      return FuelEntry.fromMap({...snapshot.docs.first.data(), 'id': fuelEntryId});
    } catch (e) {
      Logger.error('Error fetching fuel entry: $e');
      throw Exception('Failed to fetch fuel entry');
    }
  }

  @override
  Future<String> addFuelEntry(FuelEntry fuelEntry) async {
    try {
      Logger.info('Adding fuel entry for vehicle: ${fuelEntry.vehicleId}');

      final ref = _firestore
          .collection('users')
          .doc(fuelEntry.userId)
          .collection(AppConstants.fuelEntriesCollection)
          .doc(fuelEntry.id);

      await ref.set(fuelEntry.toMap());

      Logger.success('Fuel entry added: ${fuelEntry.id}');
      return fuelEntry.id;
    } catch (e) {
      Logger.error('Error adding fuel entry: $e');
      throw Exception('Failed to add fuel entry');
    }
  }

  @override
  Future<void> updateFuelEntry(FuelEntry fuelEntry) async {
    try {
      Logger.info('Updating fuel entry: ${fuelEntry.id}');

      await _firestore
          .collection('users')
          .doc(fuelEntry.userId)
          .collection(AppConstants.fuelEntriesCollection)
          .doc(fuelEntry.id)
          .update(fuelEntry.toMap());

      Logger.success('Fuel entry updated: ${fuelEntry.id}');
    } catch (e) {
      Logger.error('Error updating fuel entry: $e');
      throw Exception('Failed to update fuel entry');
    }
  }

  @override
  Future<void> deleteFuelEntry(String fuelEntryId) async {
    try {
      Logger.info('Deleting fuel entry: $fuelEntryId');

      await _firestore
          .collectionGroup(AppConstants.fuelEntriesCollection)
          .where(FieldPath.documentId, isEqualTo: fuelEntryId)
          .get()
          .then((snapshot) {
        for (var doc in snapshot.docs) {
          doc.reference.delete();
        }
      });

      Logger.success('Fuel entry deleted: $fuelEntryId');
    } catch (e) {
      Logger.error('Error deleting fuel entry: $e');
      throw Exception('Failed to delete fuel entry');
    }
  }

  @override
  Future<double> getTotalFuelCost(String vehicleId, DateTime startDate, DateTime endDate) async {
    try {
      final snapshot = await _firestore
          .collectionGroup(AppConstants.fuelEntriesCollection)
          .where('vehicleId', isEqualTo: vehicleId)
          .where('date', isGreaterThanOrEqualTo: startDate.toIso8601String())
          .where('date', isLessThanOrEqualTo: endDate.toIso8601String())
          .get();

      double total = 0;
      for (var doc in snapshot.docs) {
        total += (doc.data()['totalAmount'] as num).toDouble();
      }

      return total;
    } catch (e) {
      Logger.error('Error calculating total fuel cost: $e');
      return 0;
    }
  }

  @override
  Future<double> getTotalFuelLiters(String vehicleId, DateTime startDate, DateTime endDate) async {
    try {
      final snapshot = await _firestore
          .collectionGroup(AppConstants.fuelEntriesCollection)
          .where('vehicleId', isEqualTo: vehicleId)
          .where('date', isGreaterThanOrEqualTo: startDate.toIso8601String())
          .where('date', isLessThanOrEqualTo: endDate.toIso8601String())
          .get();

      double total = 0;
      for (var doc in snapshot.docs) {
        total += (doc.data()['liters'] as num).toDouble();
      }

      return total;
    } catch (e) {
      Logger.error('Error calculating total fuel liters: $e');
      return 0;
    }
  }

  @override
  Stream<List<FuelEntry>> watchFuelEntries(String vehicleId) {
    return _firestore
        .collectionGroup(AppConstants.fuelEntriesCollection)
        .where('vehicleId', isEqualTo: vehicleId)
        .orderBy('date', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => FuelEntry.fromMap({...doc.data(), 'id': doc.id}))
            .toList());
  }
}
