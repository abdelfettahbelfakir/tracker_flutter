import 'dart:async';
import '../../domain/entities/vehicle.dart';
import '../../domain/repositories/vehicle_repository.dart';

class FakeVehicleRepository implements VehicleRepository {
  final List<Vehicle> _vehicles = [];
  final StreamController<List<Vehicle>> _vehiclesController = StreamController<List<Vehicle>>.broadcast();

  FakeVehicleRepository() {
    _vehiclesController.add(_vehicles);
  }

  @override
  Future<List<Vehicle>> getVehicles(String userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _vehicles.where((v) => v.userId == userId).toList();
  }

  @override
  Future<List<Vehicle>> getAllVehicles() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return List.unmodifiable(_vehicles);
  }

  @override
  Future<Vehicle> getVehicle(String vehicleId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _vehicles.firstWhere((v) => v.id == vehicleId, orElse: () => throw Exception('Vehicle not found'));
  }

  @override
  Future<String> addVehicle(Vehicle vehicle) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _vehicles.add(vehicle);
    _vehiclesController.add(List.unmodifiable(_vehicles));
    return vehicle.id;
  }

  @override
  Future<void> updateVehicle(Vehicle vehicle) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final index = _vehicles.indexWhere((v) => v.id == vehicle.id);
    if (index != -1) {
      _vehicles[index] = vehicle;
      _vehiclesController.add(List.unmodifiable(_vehicles));
    }
  }

  @override
  Future<void> deleteVehicle(String vehicleId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _vehicles.removeWhere((v) => v.id == vehicleId);
    _vehiclesController.add(List.unmodifiable(_vehicles));
  }

  @override
  Stream<List<Vehicle>> watchVehicles(String userId) {
    return _vehiclesController.stream.map((list) => list.where((v) => v.userId == userId).toList());
  }

  @override
  Stream<List<Vehicle>> watchAllVehicles() {
    return _vehiclesController.stream;
  }
}
