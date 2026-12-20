# Hungry

A fast-food ordering app built with Flutter: sign in (or continue as a guest), browse the
menu, customize a burger, add it to the cart and check out.

## Screenshots

| Login | Home | Product | Cart | Orders |
| --- | --- | --- | --- | --- |
| <img src="screenshots/01-login.png" width="200"/> | <img src="screenshots/02-home.png" width="200"/> | <img src="screenshots/03-product-details.png" width="200"/> | <img src="screenshots/04-cart.png" width="200"/> | <img src="screenshots/05-orders.png" width="200"/> |

## Features

- Animated splash screen that moves the logo and title into place.
- Login screen with e-mail and password, plus a guest entry point.
- Home screen: greeting header, search field, category chips (All / Combos / Sliders / Classic) and a two-column product grid.
- Product screen: spicy-level slider, topic and side-option pickers with quantity buttons, running total and "Add to Cart".
- Cart screen with quantity controls, remove, total and checkout.
- Order history screen.
- Bottom navigation with Home, Cart, History and Profile.

## Tech stack

- **Flutter / Dart** (Dart SDK ^3.9.2)
- **Dio** wrapped in a small `ApiServices` / `DioClient` layer, with an auth interceptor that adds the bearer token
- **shared_preferences** for storing the session token
- **flutter_svg** and **gap** for assets and spacing
- Custom theme (deep green palette) with LuckiestGuy, Roboto and Poppins fonts

## Getting started

```bash
flutter pub get
flutter run
```

The app expects the REST backend at the base URL in `lib/core/network/dio_client.dart`
(`/login` and the other endpoints). The home, product, cart and history screens render from
data bundled in the app, so they work without the backend; only the login call needs it.

## Project structure

```
lib/
├── main.dart
├── splash_view.dart
├── root.dart                    # Bottom navigation shell
├── core/
│   ├── constans/                # Colors, strings
│   ├── network/                 # DioClient, ApiServices, error mapping
│   └── utils/                   # Preferences helper, validators
└── feature/
    ├── auth/                    # Login, signup, profile, UserModel, AuthRepo
    ├── home/                    # Home view, category chips, product grid
    ├── prouduct/                # Product view with customization options
    ├── cart/                    # Cart view and items
    ├── checkout/                # Checkout and payment screens
    └── orders_history/          # Past orders
```
