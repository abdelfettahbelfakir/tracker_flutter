class FuelEntry {
  final String id;
  final String userId;
  final String vehicleId;
  final double liters;
  final double unitPrice;
  final double totalAmount;
  final int odometer;
  final DateTime date;
  final String notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  FuelEntry({
    required this.id,
    required this.userId,
    required this.vehicleId,
    required this.liters,
    required this.unitPrice,
    required this.totalAmount,
    required this.odometer,
    required this.date,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  FuelEntry copyWith({
    String? id,
    String? userId,
    String? vehicleId,
    double? liters,
    double? unitPrice,
    double? totalAmount,
    int? odometer,
    DateTime? date,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return FuelEntry(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      vehicleId: vehicleId ?? this.vehicleId,
      liters: liters ?? this.liters,
      unitPrice: unitPrice ?? this.unitPrice,
      totalAmount: totalAmount ?? this.totalAmount,
      odometer: odometer ?? this.odometer,
      date: date ?? this.date,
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
      'liters': liters,
      'unitPrice': unitPrice,
      'totalAmount': totalAmount,
      'odometer': odometer,
      'date': date.toIso8601String(),
      'notes': notes,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory FuelEntry.fromMap(Map<String, dynamic> map) {
    return FuelEntry(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      vehicleId: map['vehicleId'] ?? '',
      liters: (map['liters'] ?? 0).toDouble(),
      unitPrice: (map['unitPrice'] ?? 0).toDouble(),
      totalAmount: (map['totalAmount'] ?? 0).toDouble(),
      odometer: map['odometer'] ?? 0,
      date: DateTime.parse(map['date'] ?? DateTime.now().toIso8601String()),
      notes: map['notes'] ?? '',
      createdAt: DateTime.parse(map['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(map['updatedAt'] ?? DateTime.now().toIso8601String()),
    );
  }
}
