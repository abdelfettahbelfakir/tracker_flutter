import '../entities/vehicle.dart';
import '../repositories/vehicle_repository.dart';

class AddVehicleUseCase {
  final VehicleRepository _repository;

  AddVehicleUseCase(this._repository);

  Future<String> execute(Vehicle vehicle) {
    return _repository.addVehicle(vehicle);
  }
}
