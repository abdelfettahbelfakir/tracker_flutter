class AppConstants {
  // App Info
  static const String appName = 'Fuel Tracker';
  static const String appVersion = '1.0.0';

  // Firestore Collections
  static const String vehiclesCollection = 'vehicles';
  static const String fuelEntriesCollection = 'fuel_entries';
  static const String maintenanceCollection = 'maintenance';
  static const String maintenanceCategoriesCollection = 'maintenance_categories';

  // Pagination
  static const int pageSize = 20;

  // Timeouts
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration cacheExpiration = Duration(hours: 24);

  // Default values
  static const double defaultFuelPrice = 0.0;
  static const double defaultConsumption = 0.0;

  static const List<Map<String, String>> demoAccounts = [
    {
      'role': 'Admin',
      'email': 'admin@tracker.com',
      'password': 'Admin@123',
    },
    {
      'role': 'Manager',
      'email': 'manager@tracker.com',
      'password': 'Manager@123',
    },
    {
      'role': 'User',
      'email': 'user@tracker.com',
      'password': 'User@123',
    },
  ];
}
