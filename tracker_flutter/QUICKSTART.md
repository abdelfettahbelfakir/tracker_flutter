# 🚀 Fuel Tracker - Quick Start Guide

## En 5 Minutes

### 1. Setup
```bash
cd tracker_flutter
flutter pub get
# Configurer Firebase (voir SETUP.md)
```

### 2. Lancer l'app
```bash
flutter run
```

### 3. Accès
- Screen d'accueil: `LoginScreen`
- Navigation: `GoRouter` (voir `app_router.dart`)

## 📂 Où ajouter du code

### Ajouter une nouvelle entité
1. `lib/features/[feature]/domain/entities/[entity].dart`
2. Ajouter toMap() et fromMap()

### Ajouter une nouvelle fonctionnalité
1. Créer dossier `lib/features/[new_feature]/`
2. Créer sous-dossiers: `domain/`, `data/`, `presentation/`
3. Ajouter repository abstract dans `domain/repositories/`
4. Implémenter Firebase dans `data/datasources/`
5. Créer screens dans `presentation/screens/`
6. Ajouter providers dans `lib/shared/providers/features_providers.dart`

### Exemple: Ajouter un formulaire
```dart
// 1. Créer le screen
class MyFormScreen extends ConsumerStatefulWidget {
  @override
  Widget build(context, ref) {
    // 2. Récupérer le repository
    final repo = ref.watch(myRepositoryProvider);
    
    // 3. Appeler la fonction
    try {
      await repo.create(data);
      // Succès
    } catch (e) {
      // Erreur
    }
  }
}

// 2. Utiliser les widgets partagés
AppTextFormField(
  labelText: 'Name',
  validator: Validators.validateVehicleName,
)

PrimaryButton(
  label: 'Save',
  onPressed: _handleSave,
)
```

## 🧹 Conventions

### Nommage
- Classes: `PascalCase` (Vehicle, FuelEntry)
- Fichiers: `snake_case` (vehicle.dart, fuel_entry.dart)
- Variables: `camelCase` (vehicleId, fuelAmount)
- Constants: `UPPER_SNAKE_CASE` (MAX_VEHICLES = 100)

### Imports
```dart
// 1. Dart imports
import 'dart:async';

// 2. Flutter imports
import 'package:flutter/material.dart';

// 3. Package imports
import 'package:firebase_core/firebase_core.dart';

// 4. Relative imports
import '../domain/entities/vehicle.dart';
```

### Logging
```dart
// Logger est un singleton - utiliser directement
Logger.info('Message informatif');
Logger.warning('Avertissement');
Logger.error('Erreur', stackTrace);
Logger.success('Succès');
```

### Validation
```dart
// Utiliser Validators pour valider
final error = Validators.validateEmail(email);
if (error != null) {
  print(error); // "Enter a valid email address"
}
```

## 🔄 Flux RiverPod

### Lire un provider
```dart
final data = ref.watch(vehiclesProvider(userId));
```

### Écouter les changements
```dart
ref.listen(vehiclesProvider(userId), (prev, next) {
  // Réagir au changement
});
```

### Invalider un provider (recharger)
```dart
ref.refresh(vehiclesProvider(userId));
```

### Créer un StateProvider
```dart
final selectedVehicleProvider = StateProvider<Vehicle?>((ref) {
  return null;
});

// Modifier l'état
ref.read(selectedVehicleProvider.notifier).state = vehicle;
```

## 🗂️ Structure des fichiers

```
feature/
├── data/
│   └── datasources/
│       └── firebase_[feature]_repository.dart  # Implémentation
├── domain/
│   ├── entities/
│   │   └── [entity].dart                       # Modèles
│   └── repositories/
│       └── [feature]_repository.dart            # Interface
└── presentation/
    ├── screens/
    │   ├── [feature]_screen.dart
    │   ├── add_[feature]_screen.dart
    │   └── [feature]_detail_screen.dart
    └── widgets/
        └── [custom_widgets].dart
```

## 🧪 Testing (Futur)

```bash
# Tests unitaires
flutter test

# Tests d'intégration
flutter test integration_test/

# Couverture
flutter test --coverage
```

## 🎨 UI Components

### Buttons
```dart
PrimaryButton(
  label: 'Save',
  isLoading: false,
  onPressed: () => _save(),
)

SecondaryButton(
  label: 'Cancel',
  onPressed: () => Navigator.pop(context),
)
```

### Form Fields
```dart
AppTextFormField(
  labelText: 'Email',
  keyboardType: TextInputType.emailAddress,
  validator: Validators.validateEmail,
  obscureText: false,
)
```

### Dialogs
```dart
showDialog(
  context: context,
  builder: (_) => ErrorDialog(
    title: 'Erreur',
    message: 'Une erreur est survenue',
  ),
);

SuccessSnackbar.show(context, 'Sauvegardé avec succès');
```

## 🔗 Navigation

### Goto page
```dart
context.go('/vehicles');
context.go('/fuel-entries/vehicle-123');
context.go('/maintenance/vehicle-123');
```

### Named route
```dart
context.goNamed(AppRoute.vehicles.name);
context.goNamed(AppRoute.addVehicle.name);
```

## 🐛 Debug

### Voir les logs
```bash
flutter logs
```

### Breakpoints
- F10: Step over
- F11: Step into
- F5: Continue

### Hot reload
```bash
r - Hot reload
R - Hot restart
q - Quit
```

## 📦 Dépendances principales

```yaml
flutter_riverpod: 2.5.0    # State management
firebase_core: 2.25.0       # Firebase init
firebase_auth: 4.19.0       # Authentication
cloud_firestore: 4.15.0     # Database
go_router: 14.0.0           # Navigation
dio: 5.4.0                  # HTTP client
uuid: 4.0.0                 # Unique IDs
intl: 0.19.0                # Internationalization
```

## 💡 Tips

1. **Hot Reload** - Ctrl+S recharge automatiquement
2. **RiverPod DevTools** - flutter pub add riverpod_generator
3. **Firestore Offline** - Activé par défaut
4. **Build Apk** - `flutter build apk --release`

## 🆘 Problèmes courants

### "URI doesn't exist"
→ Vérifier le chemin d'import relatif

### "Undefined identifier"
→ Ajouter l'import manquant

### "Firebase not initialized"
→ Vérifier FirebaseConfig.initialize() dans main.dart

### Gradle error
→ `flutter clean && flutter pub get`

---

**Questions?** Voir DEVELOPMENT.md ou SETUP.md
