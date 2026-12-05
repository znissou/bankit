# Bankit - Banking UI Kit [![Live Demo](https://img.shields.io/badge/Live-Demo-6366F1?style=for-the-badge)](https://zouaghi.dev/demos/bankit/)


<p align="center">
  <img src="assets/images/app-icon.png" alt="Bankit UI Kit" width="120" height="120"/>
</p>

<p align="center">
  <a href="https://flutter.dev" target="_blank">
    <img src="https://img.shields.io/badge/Flutter-02569B?style=flat&logo=flutter&logoColor=white" alt="Flutter">
  </a>
  <a href="https://github.com/znissou/bankit/blob/main/LICENSE" target="_blank">
    <img src="https://img.shields.io/badge/License-MIT-blue.svg" alt="License: MIT">
  </a>
</p>



## 📱 About

**Bankit** is a comprehensive Flutter UI kit for banking applications. It provides a complete set of pre-designed screens, widgets, and components that you can use to build your own banking or financial application. This is not a full banking application, but rather a design system and template kit.

### 🎨 What's Included

This UI kit includes beautifully designed screens with both light and dark mode support:

- 📊 **Dashboard/Home Screen** - Financial overview with cards and recent activities
- 👤 **Profile Screen** - User profile and settings
- 🏦 **ATM/Store Locator** - Interactive map with location markers
- 💸 **Transactions Screen** - Transaction history and filtering
- 🔄 **Transfers Screen** - Send money interface
- 🧾 **Services Screen** - Additional banking services

### ✨ Key Features

- 🎨 **Beautiful UI** - Modern, clean design following best practices
- 🌙 **Dark Mode Ready** - Complete light and dark theme support
- 📱 **Responsive** - Works on mobile and tablet devices
- 🎯 **Modular** - Easy to customize and extend
- 🔧 **Production-Ready** - Clean code structure and organization

## 📸 Screenshots

### Home / Dashboard

| Light Mode | Dark Mode |
|------------|-----------|
| <img src="https://github.com/user-attachments/assets/81610184-f505-43c7-8764-31016aae3cd9" width="250" alt="Home Light"/> | <img src="https://github.com/user-attachments/assets/0f67204a-8fbf-4316-8815-f6447878c464" width="250" alt="Home Dark"/> |

### Services Screen

| Light Mode | Dark Mode |
|------------|-----------|
| <img src="https://github.com/user-attachments/assets/f515fdd3-3a33-46ee-96c2-ae2c1630d999" width="250" alt="Services Light"/> | <img src="https://github.com/user-attachments/assets/0de69380-d505-4f6b-a7ed-0936b4b279db" width="250" alt="Services Dark"/> |

### Profile Screen

| Light Mode | Dark Mode |
|------------|-----------|
| <img src="https://github.com/user-attachments/assets/5d21c786-c016-44fb-a8a4-59f85bbffafc" width="250" alt="Profile Light"/> | <img src="https://github.com/user-attachments/assets/51738311-c581-40a4-bf0c-59c499d5a244" width="250" alt="Profile Dark"/> |

### ATM/Store Locator

| Light Mode | Dark Mode |
|------------|-----------|
| <img src="https://github.com/user-attachments/assets/407ba308-e986-48a0-8c6c-97341c717330" width="250" alt="Map Light"/> | <img src="https://github.com/user-attachments/assets/7f101e1c-98ab-45ac-ad68-748a70fbeb0d" width="250" alt="Map Dark"/> |

### Transactions Screen

| Light Mode | Dark Mode |
|------------|-----------|
| <img src="https://github.com/user-attachments/assets/65536adc-c210-412b-a70f-62a6fdcfd96f" width="250" alt="Transactions Light"/> | <img src="https://github.com/user-attachments/assets/4940f899-75ef-497d-88bf-13e619338569" width="250" alt="Transactions Dark"/> |


## 🚀 Getting Started

### Prerequisites

- Flutter SDK (>= 3.10.0)
- Dart SDK (>= 3.10.0)
- Android Studio or VS Code

### Installation

1. **Clone the repository**

   ```bash
   git clone https://github.com/znissou/bankit.git
   cd bankit
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Run the app**

   ```bash
   flutter run
   ```

### Building for Production

**Android:**

```bash
flutter build apk --release
```

**iOS:**

```bash
flutter build ios --release
```

**Web:**

```bash
flutter build web --release
```

## 🏗️ Project Structure

```
lib/
├── cubits/                    # State management (Cubit pattern)
│   └── theme_cubit.dart      # Theme state management
├── models/                    # Data models
│   ├── atm_model.dart
│   └── transaction_model.dart
├── views/                     # UI Screens and pages
│   ├── home_view/            # Dashboard/Home screen
│   ├── achats_view/          # Transactions section
│   ├── magazins/             # ATM/Store locator
│   └── profile_view/         # User profile
├── widgets/                   # Reusable UI components
├── app_theme.dart            # Theme configuration
├── colors.dart               # Color palette
├── extensions.dart           # Dart extensions
└── main.dart                 # App entry point
```

## 🔧 Customization


### Customizing Colors

Edit `lib/colors.dart` to match your brand:

```dart
class AppColors {
  static const primary = Color(0xFF02569B);
  static const secondary = Color(0xFF1282A2);
  // ... customize other colors
}
```

### Customizing Theme

Edit `lib/app_theme.dart` to adjust the theme:

```dart
ThemeData get lightTheme {
  return ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.primary,
    // ... customize theme
  );
}
```

## 🛠️ Built With

- [**Flutter**](https://flutter.dev) - UI framework
- [**BLoC**](https://bloclibrary.dev) - State management
- [**Flutter Map**](https://pub.dev/packages/flutter_map) - Interactive maps
- [**Hydrated Bloc**](https://pub.dev/packages/hydrated_bloc) - Persisted state management

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_bloc: ^8.1.3
  hydrated_bloc: ^9.1.2
  flutter_map: ^7.0.2
  latlong2: ^4.1.0
```



## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.



## 📞 Contact

**Anis Zouaghi** - [anis@zouaghi.dev](mailto:anis@zouaghi.dev)

Project Link: [https://github.com/znissou/bankit](https://github.com/znissou/bankit)

---

<p align="center">
  Made with ❤️ by <a href="https://github.com/znissou">Anis Zouaghi</a>
</p>
