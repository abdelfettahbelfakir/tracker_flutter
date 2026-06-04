class Validators {
  static bool isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(email);
  }

  static bool isValidPassword(String password) {
    return password.length >= 6;
  }

  static bool isValidVehicleName(String name) {
    return name.isNotEmpty && name.length >= 2;
  }

  static bool isValidFuelAmount(double amount) {
    return amount > 0;
  }

  static bool isValidPrice(double price) {
    return price >= 0;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    if (!isValidEmail(value)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (!isValidPassword(value)) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  static String? validateVehicleName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Vehicle name is required';
    }
    if (!isValidVehicleName(value)) {
      return 'Vehicle name must be at least 2 characters';
    }
    return null;
  }
}
