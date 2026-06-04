class Vehicle {
  final String id;
  final String userId;
  final String make;
  final String model;
  final String licensePlate;
  final String registrationNumber;
  final int year;
  final double odometer;
  final String fuelType;
  final double tankCapacity;
  final DateTime createdAt;
  final DateTime updatedAt;

  Vehicle({
    required this.id,
    required this.userId,
    required this.make,
    required this.model,
    required this.licensePlate,
    required this.registrationNumber,
    required this.year,
    required this.odometer,
    required this.fuelType,
    required this.tankCapacity,
    required this.createdAt,
    required this.updatedAt,
  });

  Vehicle copyWith({
    String? id,
    String? userId,
    String? make,
    String? model,
    String? licensePlate,
    String? registrationNumber,
    int? year,
    double? odometer,
    String? fuelType,
    double? tankCapacity,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Vehicle(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      make: make ?? this.make,
      model: model ?? this.model,
      licensePlate: licensePlate ?? this.licensePlate,
      registrationNumber: registrationNumber ?? this.registrationNumber,
      year: year ?? this.year,
      odometer: odometer ?? this.odometer,
      fuelType: fuelType ?? this.fuelType,
      tankCapacity: tankCapacity ?? this.tankCapacity,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'make': make,
      'model': model,
      'licensePlate': licensePlate,
      'registrationNumber': registrationNumber,
      'year': year,
      'odometer': odometer,
      'fuelType': fuelType,
      'tankCapacity': tankCapacity,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory Vehicle.fromMap(Map<String, dynamic> map) {
    return Vehicle(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      make: map['make'] ?? '',
      model: map['model'] ?? '',
      licensePlate: map['licensePlate'] ?? '',
      registrationNumber: map['registrationNumber'] ?? '',
      year: map['year'] ?? 0,
      odometer: (map['odometer'] ?? 0).toDouble(),
      fuelType: map['fuelType'] ?? 'Diesel',
      tankCapacity: (map['tankCapacity'] ?? 0).toDouble(),
      createdAt: DateTime.parse(map['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(map['updatedAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  @override
  String toString() {
    return '$make $model ($year) - $licensePlate';
  }
}
