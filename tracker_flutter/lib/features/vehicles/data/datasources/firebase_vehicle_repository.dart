import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/vehicle.dart';
import '../../domain/repositories/vehicle_repository.dart';
import '../../../../core/utils/logger.dart';
import '../../../../core/constants/app_constants.dart';

class FirebaseVehicleRepository implements VehicleRepository {
  final FirebaseFirestore _firestore;

  FirebaseVehicleRepository({required FirebaseFirestore firestore})
      : _firestore = firestore;

  @override
  Future<List<Vehicle>> getVehicles(String userId) async {
    try {
      Logger.info('Fetching vehicles for user: $userId');

      final snapshot = await _firestore
          .collection('users')
          .doc(userId)
          .collection(AppConstants.vehiclesCollection)
          .get();

      final vehicles = snapshot.docs
          .map((doc) => Vehicle.fromMap({...doc.data(), 'id': doc.id}))
          .toList();

      Logger.success('Fetched ${vehicles.length} vehicles');
      return vehicles;
    } catch (e) {
      Logger.error('Error fetching vehicles: $e');
      throw Exception('Failed to fetch vehicles');
    }
  }

  @override
  Future<Vehicle> getVehicle(String vehicleId) async {
    try {
      Logger.info('Fetching vehicle: $vehicleId');

      final doc = await _firestore
          .collectionGroup(AppConstants.vehiclesCollection)
          .where(FieldPath.documentId, isEqualTo: vehicleId)
          .limit(1)
          .get();

      if (doc.docs.isEmpty) {
        throw Exception('Vehicle not found');
      }

      return Vehicle.fromMap({...doc.docs.first.data(), 'id': vehicleId});
    } catch (e) {
      Logger.error('Error fetching vehicle: $e');
      throw Exception('Failed to fetch vehicle');
    }
  }

  @override
  Future<String> addVehicle(Vehicle vehicle) async {
    try {
      Logger.info('Adding vehicle: ${vehicle.licensePlate}');

      final ref = _firestore
          .collection('users')
          .doc(vehicle.userId)
          .collection(AppConstants.vehiclesCollection)
          .doc(vehicle.id);

      await ref.set(vehicle.toMap());

      Logger.success('Vehicle added: ${vehicle.licensePlate}');
      return vehicle.id;
    } catch (e) {
      Logger.error('Error adding vehicle: $e');
      throw Exception('Failed to add vehicle');
    }
  }

  @override
  Future<void> updateVehicle(Vehicle vehicle) async {
    try {
      Logger.info('Updating vehicle: ${vehicle.licensePlate}');

      await _firestore
          .collection('users')
          .doc(vehicle.userId)
          .collection(AppConstants.vehiclesCollection)
          .doc(vehicle.id)
          .update(vehicle.toMap());

      Logger.success('Vehicle updated: ${vehicle.licensePlate}');
    } catch (e) {
      Logger.error('Error updating vehicle: $e');
      throw Exception('Failed to update vehicle');
    }
  }

  @override
  Future<void> deleteVehicle(String vehicleId) async {
    try {
      Logger.info('Deleting vehicle: $vehicleId');

      await _firestore
          .collectionGroup(AppConstants.vehiclesCollection)
          .where(FieldPath.documentId, isEqualTo: vehicleId)
          .get()
          .then((snapshot) {
        for (var doc in snapshot.docs) {
          doc.reference.delete();
        }
      });

      Logger.success('Vehicle deleted: $vehicleId');
    } catch (e) {
      Logger.error('Error deleting vehicle: $e');
      throw Exception('Failed to delete vehicle');
    }
  }

  @override
  Stream<List<Vehicle>> watchVehicles(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection(AppConstants.vehiclesCollection)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Vehicle.fromMap({...doc.data(), 'id': doc.id}))
            .toList());
  }

  @override
  Future<List<Vehicle>> getAllVehicles() async {
    try {
      final snapshot = await _firestore
          .collectionGroup(AppConstants.vehiclesCollection)
          .get();

      return snapshot.docs
          .map((doc) => Vehicle.fromMap({...doc.data(), 'id': doc.id}))
          .toList();
    } catch (e) {
      Logger.error('Error fetching all vehicles: $e');
      throw Exception('Failed to fetch vehicles');
    }
  }

  @override
  Stream<List<Vehicle>> watchAllVehicles() {
    return _firestore
        .collectionGroup(AppConstants.vehiclesCollection)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Vehicle.fromMap({...doc.data(), 'id': doc.id}))
            .toList());
  }
}
