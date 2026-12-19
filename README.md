# Hungry App

A food ordering app built in Flutter: sign in, browse products, add to cart, check out, and follow order history.

## Tech

- Flutter / Dart
- `dio` for REST API calls
- `shared_preferences` for local storage
- `flutter_svg` and `gap` for the UI
- Feature-first folder structure

## Features

```
lib/feature/
  auth/            # sign in / sign up
  home/            # products list
  prouduct/        # product details
  cart/            # cart
  checkout/        # checkout
  orders_history/  # past orders
```

## Run it

```bash
flutter pub get
flutter run
```

Built as a learning project to practise a full ordering flow end to end.
