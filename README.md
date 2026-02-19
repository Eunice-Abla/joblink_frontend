# JobLink Frontend 🚀

JobLink est une application mobile moderne de mise en relation entre recruteurs et candidats, développée avec **Flutter**. L'application offre une expérience fluide pour la recherche d'emploi et la gestion de carrière.

## ✨ Fonctionnalités

- **Authentification Sécurisée** : Connexion et inscription gérées par Firebase Auth.
- **Profil Utilisateur Dynamique** : Gestion complète du profil (expériences, formations, compétences, CV).
- **Recherche d'Offres** : Consultation d'offres d'emploi avec scoring de correspondance (match percentage).
- **Candidatures** : Suivi des candidatures et gestion des favoris.
- **Mode Hybride** : Intégration avec un backend Spring Boot et fallback sur données simulées (Mock Data) pour le développement.

## 🛠️ Stack Technique

- **Frontend** : [Flutter](https://flutter.dev/) (Dart)
- **Gestion d'État** : [Provider](https://pub.dev/packages/provider)
- **Authentification** : [Firebase Authentication](https://firebase.google.com/docs/auth)
- **Stockage Local** : [Shared Preferences](https://pub.dev/packages/shared_preferences)
- **Réseau** : HTTP (via `ApiService`)

## 📂 Structure du Projet

```text
lib/
├── data/        # Données fictives pour le test (Mock Data)
├── models/      # Modèles de données (User, Offer, Application)
├── pages/       # Écrans de l'application (Auth, Home, Profil, etc.)
├── providers/   # Logique métier et gestion d'état (Provider)
├── services/    # Services API et utilitaires
└── main.dart    # Point d'entrée de l'application
```

## 🚀 Installation et Lancement

1. **Prérequis** :
   - Flutter SDK (dernière version stable)
   - Un émulateur Android/iOS ou un appareil physique.

2. **Configuration Firebase** :
   - Ajoutez vos fichiers `google-services.json` (Android) et `GoogleService-Info.plist` (iOS) dans les répertoires appropriés.

3. **Dépendances** :
   ```bash
   flutter pub get
   ```

4. **Lancement** :
   ```bash
   flutter run
   ```

## 🤝 Contribution

Ce projet a été réalisé dans le cadre du module Flutter (Semestre 5). Les contributions pour améliorer l'UI ou ajouter des fonctionnalités backend sont les bienvenues !

---
Développé avec Flutter.
