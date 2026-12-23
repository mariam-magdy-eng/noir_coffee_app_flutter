# ☕ Noir Roast — Reserve Roastery

A luxury dark-themed specialty coffee & roastery mobile app built with **Flutter** by **Team 2 (EraaSoft)**.

![Flutter](https://img.shields.io/badge/Flutter-3.38.5-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-%5E3.10.4-0175C2?logo=dart&logoColor=white)
![Theme](https://img.shields.io/badge/Theme-Dark%20Luxury%20%26%20Gold-D4AF37)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-2E2925)

---

## ✨ Overview

**Noir Roast** is a modern specialty coffee ordering and roastery companion app featuring a matte dark aesthetic with warm gold (`#D4AF37`) accents. Users can explore signature drinks, browse micro-lot roast beans, follow step-by-step brew guides, customize their orders, locate nearby branches, and track past orders.

---

## 🚀 Features

- **Onboarding & Auth Flow**: Animated splash screen with progress indicator, onboarding experience, login, and sign-up screens.
- **Home & Discovery**: Greeting header with branch selector, search bar, promotional banner (`Limited Reserve`), category filter chips, and a featured drinks grid.
- **Smart Search**: Dedicated search screen with recent searches and quick filter buttons.
- **Roastery & Craft**: Toggle seamlessly between **Roast Beans** (micro-lot coffee products) and **Brew Guides** (step-by-step guides for V60 Pour Over, Chemex, and French Press).
- **Drink Customization**: Personalize beverages before adding them to your cart.
- **Favorites**: Save and revisit preferred coffee selections.
- **Cart & Checkout**: Manage item quantities, apply promo codes, review order summaries, select pickup times and payment methods, and view order confirmation with a QR code.
- **Branches**: Browse store locations (e.g., Downtown Flagship, Zamalek Roastery, New Cairo Lounge) with address, distance, working hours, and live crowd status.
- **Profile & Order History**: Manage account settings and review previous orders.

---

## 📱 Screenshots

### Onboarding & Authentication
| Splash | Onboarding | Login | Sign Up |
| :---: | :---: | :---: | :---: |
| <img src="screenshots/splash.png" width="190" alt="Splash Screen"/> | <img src="screenshots/onbording.png" width="190" alt="Onboarding Screen"/> | <img src="screenshots/login.png" width="190" alt="Login Screen"/> | <img src="screenshots/signup.png" width="190" alt="Sign Up Screen"/> |

### Discovery & Roastery
| Home | Search | Roast Beans | Brew Guides |
| :---: | :---: | :---: | :---: |
| <img src="screenshots/home.png" width="190" alt="Home Screen"/> | <img src="screenshots/search.png" width="190" alt="Search Screen"/> | <img src="screenshots/rosast%20beans.png" width="190" alt="Roast Beans Screen"/> | <img src="screenshots/brew%20guides.png" width="190" alt="Brew Guides Screen"/> |

### Customization & Ordering
| Drink Customization | Favorites | Cart | Checkout |
| :---: | :---: | :---: | :---: |
| <img src="screenshots/drink%20customization.png" width="190" alt="Drink Customization Screen"/> | <img src="screenshots/favorites.png" width="190" alt="Favorites Screen"/> | <img src="screenshots/cart.png" width="190" alt="Cart Screen"/> | <img src="screenshots/checkout.png" width="190" alt="Checkout Screen"/> |

### Confirmation, Branches & Account
| Order Confirmed | Branches | Profile | Order History |
| :---: | :---: | :---: | :---: |
| <img src="screenshots/confitmed.png" width="190" alt="Order Confirmation Screen"/> | <img src="screenshots/branch.png" width="190" alt="Branches Screen"/> | <img src="screenshots/profile.png" width="190" alt="Profile Screen"/> | <img src="screenshots/history.png" width="190" alt="Order History Screen"/> |

---

## 🎨 Color Palette

| Role | Color | Hex |
| :--- | :--- | :--- |
| Primary Background | Dark Charcoal | `#0F0E0E` / `#141518` |
| Card Surface | Espresso Dark | `#1C1917` |
| Subtle Border | Roasted Umber | `#2E2925` |
| Primary Accent | Gold | `#D4AF37` |
| Secondary Accent | Warm Peach | `#E6C8A8` |
| Primary Text | White | `#FFFFFF` |
| Secondary Text | Warm Gray | `#A39E93` |

---

## 🗂️ Project Structure

```text
noir_coffee_app_flutter/
├── assets/
│   ├── icons/
│   └── images/
│       ├── backgrounds/
│       ├── brew_guides/
│       ├── products/
│       └── profile/
├── lib/
│   ├── main.dart
│   ├── noir_roast.dart
│   ├── models/
│   │   ├── branch_model.dart
│   │   ├── brew_guide_model.dart
│   │   ├── cart_item_model.dart
│   │   ├── coffee_product_model.dart
│   │   └── proudut_model.dart
│   ├── screens/
│   │   ├── bottom_nav_bar.dart
│   │   ├── branchs_screen.dart
│   │   ├── brew_guide_screen.dart
│   │   ├── cart_screen.dart
│   │   ├── checkout_screen.dart
│   │   ├── drink_customization_screen.dart
│   │   ├── favorites_screen.dart
│   │   ├── home_screen.dart
│   │   ├── login_screen.dart
│   │   ├── onboarding_screen.dart
│   │   ├── order_confirmation_screen.dart
│   │   ├── order_history_screen.dart
│   │   ├── profile_screen.dart
│   │   ├── roast_beans_screen.dart
│   │   ├── roastery_screen.dart
│   │   ├── search_screen.dart
│   │   ├── signup_screen.dart
│   │   └── splash_screen.dart
│   └── widgets/
│       ├── cart/
│       ├── checkout/
│       ├── order_history/
│       ├── profile/
│       └── ... (shared buttons, cards, chips, headers, search bar, QR card)
├── screenshots/
├── pubspec.yaml
└── README.md
```

---

## 🛠️ Tech Stack & Dependencies

- **Framework**: Flutter `3.38.5` (pinned via `.fvmrc`)
- **Language**: Dart `^3.10.4`
- **Packages**:
  - `cupertino_icons: ^1.0.8`
  - `linear_progress_bar: ^3.0.0`
- **Dev Dependencies**:
  - `flutter_test`
  - `flutter_lints: ^6.0.0`

---

## 🏁 Getting Started

### Prerequisites
- Flutter SDK `3.38.5` (or compatible) — [Install Flutter](https://docs.flutter.dev/get-started/install)
- Android Studio / VS Code with Flutter & Dart extensions

### Run Locally

```bash
# 1. Clone the repository
git clone https://github.com/mariam-magdy-eng/noir_coffee_app_flutter.git
cd noir_coffee_app_flutter

# 2. Install dependencies
flutter pub get

# 3. Run the app
flutter run
```

> If you use **FVM**, run `fvm flutter pub get` and `fvm flutter run`.

---


