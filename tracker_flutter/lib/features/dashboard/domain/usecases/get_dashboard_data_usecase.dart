import '../../../vehicles/domain/entities/vehicle.dart';
import '../../../vehicles/domain/repositories/vehicle_repository.dart';
import '../../../fuel_entries/domain/repositories/fuel_entry_repository.dart';
import '../../../maintenance/domain/repositories/maintenance_repository.dart';

class DashboardData {
  final List<Vehicle> vehicles;
  final double totalExpenses;
  final double fuelExpenses;
  final double maintenanceExpenses;
  final double fuelPercentage;
  final double maintenancePercentage;
  final Map<String, VehicleStats> vehicleStats;

  DashboardData({
    required this.vehicles,
    required this.totalExpenses,
    required this.fuelExpenses,
    required this.maintenanceExpenses,
    required this.fuelPercentage,
    required this.maintenancePercentage,
    required this.vehicleStats,
  });
}

class VehicleStats {
  final double monthlyFuelLiters;
  final double monthlyFuelCost;
  final double monthlyMaintenanceCost;

  VehicleStats({
    required this.monthlyFuelLiters,
    required this.monthlyFuelCost,
    required this.monthlyMaintenanceCost,
  });
}

class GetDashboardDataUseCase {
  final VehicleRepository _vehicleRepository;
  final FuelEntryRepository _fuelEntryRepository;
  final MaintenanceRepository _maintenanceRepository;

  GetDashboardDataUseCase(
    this._vehicleRepository,
    this._fuelEntryRepository,
    this._maintenanceRepository,
  );

  Future<DashboardData> execute(String userId, {bool isTeamView = false}) async {
    final vehicles = isTeamView
        ? await _vehicleRepository.getAllVehicles()
        : await _vehicleRepository.getVehicles(userId);

    if (vehicles.isEmpty) {
      return DashboardData(
        vehicles: [],
        totalExpenses: 0,
        fuelExpenses: 0,
        maintenanceExpenses: 0,
        fuelPercentage: 0,
        maintenancePercentage: 0,
        vehicleStats: {},
      );
    }

    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1);
    final endOfMonth = DateTime(now.year, now.month + 1, 0, 23, 59, 59);

    double totalFuelCost = 0;
    double totalMaintenanceCost = 0;
    final Map<String, VehicleStats> vehicleStatsMap = {};

    for (var vehicle in vehicles) {
      final fuelCost = await _fuelEntryRepository.getTotalFuelCost(vehicle.id, startOfMonth, endOfMonth);
      final fuelLiters = await _fuelEntryRepository.getTotalFuelLiters(vehicle.id, startOfMonth, endOfMonth);
      final maintenanceCost = await _maintenanceRepository.getTotalMaintenanceCost(vehicle.id, startOfMonth, endOfMonth);

      totalFuelCost += fuelCost;
      totalMaintenanceCost += maintenanceCost;

      vehicleStatsMap[vehicle.id] = VehicleStats(
        monthlyFuelLiters: fuelLiters,
        monthlyFuelCost: fuelCost,
        monthlyMaintenanceCost: maintenanceCost,
      );
    }

    final totalExpenses = totalFuelCost + totalMaintenanceCost;
    double fuelPercentage = 0;
    double maintenancePercentage = 0;

    if (totalExpenses > 0) {
      fuelPercentage = (totalFuelCost / totalExpenses) * 100;
      maintenancePercentage = (totalMaintenanceCost / totalExpenses) * 100;
    }

    return DashboardData(
      vehicles: vehicles,
      totalExpenses: totalExpenses,
      fuelExpenses: totalFuelCost,
      maintenanceExpenses: totalMaintenanceCost,
      fuelPercentage: fuelPercentage,
      maintenancePercentage: maintenancePercentage,
      vehicleStats: vehicleStatsMap,
    );
  }
}
