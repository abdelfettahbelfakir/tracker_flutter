# TODO - Fuel Tracker Application

## Fonctionnalités à Compléter

### 1. Entrées de Carburant (FuelEntries)
- [ ] Compléter `FuelEntriesScreen`
  - [ ] Afficher la liste des entrées de carburant par véhicule
  - [ ] Ajouter filtrage par mois
  - [ ] Ajouter suppression d'entrée
- [ ] Compléter `AddFuelEntryScreen`
  - [ ] Formulaire pour ajouter une entrée
  - [ ] Validation des champs
  - [ ] Calcul automatique du coût total
  - [ ] Enregistrement dans Firestore

### 2. Maintenance
- [ ] Compléter `MaintenanceScreen`
  - [ ] Afficher l'historique de maintenance
  - [ ] Filtrer par date et catégorie
  - [ ] Supprimer les entrées
- [ ] Compléter `AddMaintenanceScreen`
  - [ ] Formulaire pour ajouter maintenance
  - [ ] Sélection de catégorie
  - [ ] Validation des champs
  - [ ] Enregistrement dans Firestore
- [ ] Créer `MaintenanceCategoriesScreen`
  - [ ] Ajouter/modifier/supprimer catégories

### 3. Dashboard - Statistiques Avancées
- [ ] Graphiques de dépenses
  - [ ] Pie chart répartition gazol/maintenance
  - [ ] Line chart dépenses par mois
  - [ ] Bar chart consommation par véhicule
- [ ] Détails consommation
  - [ ] Liters par mois par véhicule
  - [ ] Montant par mois par véhicule
  - [ ] Moyenne consommation

### 4. Navigation et Routing
- [ ] Implémenter GoRouter redirect pour auth
- [ ] Ajouter navigation complète entre screens
- [ ] Ajouter deep linking
- [ ] Breadcrumbs pour navigation

### 5. Gestion des Erreurs
- [ ] Ajouter try-catch à tous les services
- [ ] Afficher messages d'erreur clairs
- [ ] Ajouter retry logic
- [ ] Logging détaillé

### 6. Validation et Sécurité
- [ ] Valider tous les formulaires
- [ ] Ajouter rate limiting
- [ ] Chiffrer données sensibles
- [ ] Tester les règles Firestore

### 7. Tests
- [ ] Unit tests pour repositories
- [ ] Unit tests pour providers
- [ ] Widget tests pour screens
- [ ] Integration tests

### 8. UI/UX Améliorations
- [ ] Ajouter animations
- [ ] Améliorer layout responsive
- [ ] Ajouter dark mode
- [ ] Polish des couleurs et typographie

### 9. Performance
- [ ] Pagination pour les listes longues
- [ ] Caching des données
- [ ] Lazy loading des images
- [ ] Optimiser queries Firestore

### 10. Features Additionnelles
- [ ] Export PDF des rapports
- [ ] Export Excel des données
- [ ] Notifications push
- [ ] Synchronisation offline
- [ ] Rappels de maintenance
- [ ] Budgets et alertes

## Configuration à Compléter

- [ ] Configuration Firebase (API keys)
- [ ] Android keystore pour release
- [ ] iOS provisioning profiles
- [ ] Web deployment
- [ ] CI/CD avec GitHub Actions

## Notes

- Utiliser toujours les Providers Riverpod pour l'état
- Respecter DDDA architecture
- Ajouter logging pour chaque action
- Valider côté client ET serveur
- Commenter le code complexe
