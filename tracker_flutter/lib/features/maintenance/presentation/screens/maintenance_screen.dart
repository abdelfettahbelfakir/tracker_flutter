import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../features/auth/domain/entities/user.dart';
import '../../../../shared/providers/features_providers.dart';
import '../../../../shared/providers/providers.dart';

class MaintenanceScreen extends ConsumerStatefulWidget {
  final String vehicleId;

  const MaintenanceScreen({
    required this.vehicleId,
    super.key,
  });

  @override
  ConsumerState<MaintenanceScreen> createState() => _MaintenanceScreenState();
}

class _MaintenanceScreenState extends ConsumerState<MaintenanceScreen> {
  DateTimeRange? _selectedRange;

  Future<void> _pickRange() async {
    final now = DateTime.now();
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(now.year - 2),
      lastDate: DateTime(now.year + 1),
      initialDateRange: _selectedRange ?? DateTimeRange(start: now.subtract(const Duration(days: 30)), end: now),
    );

    if (picked != null) {
      setState(() {
        _selectedRange = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    final maintenancesAsync = ref.watch(maintenancesProvider(widget.vehicleId));

    return authState.when(
      data: (user) {
        if (user == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Maintenance')),
            body: const Center(child: Text('Not authenticated')),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text('Maintenance'),
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        _selectedRange == null
                            ? 'Showing all maintenance records'
                            : 'From ${_formatDate(_selectedRange!.start)} to ${_formatDate(_selectedRange!.end)}',
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: _pickRange,
                      child: const Text('Filter'),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: maintenancesAsync.when(
                  data: (records) {
                    final filtered = _selectedRange == null
                        ? records
                        : records.where((maintenance) {
                            return maintenance.date.isAfter(_selectedRange!.start.subtract(const Duration(days: 1))) &&
                                maintenance.date.isBefore(_selectedRange!.end.add(const Duration(days: 1)));
                          }).toList();

                    if (filtered.isEmpty) {
                      return const Center(child: Text('No maintenance records found.'));
                    }

                    final totalCost = filtered.fold<double>(0, (sum, item) => sum + item.cost);

                    return Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text('Total maintenance cost'),
                                  Text('\$${totalCost.toStringAsFixed(2)}'),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: ListView.builder(
                            itemCount: filtered.length,
                            itemBuilder: (context, index) {
                              final maintenance = filtered[index];
                              return Card(
                                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                child: ListTile(
                                  title: Text(maintenance.description),
                                  subtitle: Text(
                                      '${maintenance.status.name.toUpperCase()} • ${_formatDate(maintenance.date)} • ${maintenance.categoryId}'),
                                  trailing: Text('\$${maintenance.cost.toStringAsFixed(2)}'),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    );
                  },
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (error, stackTrace) => Center(child: Text('Error: $error')),
                ),
              ),
            ],
          ),
          floatingActionButton: user.role.canAddMaintenance
              ? FloatingActionButton(
                  onPressed: () {
                    context.go('/maintenance/${widget.vehicleId}/add');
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
