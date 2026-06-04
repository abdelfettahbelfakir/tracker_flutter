# Fuel Tracker SAAS Application

Une application Flutter de suivi de gazol et maintenance basée sur l'architecture DDDA avec Firebase et RiverPod.

## 🏗️ Architecture

L'application utilise une architecture Domain-Driven Design (DDDA) organisée comme suit:

```
lib/
├── core/              # Utilitaires et configuration
│   ├── config/        # Configuration Firebase
│   ├── constants/     # Constantes de l'app
│   ├── error/         # Classes d'erreur
│   └── utils/         # Loggers, validators
├── config/            # Configuration GoRouter
├── features/          # Fonctionnalités principales
│   ├── auth/          # Authentification
│   ├── vehicles/      # Gestion des véhicules
│   ├── fuel_entries/  # Entrées de carburant
│   ├── maintenance/   # Maintenance
│   └── dashboard/     # Tableau de bord
├── shared/            # Composants et providers partagés
│   ├── providers/     # Providers RiverPod
│   └── widgets/       # Widgets réutilisables
└── main.dart
```

## 🛠️ Stack Technologique

- **Framework**: Flutter 3.x
- **State Management**: RiverPod 2.x
- **Backend**: Firebase (Authentication + Firestore)
- **Routing**: GoRouter
- **HTTP Client**: Dio
- **Utilitaires**: uuid, intl

## 🚀 Configuration et Installation

### 1. Prérequis

- Flutter SDK 3.11.5+
- Dart SDK 3.11.5+
- Firebase Project
- Android/iOS development setup

### 2. Installation des dépendances

```bash
cd tracker_flutter
flutter pub get
```

### 3. Configuration Firebase

#### a. Créer un projet Firebase

1. Aller sur [Firebase Console](https://console.firebase.google.com)
2. Créer un nouveau projet
3. Activer Authentication (Email/Password)
4. Activer Firestore Database
5. Configurer les règles de sécurité Firestore

#### b. Configuration par plateforme

**Android:**
```bash
flutterfire configure --project=your-firebase-project
```

**iOS/MacOS/Windows/Web:**
```bash
flutterfire configure --project=your-firebase-project
```

#### c. Mettre à jour firebase_options.dart

Remplacer les valeurs de configuration dans `lib/core/config/firebase_options.dart` avec vos clés Firebase.

### 4. Règles de sécurité Firestore

```firestore
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth.uid == userId;
      
      match /vehicles/{vehicleId} {
        allow read, write: if request.auth.uid == userId;
      }
      
      match /fuel_entries/{fuelEntryId} {
        allow read, write: if request.auth.uid == userId;
      }
      
      match /maintenance/{maintenanceId} {
        allow read, write: if request.auth.uid == userId;
      }
      
      match /maintenance_categories/{categoryId} {
        allow read, write: if request.auth.uid == userId;
      }
    }
  }
}
```

## 📱 Fonctionnalités

### 1. Authentification
- ✅ Sign Up avec email/password
- ✅ Login avec email/password
- ✅ Sign Out
- ✅ Gestion de l'état d'authentification

### 2. Gestion des Véhicules
- ✅ Ajouter un véhicule
- ✅ Lister les véhicules
- ✅ Modifier les détails du véhicule
- ✅ Supprimer un véhicule

### 3. Entrées de Carburant
- ⚒️ Enregistrer un plein de carburant
- ⚒️ Historique des pleins par véhicule
- ⚒️ Consommation par mois (litres/montant)
- ⚒️ Filtrage par date

### 4. Maintenance
- ⚒️ Enregistrer une opération de maintenance
- ⚒️ Historique de maintenance par véhicule
- ⚒️ Catégories de maintenance
- ⚒️ Filtrage par date et catégorie

### 5. Dashboard
- ✅ Dépenses du mois avec répartition (70% gazol, 30% maintenance)
- ✅ Nombre de véhicules
- ✅ Résumé des dépenses récentes
- ⚒️ Statistiques détaillées par véhicule

## 🔄 Flux de Données

### Authentification
1. User se connecte → Firebase Auth → User store in Firestore
2. Riverpod watch `authStateProvider` pour tracking
3. GoRouter redirect vers Dashboard si authentifié

### Ajout de Véhicule
1. User remplit le formulaire
2. Creation Vehicle entity
3. Save via `VehicleRepository` → Firestore
4. Update via Riverpod `vehiclesProvider`
5. UI refresh automatiquement

### Enregistrement Carburant
1. User sélectionne vehicle
2. Remplit les détails du plein
3. Creation FuelEntry entity
4. Save via `FuelEntryRepository` → Firestore
5. Statistiques recalculées automatiquement

## 📊 Structure de Base Firestore

```
users/
├── {userId}/
│   ├── id: string
│   ├── email: string
│   ├── displayName: string
│   ├── createdAt: timestamp
│   ├── updatedAt: timestamp
│   ├── vehicles/{vehicleId}/
│   │   ├── id: string
│   │   ├── make: string
│   │   ├── model: string
│   │   ├── licensePlate: string
│   │   └── ...
│   ├── fuel_entries/{fuelEntryId}/
│   │   ├── id: string
│   │   ├── vehicleId: string
│   │   ├── liters: number
│   │   ├── totalAmount: number
│   │   ├── date: timestamp
│   │   └── ...
│   ├── maintenance/{maintenanceId}/
│   │   ├── id: string
│   │   ├── vehicleId: string
│   │   ├── categoryId: string
│   │   ├── cost: number
│   │   ├── date: timestamp
│   │   └── ...
│   └── maintenance_categories/{categoryId}/
│       ├── id: string
│       ├── name: string
│       └── ...
```

## 🧪 Tests

```bash
# Unit tests
flutter test

# Integration tests
flutter test integration_test
```

## 📝 Conventions de Code

- **Nommage**: camelCase pour les variables/fonctions, PascalCase pour les classes
- **Fichiers**: snake_case
- **Commentaires**: Français et détaillés
- **Validation**: Utiliser la classe `Validators`
- **Logging**: Utiliser la classe `Logger`

## 🐛 Dépannage

### Firebase not initialized
- Vérifier que `FirebaseConfig.initialize()` est appelé dans `main()`
- Vérifier la configuration dans `firebase_options.dart`

### Erreurs Firestore
- Vérifier les règles de sécurité
- Vérifier la structure des collections
- Consulter les logs avec `Logger.error()`

## 🚧 Prochaines Étapes

1. ⚒️ Compléter les screens Fuel Entries et Maintenance
2. ⚒️ Ajouter les statistiques détaillées
3. ⚒️ Implémenter les graphiques
4. ⚒️ Ajouter export PDF/Excel
5. ⚒️ Notifications push
6. ⚒️ Synchronisation offline

## 📄 Licence

Propriétaire

## 📧 Support

Pour toute question ou problème, contacter le support technique.
