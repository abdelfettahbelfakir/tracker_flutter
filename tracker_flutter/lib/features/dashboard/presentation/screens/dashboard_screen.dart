import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../features/auth/domain/entities/user.dart';
import '../../../../shared/providers/features_providers.dart';
import '../../../../shared/providers/providers.dart';
import '../../../../config/router/app_router.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);

    return authState.when(
      data: (user) {
        if (user == null) {
          return Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () {
                  // Navigate to login
                },
                child: const Text('Login'),
              ),
            ),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text('Dashboard'),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome message
                Text(
                  'Welcome, ${user.displayName}!',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Role: ${user.role.label}',
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 24),

                // Dashboard data
                DashboardContent(userId: user.id, userRole: user.role),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              context.pushNamed(AppRoute.addVehicle.name);
            },
            child: const Icon(Icons.add),
          ),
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
}

class DashboardContent extends ConsumerWidget {
  final String userId;
  final UserRole userRole;

  const DashboardContent({required this.userId, required this.userRole, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboardData = ref.watch(dashboardDataProvider(userId));

    return dashboardData.when(
      data: (data) {
        // Handle 70% gas / 30% maintenance repartition display if needed
        // The data already contains fuelExpenses and maintenanceExpenses

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stats cards
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    title: 'Total Expenses (Month)',
                    value: '\$${data.totalExpenses.toStringAsFixed(2)}',
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatCard(
                    title: 'Vehicles',
                    value: '${data.vehicles.length}',
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Expense breakdown (Repartition)
            if (data.totalExpenses > 0)
              _ExpenseBreakdown(
                fuelExpenses: data.fuelExpenses,
                maintenanceExpenses: data.maintenanceExpenses,
                fuelPercentage: data.fuelPercentage,
                maintenancePercentage: data.maintenancePercentage,
              ),
            const SizedBox(height: 24),

            // Fuel Consumption by Vehicle (Liters and Amount)
            const Text(
              'Fuel Consumption (This Month)',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            if (data.vehicles.isEmpty)
              const Center(child: Text('No vehicles data available'))
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: data.vehicles.length,
                itemBuilder: (context, index) {
                  final vehicle = data.vehicles[index];
                  final stats = data.vehicleStats[vehicle.id];
                  if (stats == null) return const SizedBox.shrink();

                  return Card(
                    child: ListTile(
                      title: Text('${vehicle.make} ${vehicle.model}'),
                      subtitle: Text(vehicle.licensePlate),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '${stats.monthlyFuelLiters.toStringAsFixed(1)} L',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '\$${stats.monthlyFuelCost.toStringAsFixed(2)}',
                            style: const TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            const SizedBox(height: 24),

            if (userRole == UserRole.admin) ...[
              const Text(
                'Admin Actions',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              _ActionCard(
                title: 'Manage Users',
                description: 'Create, update or remove accounts.',
                icon: Icons.admin_panel_settings,
                onTap: () {
                  // Placeholder for future user management screen
                },
              ),
              const SizedBox(height: 12),
              _ActionCard(
                title: 'All Vehicles',
                description: 'Browse all vehicles for the fleet.',
                icon: Icons.directions_car_filled,
                onTap: () => context.goNamed(AppRoute.vehicles.name),
              ),
              const SizedBox(height: 16),
            ] else if (userRole == UserRole.manager) ...[
              const Text(
                'Manager Actions',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              _ActionCard(
                title: 'Team Vehicles',
                description: 'Review fuel and maintenance for teams.',
                icon: Icons.group,
                onTap: () => context.goNamed(AppRoute.vehicles.name),
              ),
              const SizedBox(height: 12),
              _ActionCard(
                title: 'Add Vehicle',
                description: 'Register a new vehicle for the fleet.',
                icon: Icons.add_business,
                onTap: () => context.pushNamed(AppRoute.addVehicle.name),
              ),
              const SizedBox(height: 16),
            ] else ...[
              const Text(
                'Personal Actions',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              _ActionCard(
                title: 'My Vehicles',
                description: 'Track your own vehicles and history.',
                icon: Icons.directions_car,
                onTap: () => context.goNamed(AppRoute.vehicles.name),
              ),
              const SizedBox(height: 12),
              _ActionCard(
                title: 'Add Fuel or Maintenance',
                description: 'Log refuels and repairs by vehicle.',
                icon: Icons.build,
                onTap: () => context.goNamed(AppRoute.vehicles.name),
              ),
              const SizedBox(height: 16),
            ],

            // Recent transactions
            const Text(
              'Recent Vehicles',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            if (data.vehicles.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(32),
                  child: Text('No vehicles added yet'),
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: data.vehicles.take(5).length,
                itemBuilder: (context, index) {
                  final vehicle = data.vehicles[index];
                  return ListTile(
                    title: Text('${vehicle.make} ${vehicle.model}'),
                    subtitle: Text(vehicle.licensePlate),
                    trailing: const Icon(Icons.arrow_forward),
                    onTap: () {
                      // Navigate to vehicle details
                    },
                  );
                },
              ),
          ],
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) => Center(child: Text('Error: $error')),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExpenseBreakdown extends StatelessWidget {
  final double fuelExpenses;
  final double maintenanceExpenses;
  final double fuelPercentage;
  final double maintenancePercentage;

  const _ExpenseBreakdown({
    required this.fuelExpenses,
    required this.maintenanceExpenses,
    required this.fuelPercentage,
    required this.maintenancePercentage,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Expense Breakdown',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _ExpenseRow(
              label: 'Fuel',
              amount: fuelExpenses,
              percentage: fuelPercentage,
              color: Colors.orange,
            ),
            const SizedBox(height: 12),
            _ExpenseRow(
              label: 'Maintenance',
              amount: maintenanceExpenses,
              percentage: maintenancePercentage,
              color: Colors.red,
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final VoidCallback? onTap;

  const _ActionCard({
    required this.title,
    required this.description,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final card = Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, size: 32, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    if (onTap == null) {
      return card;
    }

    return InkWell(
      onTap: onTap,
      child: card,
    );
  }
}

class _ExpenseRow extends StatelessWidget {
  final String label;
  final double amount;
  final double percentage;
  final Color color;

  const _ExpenseRow({
    required this.label,
    required this.amount,
    required this.percentage,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label),
            Text('\$${amount.toStringAsFixed(2)} (${percentage.toStringAsFixed(1)}%)'),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: percentage / 100,
          color: color,
        ),
      ],
    );
  }
}
