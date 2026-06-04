import '../entities/vehicle.dart';
import '../repositories/vehicle_repository.dart';

class GetVehiclesUseCase {
  final VehicleRepository _repository;

  GetVehiclesUseCase(this._repository);

  Stream<List<Vehicle>> execute(String userId) {
    return _repository.watchVehicles(userId);
  }
}
