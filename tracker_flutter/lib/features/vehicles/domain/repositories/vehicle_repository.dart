import '../entities/vehicle.dart';

abstract class VehicleRepository {
  Future<List<Vehicle>> getVehicles(String userId);
  Future<List<Vehicle>> getAllVehicles();
  Future<Vehicle> getVehicle(String vehicleId);
  Future<String> addVehicle(Vehicle vehicle);
  Future<void> updateVehicle(Vehicle vehicle);
  Future<void> deleteVehicle(String vehicleId);
  Stream<List<Vehicle>> watchVehicles(String userId);
  Stream<List<Vehicle>> watchAllVehicles();
}
