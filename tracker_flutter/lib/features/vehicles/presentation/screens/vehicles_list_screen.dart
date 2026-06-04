import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../features/auth/domain/entities/user.dart';
import '../../../../shared/providers/features_providers.dart';
import '../../../../shared/providers/providers.dart';
import '../../../../config/router/app_router.dart';

class VehiclesListScreen extends ConsumerWidget {
  const VehiclesListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);

    return authState.when(
      data: (user) {
        if (user == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Vehicles')),
            body: const Center(child: Text('Not authenticated')),
          );
        }

        final isTeamView = user.role.canViewTeamVehicles;
        final vehiclesAsync = isTeamView
            ? ref.watch(allVehiclesProvider)
            : ref.watch(vehiclesProvider(user.id));

        return Scaffold(
          appBar: AppBar(
            title: Text(isTeamView ? 'Fleet Vehicles' : 'My Vehicles'),
          ),
          body: vehiclesAsync.when(
            data: (vehicles) {
              if (vehicles.isEmpty) {
                return const Center(
                  child: Text('No vehicles added yet'),
                );
              }

              return ListView.builder(
                itemCount: vehicles.length,
                itemBuilder: (context, index) {
                  final vehicle = vehicles[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: ListTile(
                      title: Text('${vehicle.make} ${vehicle.model}'),
                      subtitle: Text('${vehicle.licensePlate} • ${vehicle.fuelType}'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => _showVehicleActions(context, user, vehicle),
                    ),
                  );
                },
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stackTrace) => Center(
              child: Text('Error: $error'),
            ),
          ),
          floatingActionButton: user.role.canAddVehicle
              ? FloatingActionButton(
                  onPressed: () {
                    context.goNamed(AppRoute.addVehicle.name);
                  },
                  child: const Icon(Icons.add),
                )
              : null,
        );
      },
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (error, stackTrace) => Scaffold(
        body: Center(child: Text('Error: $error')),
      ),
    );
  }

  void _showVehicleActions(BuildContext context, User user, vehicle) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.local_gas_station),
                title: const Text('View Fuel Entries'),
                onTap: () {
                  Navigator.pop(context);
                  context.go('/fuel-entries/${vehicle.id}');
                },
              ),
              ListTile(
                leading: const Icon(Icons.build),
                title: const Text('View Maintenance'),
                onTap: () {
                  Navigator.pop(context);
                  context.go('/maintenance/${vehicle.id}');
                },
              ),
              if (user.role.canAddFuelEntry)
                ListTile(
                  leading: const Icon(Icons.add_circle_outline),
                  title: const Text('Add Fuel Entry'),
                  onTap: () {
                    Navigator.pop(context);
                    context.go('/fuel-entries/${vehicle.id}/add');
                  },
                ),
              if (user.role.canAddMaintenance)
                ListTile(
                  leading: const Icon(Icons.add_circle_outline),
                  title: const Text('Add Maintenance'),
                  onTap: () {
                    Navigator.pop(context);
                    context.go('/maintenance/${vehicle.id}/add');
                  },
                ),
            ],
          ),
        );
      },
    );
  }
}
