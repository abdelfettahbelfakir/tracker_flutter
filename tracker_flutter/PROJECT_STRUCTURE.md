# 📁 Fuel Tracker - Structure Complète du Projet

```
tracker_flutter/
│
├── 📄 pubspec.yaml                           # Dépendances Flutter
├── 📄 pubspec.lock                           # Versions verrouillées
├── 📄 analysis_options.yaml                  # Linter rules
│
├── 📖 README.md                              # Overview du projet
├── 📖 SETUP.md                               # Configuration initiale
├── 📖 DEVELOPMENT.md                         # Guide développement
├── 📖 QUICKSTART.md                          # Démarrage rapide
├── 📖 DELIVERY.md                            # Livraison finale
├── 📖 TODO.md                                # Tâches à faire
│
├── 📱 lib/
│   │
│   ├── ⚙️ core/                              # Couche fondamentale
│   │   ├── config/
│   │   │   ├── firebase_config.dart          # Firebase initialisation
│   │   │   └── firebase_options.dart         # Configuration Firebase
│   │   ├── constants/
│   │   │   └── app_constants.dart            # Constantes globales
│   │   ├── error/
│   │   │   └── failure.dart                  # Gestion d'erreurs
│   │   └── utils/
│   │       ├── logger.dart                   # Système de logging
│   │       └── validators.dart               # Validations
│   │
│   ├── 🔧 config/
│   │   └── router/
│   │       └── app_router.dart               # Configuration GoRouter
│   │
│   ├── 🎯 features/                          # Domaines métier
│   │   │
│   │   ├── 🔐 auth/                          # Authentification
│   │   │   ├── data/
│   │   │   │   └── datasources/
│   │   │   │       └── firebase_auth_repository.dart
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   └── user.dart
│   │   │   │   └── repositories/
│   │   │   │       └── auth_repository.dart
│   │   │   └── presentation/
│   │   │       └── screens/
│   │   │           ├── login_screen.dart
│   │   │           └── register_screen.dart
│   │   │
│   │   ├── 🚗 vehicles/                      # Gestion véhicules
│   │   │   ├── data/
│   │   │   │   └── datasources/
│   │   │   │       └── firebase_vehicle_repository.dart
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   └── vehicle.dart
│   │   │   │   └── repositories/
│   │   │   │       └── vehicle_repository.dart
│   │   │   └── presentation/
│   │   │       └── screens/
│   │   │           ├── vehicles_list_screen.dart
│   │   │           └── add_vehicle_screen.dart
│   │   │
│   │   ├── ⛽ fuel_entries/                  # Entrées carburant
│   │   │   ├── data/
│   │   │   │   └── datasources/
│   │   │   │       └── firebase_fuel_entry_repository.dart
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   └── fuel_entry.dart
│   │   │   │   └── repositories/
│   │   │   │       └── fuel_entry_repository.dart
│   │   │   └── presentation/
│   │   │       └── screens/
│   │   │           ├── fuel_entries_screen.dart
│   │   │           └── add_fuel_entry_screen.dart
│   │   │
│   │   ├── 🔧 maintenance/                   # Maintenance
│   │   │   ├── data/
│   │   │   │   └── datasources/
│   │   │   │       └── firebase_maintenance_repository.dart
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   └── maintenance.dart
│   │   │   │   └── repositories/
│   │   │   │       └── maintenance_repository.dart
│   │   │   └── presentation/
│   │   │       └── screens/
│   │   │           ├── maintenance_screen.dart
│   │   │           └── add_maintenance_screen.dart
│   │   │
│   │   └── 📊 dashboard/                     # Tableau de bord
│   │       ├── data/
│   │       ├── domain/
│   │       └── presentation/
│   │           └── screens/
│   │               └── dashboard_screen.dart
│   │
│   ├── 🎨 shared/                            # Code partagé
│   │   ├── providers/
│   │   │   ├── providers.dart                # Providers globaux
│   │   │   └── features_providers.dart       # Providers features
│   │   └── widgets/
│   │       └── custom_widgets.dart           # Composants réutilisables
│   │
│   └── 🎬 main.dart                          # Point d'entrée app
│
├── 📱 android/                               # Configuration Android
│   ├── app/
│   │   └── build.gradle.kts
│   ├── gradle.properties
│   └── settings.gradle.kts
│
├── 🍎 ios/                                   # Configuration iOS
│   ├── Runner/
│   └── Runner.xcworkspace
│
├── 🐧 linux/                                 # Configuration Linux
├── 🍎 macos/                                 # Configuration macOS
├── 💻 windows/                               # Configuration Windows
├── 🌐 web/                                   # Configuration Web
│
└── 🧪 test/                                  # Tests (à développer)
    └── widget_test.dart
```

## 📊 Vue d'ensemble par couche

### Core Layer (lib/core/)
**Responsabilité**: Utilitaires et configuration globale

```
core/
├── config/
│   ├── firebase_config.dart      → Initialise Firebase
│   └── firebase_options.dart     → Credentials Firebase
├── constants/
│   └── app_constants.dart        → Constantes globales
├── error/
│   └── failure.dart              → Exception handling
└── utils/
    ├── logger.dart               → Logging système
    └── validators.dart           → Validation données
```

**Utilisé par**: Tous les autres layers

### Domain Layer (lib/features/*/domain/)
**Responsabilité**: Logique métier et contrats

```
domain/
├── entities/
│   └── *.dart                    → Modèles de données
└── repositories/
    └── *_repository.dart         → Interfaces abstraites
```

**Dépendances**: Core seulement
**Utilisé par**: Data layer + Presentation layer

### Data Layer (lib/features/*/data/)
**Responsabilité**: Accès et manipulation des données

```
data/
└── datasources/
    └── firebase_*_repository.dart → Implémentations Firebase
```

**Dépendances**: Domain + Core + Firebase
**Utilisé par**: Presentation layer (via providers)

### Presentation Layer (lib/features/*/presentation/)
**Responsabilité**: Interface utilisateur

```
presentation/
└── screens/
    └── *.dart                    → Screens Flutter
```

**Dépendances**: Shared + Core
**Utilisé par**: GoRouter

### Shared Layer (lib/shared/)
**Responsabilité**: Code réutilisable entre features

```
shared/
├── providers/
│   ├── providers.dart            → Firebase + Repository providers
│   └── features_providers.dart   → Feature-specific providers
└── widgets/
    └── custom_widgets.dart       → Composants réutilisables
```

**Dépendances**: Data layer
**Utilisé par**: Tous les screens

## 🔄 Flux de données

### Authentification
```
LoginScreen (Presentation)
    ↓
ref.watch(authRepositoryProvider) (Shared/Providers)
    ↓
FirebaseAuthRepository (Data)
    ↓
FirebaseAuth + Firestore (External)
    ↓
User entity (Domain)
    ↓
UI update
```

### Affichage des données
```
VehiclesListScreen (Presentation)
    ↓
ref.watch(vehiclesProvider(userId)) (Shared/Providers)
    ↓
FirebaseVehicleRepository.watchVehicles() (Data)
    ↓
Firestore Collection Stream (External)
    ↓
List<Vehicle> (Domain)
    ↓
UI rendered
```

## 🧩 Dépendances entre modules

```
┌─────────────────────────────┐
│   Presentation (Screens)    │ ← Affiche à l'utilisateur
├─────────────────────────────┤
│   Shared (Providers/Widgets)│ ← Gère l'état + UI commune
├─────────────────────────────┤
│   Data (Firebase)           │ ← Récupère/sauvegarde données
├─────────────────────────────┤
│   Domain (Entities/Repos)   │ ← Définit contrats métier
├─────────────────────────────┤
│   Core (Utils/Config)       │ ← Base fondamentale
└─────────────────────────────┘
         Firebase
```

## 📈 Scalabilité

### Ajouter une nouvelle feature
1. Créer `lib/features/[name]/`
2. Ajouter Domain layer (entities + repository interface)
3. Ajouter Data layer (Firebase implementation)
4. Ajouter Presentation layer (screens)
5. Ajouter providers dans `shared/providers/`

### Ajouter un nouvel écran
1. Créer `lib/features/[feature]/presentation/screens/[screen].dart`
2. Ajouter route dans `lib/config/router/app_router.dart`
3. Ajouter providers si nécessaire

### Ajouter un composant réutilisable
1. Ajouter dans `lib/shared/widgets/custom_widgets.dart`
2. Exporter et utiliser dans les screens

## 🔍 Imports Guidelines

**Core layer:**
```dart
import 'package:flutter/material.dart';
import '../core/config/firebase_config.dart';
```

**Domain layer:**
```dart
import '../domain/entities/vehicle.dart';
import '../domain/repositories/vehicle_repository.dart';
```

**Data layer:**
```dart
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/vehicle.dart';
import '../../../../core/utils/logger.dart';
```

**Presentation layer:**
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/providers/providers.dart';
import '../../../core/utils/validators.dart';
```

## 📊 Statistiques du projet

| Métrique | Valeur |
|----------|--------|
| Fichiers Dart | 30+ |
| Lignes de code | ~3,500 |
| Packages externes | 8 |
| Features | 4 |
| Screens | 9 |
| Providers RiverPod | 15+ |
| Tests | À ajouter |

## 🎯 Principes DDDA Appliqués

✅ **Separation of Concerns** - Chaque couche a une responsabilité unique  
✅ **Dependency Inversion** - Dépendre des abstractions, pas des implémentations  
✅ **Type Safety** - Utilisation complète du système de type Dart  
✅ **Testability** - Facile d'écrire des tests unitaires  
✅ **Maintainability** - Code clair et organisé  
✅ **Scalability** - Facile d'ajouter des features

---

**Cette structure garantit un projet professionnel, maintenable et scalable.**
