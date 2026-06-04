import 'dart:async';
import '../../domain/entities/fuel_entry.dart';
import '../../domain/repositories/fuel_entry_repository.dart';

class FakeFuelEntryRepository implements FuelEntryRepository {
  final List<FuelEntry> _fuelEntries = [];
  final StreamController<List<FuelEntry>> _fuelEntriesController = StreamController<List<FuelEntry>>.broadcast();

  FakeFuelEntryRepository() {
    _fuelEntriesController.add(_fuelEntries);
  }

  @override
  Future<List<FuelEntry>> getFuelEntries(String vehicleId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _fuelEntries.where((e) => e.vehicleId == vehicleId).toList();
  }

  @override
  Future<List<FuelEntry>> getFuelEntriesByMonth(String vehicleId, DateTime month) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _fuelEntries.where((e) => 
      e.vehicleId == vehicleId && 
      e.date.year == month.year && 
      e.date.month == month.month
    ).toList();
  }

  @override
  Future<FuelEntry> getFuelEntry(String fuelEntryId) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _fuelEntries.firstWhere((e) => e.id == fuelEntryId);
  }

  @override
  Future<String> addFuelEntry(FuelEntry fuelEntry) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _fuelEntries.add(fuelEntry);
    _fuelEntriesController.add(List.unmodifiable(_fuelEntries));
    return fuelEntry.id;
  }

  @override
  Future<void> updateFuelEntry(FuelEntry fuelEntry) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final index = _fuelEntries.indexWhere((e) => e.id == fuelEntry.id);
    if (index != -1) {
      _fuelEntries[index] = fuelEntry;
      _fuelEntriesController.add(List.unmodifiable(_fuelEntries));
    }
  }

  @override
  Future<void> deleteFuelEntry(String fuelEntryId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _fuelEntries.removeWhere((e) => e.id == fuelEntryId);
    _fuelEntriesController.add(List.unmodifiable(_fuelEntries));
  }

  @override
  Future<double> getTotalFuelCost(String vehicleId, DateTime startDate, DateTime endDate) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _fuelEntries
        .where((e) => e.vehicleId == vehicleId && e.date.isAfter(startDate) && e.date.isBefore(endDate))
        .fold<double>(0.0, (sum, e) => sum + e.totalAmount);
  }

  @override
  Future<double> getTotalFuelLiters(String vehicleId, DateTime startDate, DateTime endDate) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _fuelEntries
        .where((e) => e.vehicleId == vehicleId && e.date.isAfter(startDate) && e.date.isBefore(endDate))
        .fold<double>(0.0, (sum, e) => sum + e.liters);
  }

  @override
  Stream<List<FuelEntry>> watchFuelEntries(String vehicleId) {
    return _fuelEntriesController.stream.map((list) => list.where((e) => e.vehicleId == vehicleId).toList());
  }
}
