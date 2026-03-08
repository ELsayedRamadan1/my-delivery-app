# Delivery App Management System

## Project Overview
A Flutter mobile application for managing delivery operations in Egypt's e-commerce market.
Built with **Clean Architecture** and **BLoC** state management.

## Architecture
```
lib/
├── core/
│   ├── constants/       # AppColors, AppStrings, AppRoutes
│   ├── theme/           # AppTheme
│   ├── utils/           # Validators, Failures
│   └── widgets/         # Shared widgets (AppButton, AppTextField, OrderCard, AppHeader)
│
└── features/
    ├── auth/
    │   ├── domain/entities/    # UserEntity
    │   └── presentation/
    │       ├── bloc/           # AuthBloc, AuthEvent, AuthState
    │       └── pages/          # Splash, SelectRole, Login, Register, ForgotPassword
    │
    ├── seller/
    │   ├── domain/entities/    # OrderEntity
    │   └── presentation/
    │       ├── bloc/           # OrderBloc, OrderEvent, OrderState
    │       └── pages/          # SellerMain, Home, CreateOrder, OrderDetails, Settings...
    │
    └── delivery/
        └── presentation/
            └── pages/          # DeliveryMain, Location, OrderDetails
```

## Design System
- **Primary Color**: `#64314D` (Dark Wine/Maroon)
- **Background**: `#EAE7DE` (Warm Cream)
- **Accent/CTA**: `#EE4B2A` (Orange-Red)
- **Gold/Rating**: `#C2C728`

## Features Implemented
### Auth
- [x] Splash Screen with animation
- [x] Select Role (Seller / Delivery)
- [x] Login Options (Apple, Facebook, Gmail, Email)
- [x] Login with Email + validation
- [x] Register with Email + validation
- [x] Forgot Password

### Seller
- [x] Home with filter chips (All / Delivery / Pending)
- [x] Order cards list
- [x] Order Details with location, commission, notes, rating
- [x] Create Order form with image picker, delivery types, categories
- [x] Settings (Profile, Privacy, About, Review)
- [x] My Profile (edit username, phone, password, profile image)
- [x] Reviews page
- [x] Search

### Delivery
- [x] Same home as Seller
- [x] Location picker + order search
- [x] Order Details with Approve/Cancel + dialog
- [x] All Seller features (Settings, Profile, Reviews)

## Setup Instructions

### Prerequisites
- Flutter SDK 3.x
- Android Studio / VS Code
- Android SDK

### Steps
1. Open this folder in Android Studio
2. Run `flutter pub get`
3. Connect a device or start emulator
4. Run `flutter run`

### If you see dependency errors:
```bash
flutter clean
flutter pub get
flutter run
```

## TODO (Future Work as per documentation)
- [ ] Dashboard website for management
- [ ] Chat service between seller and delivery
- [ ] Map integration with real-time tracking  
- [ ] OTP verification for forgot password
- [ ] Facebook/Google OAuth integration
- [ ] Push notifications
- [ ] Real API integration (Node.js + Express backend)
- [ ] Animations
