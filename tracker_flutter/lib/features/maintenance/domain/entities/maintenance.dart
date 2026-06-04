enum MaintenanceStatus { pending, completed, cancelled }

class MaintenanceCategory {
  final String id;
  final String userId;
  final String name;
  final String description;
  final DateTime createdAt;

  MaintenanceCategory({
    required this.id,
    required this.userId,
    required this.name,
    required this.description,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'name': name,
      'description': description,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory MaintenanceCategory.fromMap(Map<String, dynamic> map) {
    return MaintenanceCategory(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      createdAt: DateTime.parse(map['createdAt'] ?? DateTime.now().toIso8601String()),
    );
  }
}

class Maintenance {
  final String id;
  final String userId;
  final String vehicleId;
  final String categoryId;
  final String description;
  final double cost;
  final int odometer;
  final DateTime date;
  final MaintenanceStatus status;
  final String notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  Maintenance({
    required this.id,
    required this.userId,
    required this.vehicleId,
    required this.categoryId,
    required this.description,
    required this.cost,
    required this.odometer,
    required this.date,
    required this.status,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  Maintenance copyWith({
    String? id,
    String? userId,
    String? vehicleId,
    String? categoryId,
    String? description,
    double? cost,
    int? odometer,
    DateTime? date,
    MaintenanceStatus? status,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Maintenance(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      vehicleId: vehicleId ?? this.vehicleId,
      categoryId: categoryId ?? this.categoryId,
      description: description ?? this.description,
      cost: cost ?? this.cost,
      odometer: odometer ?? this.odometer,
      date: date ?? this.date,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'vehicleId': vehicleId,
      'categoryId': categoryId,
      'description': description,
      'cost': cost,
      'odometer': odometer,
      'date': date.toIso8601String(),
      'status': status.toString().split('.').last,
      'notes': notes,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory Maintenance.fromMap(Map<String, dynamic> map) {
    return Maintenance(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      vehicleId: map['vehicleId'] ?? '',
      categoryId: map['categoryId'] ?? '',
      description: map['description'] ?? '',
      cost: (map['cost'] ?? 0).toDouble(),
      odometer: map['odometer'] ?? 0,
      date: DateTime.parse(map['date'] ?? DateTime.now().toIso8601String()),
      status: MaintenanceStatus.values.firstWhere(
        (e) => e.toString().split('.').last == map['status'],
        orElse: () => MaintenanceStatus.pending,
      ),
      notes: map['notes'] ?? '',
      createdAt: DateTime.parse(map['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(map['updatedAt'] ?? DateTime.now().toIso8601String()),
    );
  }
}
