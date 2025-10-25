# REALEASZ - E-Commerce Flutter App

A modern e-commerce mobile application built with Flutter and Firebase.

## Features

### User Features
- **User Authentication**: Login with predefined credentials (user@realeasz.com / user@123)
- **Product Catalog**: Browse products by categories (Phones, Laptops, Accessories, Wearables)
- **Product Details**: View detailed product information
- **Shopping Cart**: Add/remove products from cart with quantity management
- **Order Placement**: Complete checkout process and place orders
- **User Profile**: Manage user profile and settings
- **Responsive UI**: Beautiful and modern user interface

### Admin Features
- **Admin Authentication**: Login with admin credentials (admin@realeasz.com / admin@123)
- **Admin Dashboard**: Overview of orders, products, and revenue analytics
- **Product Management**: Add, edit, delete, and manage products
- **Order Management**: View all orders, update order status, and track order progress
- **Analytics**: View order statistics, revenue charts, and order status breakdown
- **Real-time Updates**: Live data updates using Firebase Firestore

## Screens

### User Screens
- **Splash Screen**: App loading screen
- **Login Screen**: User/Admin authentication with role selection
- **Home Screen**: Product catalog with category filtering
- **Product Details**: Detailed product view with add to cart functionality
- **Cart Screen**: Shopping cart management with checkout
- **Profile Screen**: User profile and settings

### Admin Screens
- **Admin Dashboard**: Analytics overview with charts and statistics
- **Admin Products**: Product management (CRUD operations)
- **Admin Orders**: Order management with status updates

## Tech Stack

- **Flutter**: Cross-platform mobile development
- **Firebase**: Backend services (Auth, Firestore, Storage)
- **Google Fonts**: Typography
- **Material Design**: UI components

## Getting Started

### Prerequisites

- Flutter SDK (3.8.1 or higher)
- Dart SDK
- Android Studio / VS Code
- Firebase project setup

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd e_commerse_app
```

2. Install dependencies:
```bash
flutter pub get
```

3. Set up Firebase:
   - Create a Firebase project
   - Add your app to the project
   - Download configuration files:
     - `google-services.json` for Android (place in `android/app/`)
     - `GoogleService-Info.plist` for iOS (place in `ios/Runner/`)

4. Update Firebase configuration:
   - Run `flutterfire configure` to generate `firebase_options.dart`
   - Or manually update the configuration in `lib/firebase_options.dart`

### Login Credentials

#### Admin Login
- **Email**: admin@realeasz.com
- **Password**: admin@123

#### User Login
- **Email**: user@realeasz.com
- **Password**: user@123

### Running the App

```bash
# Debug mode
flutter run

# Release mode
flutter run --release

# Run on specific device
flutter run -d <device-id>
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── firebase_options.dart     # Firebase configuration
├── models/
│   └── product.dart         # Product data model
├── screens/
│   ├── splash_screen.dart   # Loading screen
│   ├── login_screen.dart    # User login
│   ├── register_screen.dart # User registration
│   ├── home_screen.dart     # Product catalog
│   ├── product_details_screen.dart # Product details
│   ├── cart_screen.dart     # Shopping cart
│   └── profile_screen.dart  # User profile
├── services/
│   ├── auth_service.dart    # Authentication service
│   └── firestore_service.dart # Firestore operations
└── widgets/
    └── product_card.dart    # Product card widget
```

## Firebase Setup

1. Create a Firebase project at [Firebase Console](https://console.firebase.google.com/)
2. Enable Authentication (Email/Password)
3. Enable Firestore Database
4. Add your app to the project
5. Download and place configuration files in appropriate directories
6. Update `firebase_options.dart` with your project configuration

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is licensed under the MIT License.
