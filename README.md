# Atlas Géographique - Mohamed Yazid Hammadi

## 📱 Description

Atlas Géographique est une application mobile Flutter permettant de découvrir les pays du monde avec leurs informations détaillées. L'application offre une interface intuitive et moderne pour explorer les données géographiques de différents pays.

## ✨ Fonctionnalités

### Écran 1 : Page d'Accueil (WelcomePage)
- **AppBar** avec le titre "Atlas Géographique"
- **Image de bienvenue** illustrant un globe terrestre
- **Texte de bienvenue** : "Découvrez les pays du monde"
- **Bouton "Explorer"** avec animation pour naviguer vers la liste des pays
- **Animations** : Fade-in, scale et slide pour une expérience utilisateur fluide

### Écran 2 : Page Principale (CountriesPage)
- **AppBar** avec titre "Liste des Pays" et icône menu hamburger
- **Drawer (menu latéral)** contenant :
  - En-tête avec icône de l'application
  - Option "Accueil" (retour à la page d'accueil)
  - Option "À propos" (informations sur l'application)
  - Option "Quitter" (avec confirmation)
- **ListView** affichant 9 pays avec :
  - Drapeaux en miniature
  - Nom du pays
  - Capitale
  - Animation Hero pour transitions fluides
  - Effet ripple au toucher

### Écran 3 : Détails du Pays (CountryDetailsPage)
- **AppBar** avec bouton retour et nom du pays
- **Drapeau** en grand format avec animation Hero
- **Informations détaillées** :
  - Capitale
  - Population (format : "XX millions d'habitants")
  - Superficie (format : "XXX XXX km²")
  - Langue(s) officielle(s)
- **Design** : Cartes élégantes avec icônes et ombres subtiles

## 🌍 Pays Disponibles

L'application contient les informations de 9 pays :

1. **France** - Paris, 67 millions d'habitants, 643 801 km²
2. **Tunisie** - Tunis, 12 millions d'habitants, 163 610 km²
3. **Brésil** - Brasília, 215 millions d'habitants, 8 515 767 km²
4. **Italie** - Rome, 59 millions d'habitants, 301 340 km²
5. **Canada** - Ottawa, 39 millions d'habitants, 9 984 670 km²
6. **Australie** - Canberra, 26 millions d'habitants, 7 692 024 km²
7. **Allemagne** - Berlin, 84 millions d'habitants, 357 022 km²
8. **Espagne** - Madrid, 47 millions d'habitants, 505 990 km²
9. **Afrique du Sud** - Pretoria, 60 millions d'habitants, 1 219 090 km²

## 🏗️ Structure du Projet

```
lib/
├── main.dart                    # Point d'entrée de l'application
├── welcome_page.dart            # Page d'accueil avec animations
├── countries_page.dart          # Liste des pays avec drawer
├── country_details_page.dart    # Détails d'un pays
├── about_page.dart              # Page à propos
└── models/
    └── country.dart             # Modèle de données pour les pays

assets/
└── images/
    ├── globe.png               # Image du globe pour la page d'accueil
    ├── france.png              # Drapeau de la France
    ├── tunisie.png             # Drapeau de la Tunisie
    ├── bresil.png              # Drapeau du Brésil
    ├── italie.png              # Drapeau de l'Italie
    ├── canada.png              # Drapeau du Canada
    ├── australie.png           # Drapeau de l'Australie
    ├── allemagne.png           # Drapeau de l'Allemagne
    ├── espagne.png             # Drapeau de l'Espagne
    └── afrique_du_sud.png      # Drapeau de l'Afrique du Sud
```

## 📊 Modèle de Données

La classe `Country` contient les attributs suivants :

```dart
class Country {
  final String name;          // Nom du pays
  final String code;          // Code pays (ex: FR, TN, BR)
  final String flag;          // Chemin vers l'image du drapeau
  final String capital;       // Capitale
  final String population;    // Population (format: "XX millions")
  final String superficie;    // Superficie (format: "XXX XXX km²")
  final String langues;       // Langue(s) officielle(s)
}
```

## 🎨 Design et Thème

- **Palette de couleurs** :
  - Bleu principal : `#2196F3`
  - Arrière-plan sombre : `#1E2837`
  - Beige clair : `#EFE8D8`
  - Blanc pour les cartes : `#FFFFFF`
  - Gris pour le texte secondaire

- **Animations** :
  - Fade-in et scale sur la page d'accueil
  - Hero animations pour les drapeaux
  - Ripple effect sur les éléments cliquables
  - Transitions fluides entre les pages

## 🚀 Installation et Exécution

### Prérequis
- Flutter SDK (version 3.9.2 ou supérieure)
- Dart SDK
- Android Studio / VS Code avec extensions Flutter
- Un émulateur Android/iOS ou un appareil physique

### Installation

1. **Cloner le repository** :
```bash
git clone https://github.com/yazidha09/atlas_geo_yazid.git
cd atlas_geo_mohamed_yazid_hammadi
```

2. **Installer les dépendances** :
```bash
flutter pub get
```

3. **Vérifier la configuration Flutter** :
```bash
flutter doctor
```

4. **Lancer l'application** :
```bash
flutter run
```

### Build pour production

**Android** :
```bash
flutter build apk --release
```

**iOS** :
```bash
flutter build ios --release
```

## 📦 Dépendances

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^5.0.0
```

## 📱 Compatibilité

- **Android** : API 21 (Android 5.0) et supérieur
- **iOS** : iOS 12.0 et supérieur
- **Web** : Tous les navigateurs modernes

## 👨‍💻 Développeur

**Mohamed Yazid Hammadi**

## 📄 Licence

Ce projet est développé dans un cadre éducatif.

## 🙏 Remerciements

- Flutter Framework
- Material Design
- FlagsAPI pour les drapeaux
- Communauté Flutter

---

**Note** : Les images des drapeaux doivent être placées dans le dossier `assets/images/` avant l'exécution de l'application.
