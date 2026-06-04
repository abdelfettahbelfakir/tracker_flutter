import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../features/auth/domain/entities/user.dart';
import '../../../../shared/providers/features_providers.dart';
import '../../../../shared/providers/providers.dart';

class FuelEntriesScreen extends ConsumerWidget {
  final String vehicleId;

  const FuelEntriesScreen({
    required this.vehicleId,
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);
    final fuelEntriesAsync = ref.watch(fuelEntriesProvider(vehicleId));

    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1);
    final endOfMonth = DateTime(now.year, now.month + 1, 0, 23, 59, 59);
    final totalCostAsync = ref.watch(totalFuelCostProvider((vehicleId, startOfMonth, endOfMonth)));
    final totalLitersAsync = ref.watch(totalFuelLitersProvider((vehicleId, startOfMonth, endOfMonth)));

    return authState.when(
      data: (user) {
        if (user == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Fuel Entries')),
            body: const Center(child: Text('Not authenticated')),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text('Fuel Entries'),
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Monthly Fuel Summary',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _SummaryCard(
                            label: 'Total Cost',
                            valueAsync: totalCostAsync,
                            formatter: (value) => '\$${value.toStringAsFixed(2)}',
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _SummaryCard(
                            label: 'Liters',
                            valueAsync: totalLitersAsync,
                            formatter: (value) => '${value.toStringAsFixed(2)} L',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Expanded(
                child: fuelEntriesAsync.when(
                  data: (entries) {
                    if (entries.isEmpty) {
                      return const Center(child: Text('No fuel entries for this vehicle.'));
                    }

                    return ListView.builder(
                      itemCount: entries.length,
                      itemBuilder: (context, index) {
                        final entry = entries[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          child: ListTile(
                            title: Text('${entry.liters.toStringAsFixed(1)} L @ ${entry.unitPrice.toStringAsFixed(2)}'),
                            subtitle: Text('Date: ${_formatDate(entry.date)}\nOdometer: ${entry.odometer} km'),
                            trailing: Text('\$${entry.totalAmount.toStringAsFixed(2)}'),
                            isThreeLine: true,
                          ),
                        );
                      },
                    );
                  },
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (error, stackTrace) => Center(child: Text('Error: $error')),
                ),
              ),
            ],
          ),
          floatingActionButton: user.role.canAddFuelEntry
              ? FloatingActionButton(
                  onPressed: () {
                    context.go('/fuel-entries/$vehicleId/add');
                  },
                  child: const Icon(Icons.add),
                )
              : null,
        );
      },
      loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, stackTrace) => Scaffold(body: Center(child: Text('Error: $error'))),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }
}

class _SummaryCard extends StatelessWidget {
  final String label;
  final AsyncValue<double> valueAsync;
  final String Function(double) formatter;

  const _SummaryCard({
    required this.label,
    required this.valueAsync,
    required this.formatter,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: valueAsync.when(
          data: (value) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(color: Colors.grey)),
              const SizedBox(height: 8),
              Text(formatter(value), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ],
          ),
          loading: () => const SizedBox(height: 48, child: Center(child: CircularProgressIndicator())),
          error: (error, stackTrace) => Text('Error: $error'),
        ),
      ),
    );
  }
}
