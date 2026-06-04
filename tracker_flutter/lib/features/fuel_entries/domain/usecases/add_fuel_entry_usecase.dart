import '../entities/fuel_entry.dart';
import '../repositories/fuel_entry_repository.dart';

class AddFuelEntryUseCase {
  final FuelEntryRepository _repository;

  AddFuelEntryUseCase(this._repository);

  Future<String> execute(FuelEntry entry) {
    return _repository.addFuelEntry(entry);
  }
}
