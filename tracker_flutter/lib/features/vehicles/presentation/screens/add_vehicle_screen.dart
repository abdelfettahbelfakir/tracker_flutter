import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../../shared/providers/providers.dart';
import '../../../../shared/widgets/custom_widgets.dart';
import '../../domain/entities/vehicle.dart';
import '../../../../core/utils/validators.dart';

class AddVehicleScreen extends ConsumerStatefulWidget {
  const AddVehicleScreen({super.key});

  @override
  ConsumerState<AddVehicleScreen> createState() => _AddVehicleScreenState();
}

class _AddVehicleScreenState extends ConsumerState<AddVehicleScreen> {
  final _formKey = GlobalKey<FormState>();
  final _makeController = TextEditingController();
  final _modelController = TextEditingController();
  final _licensePlateController = TextEditingController();
  final _registrationNumberController = TextEditingController();
  final _yearController = TextEditingController();
  final _odometerController = TextEditingController();
  final _tankCapacityController = TextEditingController();

  String _selectedFuelType = 'Diesel';
  bool _isLoading = false;

  @override
  void dispose() {
    _makeController.dispose();
    _modelController.dispose();
    _licensePlateController.dispose();
    _registrationNumberController.dispose();
    _yearController.dispose();
    _odometerController.dispose();
    _tankCapacityController.dispose();
    super.dispose();
  }

  void _handleAddVehicle() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      try {
        final authRepository = ref.read(authRepositoryProvider);
        final currentUser = await authRepository.getCurrentUser();

        if (currentUser == null) {
          throw Exception('User not authenticated');
        }

        final vehicle = Vehicle(
          id: const Uuid().v4(),
          userId: currentUser.id,
          make: _makeController.text.trim(),
          model: _modelController.text.trim(),
          licensePlate: _licensePlateController.text.trim(),
          registrationNumber: _registrationNumberController.text.trim(),
          year: int.parse(_yearController.text),
          odometer: double.parse(_odometerController.text),
          fuelType: _selectedFuelType,
          tankCapacity: double.parse(_tankCapacityController.text),
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        final vehicleRepository = ref.read(vehicleRepositoryProvider);
        await vehicleRepository.addVehicle(vehicle);

        if (mounted) {
          SuccessSnackbar.show(context, 'Vehicle added successfully');
          Navigator.pop(context);
        }
      } catch (e) {
        if (mounted) {
          showDialog(
            context: context,
            builder: (context) => ErrorDialog(
              title: 'Error',
              message: e.toString(),
            ),
          );
        }
      } finally {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Vehicle'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              AppTextFormField(
                labelText: 'Make',
                hintText: 'e.g., Toyota',
                controller: _makeController,
                validator: Validators.validateVehicleName,
              ),
              const SizedBox(height: 16),
              AppTextFormField(
                labelText: 'Model',
                hintText: 'e.g., Hiace',
                controller: _modelController,
                validator: Validators.validateVehicleName,
              ),
              const SizedBox(height: 16),
              AppTextFormField(
                labelText: 'License Plate',
                controller: _licensePlateController,
                validator: Validators.validateVehicleName,
              ),
              const SizedBox(height: 16),
              AppTextFormField(
                labelText: 'Registration Number',
                controller: _registrationNumberController,
                validator: Validators.validateVehicleName,
              ),
              const SizedBox(height: 16),
              AppTextFormField(
                labelText: 'Year',
                hintText: '2023',
                controller: _yearController,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Year is required';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _selectedFuelType,
                decoration: InputDecoration(
                  labelText: 'Fuel Type',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                items: ['Diesel', 'Gasoline', 'Hybrid', 'Electric']
                    .map((type) => DropdownMenuItem(
                          value: type,
                          child: Text(type),
                        ))
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _selectedFuelType = value;
                    });
                  }
                },
              ),
              const SizedBox(height: 16),
              AppTextFormField(
                labelText: 'Odometer (km)',
                hintText: '0',
                controller: _odometerController,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Odometer is required';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              AppTextFormField(
                labelText: 'Tank Capacity (liters)',
                controller: _tankCapacityController,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Tank capacity is required';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              PrimaryButton(
                label: 'Add Vehicle',
                isLoading: _isLoading,
                onPressed: _handleAddVehicle,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
