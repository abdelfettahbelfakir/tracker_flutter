import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/vehicles/presentation/screens/vehicles_list_screen.dart';
import '../../features/vehicles/presentation/screens/add_vehicle_screen.dart';
import '../../features/fuel_entries/presentation/screens/fuel_entries_screen.dart';
import '../../features/fuel_entries/presentation/screens/add_fuel_entry_screen.dart';
import '../../features/maintenance/presentation/screens/maintenance_screen.dart';
import '../../features/maintenance/presentation/screens/add_maintenance_screen.dart';

enum AppRoute {
  login,
  register,
  dashboard,
  vehicles,
  addVehicle,
  fuelEntries,
  addFuelEntry,
  maintenance,
  addMaintenance,
}

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      // TODO: Add auth check here
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        name: AppRoute.login.name,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        name: AppRoute.register.name,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/dashboard',
        name: AppRoute.dashboard.name,
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: '/vehicles',
        name: AppRoute.vehicles.name,
        builder: (context, state) => const VehiclesListScreen(),
        routes: [
          GoRoute(
            path: 'add',
            name: AppRoute.addVehicle.name,
            builder: (context, state) => const AddVehicleScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/fuel-entries/:vehicleId',
        name: AppRoute.fuelEntries.name,
        builder: (context, state) {
          final vehicleId = state.pathParameters['vehicleId']!;
          return FuelEntriesScreen(vehicleId: vehicleId);
        },
        routes: [
          GoRoute(
            path: 'add',
            name: AppRoute.addFuelEntry.name,
            builder: (context, state) {
              final vehicleId = state.pathParameters['vehicleId']!;
              return AddFuelEntryScreen(vehicleId: vehicleId);
            },
          ),
        ],
      ),
      GoRoute(
        path: '/maintenance/:vehicleId',
        name: AppRoute.maintenance.name,
        builder: (context, state) {
          final vehicleId = state.pathParameters['vehicleId']!;
          return MaintenanceScreen(vehicleId: vehicleId);
        },
        routes: [
          GoRoute(
            path: 'add',
            name: AppRoute.addMaintenance.name,
            builder: (context, state) {
              final vehicleId = state.pathParameters['vehicleId']!;
              return AddMaintenanceScreen(vehicleId: vehicleId);
            },
          ),
        ],
      ),
    ],
  );
}
