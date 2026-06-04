import '../entities/fuel_entry.dart';

abstract class FuelEntryRepository {
  Future<List<FuelEntry>> getFuelEntries(String vehicleId);
  Future<List<FuelEntry>> getFuelEntriesByMonth(String vehicleId, DateTime month);
  Future<FuelEntry> getFuelEntry(String fuelEntryId);
  Future<String> addFuelEntry(FuelEntry fuelEntry);
  Future<void> updateFuelEntry(FuelEntry fuelEntry);
  Future<void> deleteFuelEntry(String fuelEntryId);
  Future<double> getTotalFuelCost(String vehicleId, DateTime startDate, DateTime endDate);
  Future<double> getTotalFuelLiters(String vehicleId, DateTime startDate, DateTime endDate);
  Stream<List<FuelEntry>> watchFuelEntries(String vehicleId);
}
