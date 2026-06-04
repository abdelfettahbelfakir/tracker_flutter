# 📱 Fuel Tracker SAAS - Documentation Complète

## 🎯 Objectif du Projet

Application mobile Flutter de suivi de gazol et maintenance basée sur une architecture DDDA (Domain-Driven Design Architecture) utilisant:
- **Frontend**: Flutter avec RiverPod pour la gestion d'état
- **Backend**: Firebase (Authentication + Firestore)
- **Navigation**: GoRouter
- **HTTP**: Dio (pour futures intégrations API)

## 📋 État du Projet

### ✅ Complété
- Architecture DDDA mise en place
- Dépendances configurées (Firebase, RiverPod, GoRouter, Dio)
- Entités de domaine créées (Vehicle, FuelEntry, Maintenance, User)
- Repositories abstraits définis
- Implémentations Firebase des repositories
- Providers RiverPod configurés
- Screens d'authentification (Login/Register)
- Screen Dashboard de base
- Screens placeholders pour Vehicles, Fuel Entries, Maintenance
- Système de widgets réutilisables
- Validators et Logger utilitaires
- Firestore structure planifiée
- GoRouter configuré

### ⚒️ À Compléter
1. **Ajout de Véhicules**
   - Implémentation complète de AddVehicleScreen
   - Validation des formulaires
   - Enregistrement dans Firestore

2. **Entrées de Carburant**
   - FuelEntriesScreen avec liste + filtrage
   - AddFuelEntryScreen complet
   - Statistiques de consommation

3. **Maintenance**
   - MaintenanceScreen avec historique
   - AddMaintenanceScreen + gestion catégories
   - Filtrage par date et type

4. **Dashboard Avancé**
   - Graphiques (Pie charts, Line charts)
   - Statistiques détaillées
   - Export données

5. **Authentification Complète**
   - GoRouter redirect conditionnel
   - Gestion de session
   - Logout

## 🔧 Installation & Configuration

### Prérequis
```bash
Flutter 3.11.5+
Dart 3.11.5+
Firebase CLI
Android Studio / Xcode (selon la plateforme)
```

### 1. Cloner et installer
```bash
cd tracker_flutter
flutter pub get
```

### 2. Configuration Firebase

#### Créer un projet Firebase
1. Aller sur [console.firebase.google.com](https://console.firebase.google.com)
2. Créer nouveau projet "Fuel Tracker"
3. Enregistrer les apps (Android, iOS, Web)
4. Activer Email/Password Authentication
5. Créer database Firestore
6. Télécharger config files

#### Configurer FlutterFire
```bash
flutter pub global activate flutterfire_cli
flutterfire configure --project=fuel-tracker-xxxxx
```

#### Mettre à jour firebase_options.dart
```dart
// Remplacer les valeurs YOUR_* par les vraies clés de Firebase
```

### 3. Règles Firestore
```firestore
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth.uid == userId;
      
      match /{document=**} {
        allow read, write: if request.auth.uid == userId;
      }
    }
  }
}
```

## 🏗️ Architecture du Code

### Organisation des dossiers
```
lib/
├── core/
│   ├── config/                 # Firebase config
│   ├── constants/              # Constantes
│   ├── error/                  # Classes d'erreur
│   └── utils/                  # Helpers (Logger, Validators)
├── config/
│   └── router/                 # GoRouter configuration
├── features/                   # Domaines d'affaires
│   ├── auth/
│   │   ├── data/               # Datasources
│   │   ├── domain/             # Entities & Repositories
│   │   └── presentation/       # UI (Screens)
│   ├── vehicles/
│   ├── fuel_entries/
│   ├── maintenance/
│   └── dashboard/
├── shared/
│   ├── providers/              # Providers RiverPod
│   └── widgets/                # Composants réutilisables
└── main.dart
```

### Flux DDDA

#### 1. **Domain Layer** (Règles métier)
- Entities: `Vehicle`, `FuelEntry`, `Maintenance`
- Repositories abstraits définissent les contrats

#### 2. **Data Layer** (Accès aux données)
- FirebaseXxxRepository implémentent les repositories
- Communication avec Firestore

#### 3. **Presentation Layer** (Interface utilisateur)
- Screens affichent les données
- Providers RiverPod gèrent l'état
- Widgets réutilisables

## 💾 Structure Firestore

```
users/
├── {userId}/
│   ├── id: string
│   ├── email: string
│   ├── displayName: string
│   ├── createdAt: timestamp
│   └── updatedAt: timestamp
│
├── vehicles/{vehicleId}/
│   ├── id, userId, make, model, licensePlate
│   ├── registrationNumber, year, odometer
│   ├── fuelType, tankCapacity
│   └── createdAt, updatedAt
│
├── fuel_entries/{fuelEntryId}/
│   ├── id, userId, vehicleId
│   ├── liters, unitPrice, totalAmount
│   ├── odometer, date, notes
│   └── createdAt, updatedAt
│
├── maintenance/{maintenanceId}/
│   ├── id, userId, vehicleId, categoryId
│   ├── description, cost, odometer
│   ├── date, status, notes
│   └── createdAt, updatedAt
│
└── maintenance_categories/{categoryId}/
    ├── id, userId, name, description
    └── createdAt
```

## 🚀 Fonctionnalités à Implémenter

### Phase 1: MVP (Actuel)
- [x] Authentification
- [x] Gestion véhicules (backend)
- [ ] Gestion véhicules (UI complet)
- [ ] Entrées carburant
- [ ] Maintenance
- [x] Dashboard basique

### Phase 2: Analytics
- [ ] Graphiques de dépenses
- [ ] Consommation par mois
- [ ] Prédictions d'entretien
- [ ] Rappels de maintenance

### Phase 3: Premium
- [ ] Export PDF/Excel
- [ ] Partage de données famille
- [ ] Synchronisation multi-appareils
- [ ] Mode hors ligne

## 🧪 Exemple d'implémentation: Ajouter Véhicule

### 1. Créer le formulaire (AddVehicleScreen)
```dart
class AddVehicleScreen extends ConsumerStatefulWidget {
  @override
  Widget build(context, ref) {
    // Récupérer les repositories via ref.watch()
    // Valider les données
    // Sauvegarder via vehicleRepository.addVehicle()
    // Afficher le résultat
  }
}
```

### 2. Providers Riverpod
```dart
// Automatiquement créé dans features_providers.dart
final vehiclesProvider = StreamProvider.family...
```

### 3. UI affichage
```dart
final vehicles = ref.watch(vehiclesProvider(userId));
vehicles.when(
  data: (list) => ListView(...),
  loading: () => Loading(),
  error: (err, st) => Error()
)
```

## 🔐 Sécurité

1. **Firebase Rules** - Chaque user ne peut accéder que ses données
2. **Validation Client** - `Validators` classe
3. **Validation Serveur** - Firestore rules
4. **Pas de secrets côté client** - Config via FlutterFire

## 📊 Providers RiverPod Clés

```dart
// Auth
authStateProvider            // Écoute l'état d'auth
currentUserProvider         // User courant
authLoadingProvider         // Loading state

// Véhicules
vehiclesProvider(userId)    // Liste des véhicules
vehicleProvider(vehicleId)  // Véhicule spécifique

// Carburant
fuelEntriesProvider(vehicleId)           // Historique
fuelEntriesByMonthProvider((id, month))  // Par mois
totalFuelCostProvider((id, start, end))  // Coûts totaux

// Dashboard
dashboardDataProvider(userId)  // Données dashboard
```

## ⚡ Performance

1. **Pagination** - Utiliser `.limit()` sur Firestore
2. **Caching** - RiverPod cache automatiquement
3. **Indexing** - Ajouter index Firestore si slow
4. **Queries** - Minimiser les reads Firestore

## 🐛 Dépannage

### Import errors
- Vérifier les chemins relatifs
- Vérifier que les fichiers existent
- Voir `flutter analyze`

### Firebase errors
- Vérifier firebase_options.dart
- Vérifier les Firestore rules
- Voir logs Firebase Console

### RiverPod errors
- Vérifier que ref.watch() est utilisé dans build()
- Providers doivent être finals
- Invalider avec ref.refresh()

## 📚 Ressources

- [Flutter Docs](https://flutter.dev)
- [RiverPod Docs](https://riverpod.dev)
- [Firebase Docs](https://firebase.google.com/docs)
- [GoRouter Docs](https://pub.dev/packages/go_router)
- [Firestore Best Practices](https://firebase.google.com/docs/firestore/best-practices)

## 🎓 Prochaines étapes recommandées

1. **Compléter Vehicles** - Ajouter/modifier/supprimer
2. **Implémenter Carburant** - Ajout et visualisation
3. **Maintenance** - Catégories et historique
4. **Statistiques** - Graphiques et analytics
5. **Tests** - Unit et Widget tests
6. **Deployment** - Google Play & App Store

## 📞 Support

Pour des questions sur l'architecture DDDA ou RiverPod:
- Consulter les commentaires dans le code
- Lire SETUP.md pour la configuration
- Voir TODO.md pour les tâches restantes

---

**Version**: 1.0.0  
**Dernière mise à jour**: 2026-06-04  
**Architecture**: DDDA avec Flutter + RiverPod + Firebase
