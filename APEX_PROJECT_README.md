# 🚀 APEX Investment Platform

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-3.9.2-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.9.2-0175C2?logo=dart)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web-brightgreen)
![License](https://img.shields.io/badge/License-Private-red)

**A Modern Investment & Referral Platform Built with Flutter**

[Features](#-features) • [Architecture](#-architecture) • [Installation](#-installation) • [Documentation](#-documentation) • [API](#-api-integration)

</div>

---

## 📋 Table of Contents

- [Overview](#-overview)
- [Features](#-features)
- [Architecture](#-architecture)
- [Project Structure](#-project-structure)
- [Installation](#-installation)
- [Configuration](#-configuration)
- [Screens & Modules](#-screens--modules)
- [API Integration](#-api-integration)
- [State Management](#-state-management)
- [Theme & UI](#-theme--ui)
- [Documentation](#-documentation)
- [Build & Deployment](#-build--deployment)
- [Contributing](#-contributing)

---

## 🎯 Overview

**APEX Investment Platform** is a comprehensive Flutter application designed for investment management with a sophisticated **12-level referral system**. The platform enables users to invest, earn through staking, participate in mining activities, and build passive income through a multi-tier referral network.

### Key Highlights

- 💰 **Investment Management** - Stake and manage your investments
- 🔗 **12-Level Referral System** - Earn up to 20% profit share and 10% bonuses
- ⛏️ **Mining Module** - Passive earning through mining activities
- 💸 **P2P Transfers** - Send and receive Apex Tokens
- 📊 **Real-time Analytics** - Track your earnings, ROI, and team performance
- 🎨 **Modern UI/UX** - Dark theme with gradient designs and smooth animations

---

## ✨ Features

### 🔐 Authentication & Security
- Phone number or email-based registration
- OTP verification system
- Secure token-based authentication
- Profile management with image upload

### 💎 Investment Features
- **Staking System** - Lock Apex Coins with ROI tracking
- **ROI Calculator** - Real-time return calculations
- **Investment History** - Track all past and active investments
- **Withdrawal System** - Secure withdrawal process
- **Transaction Management** - Detailed transaction logs

### 🌐 Referral System (12 Levels)
| Level | Profit Share | Bonus | Description |
|-------|--------------|-------|-------------|
| 1 | 20% | 10% | Direct Referrals |
| 2 | 7% | 4% | Indirect Network |
| 3 | 6% | 3% | Deep Network |
| 4 | 5% | 2% | Extended Network |
| 5 | 2% | 1% | Extended Network |
| 6 | 1% | 1% | Extended Network |
| 7-12 | 1%-0.5% | 0% | Deep Network Tiers |

**Features:**
- Sequential level unlocking system
- Real-time member count tracking
- Profit share from downline investments
- Bonus earnings on direct referrals
- Comprehensive analytics and reporting

### ⛏️ Mining & Earning
- Daily mining rewards
- Mining rate tracking
- Automatic Apex Coin accumulation
- Mining history and statistics

### 💸 Transactions
- **P2P Transfers** - Send Apex Tokens to other users
- **Purchase Apex** - Buy Apex Coins
- **Withdrawals** - Cash out your earnings
- **Transaction History** - Complete audit trail

---

## 🏗️ Architecture

### Design Pattern: MVVM (Model-View-ViewModel)

```
┌─────────────────────────────────────────────┐
│                    View                     │
│              (UI Screens)                   │
│  ┌─────────────────────────────────────┐   │
│  │  - home_screen.dart                 │   │
│  │  - referrellevel.dart               │   │
│  │  - stake_screen.dart                │   │
│  │  - mining_screen.dart               │   │
│  └─────────────────────────────────────┘   │
└──────────────┬──────────────────────────────┘
               │
               ▼
┌─────────────────────────────────────────────┐
│                ViewModel                    │
│           (Business Logic)                  │
│  ┌─────────────────────────────────────┐   │
│  │  - auth_view_model.dart             │   │
│  │  - home_view_model.dart             │   │
│  │  - profile_view_model.dart          │   │
│  │  - transaction_view_model.dart      │   │
│  └─────────────────────────────────────┘   │
└──────────────┬──────────────────────────────┘
               │
               ▼
┌─────────────────────────────────────────────┐
│                 Service                     │
│              (API Layer)                    │
│  ┌─────────────────────────────────────┐   │
│  │  - auth_service.dart                │   │
│  │  - transaction_service.dart         │   │
│  │  - api_client.dart                  │   │
│  └─────────────────────────────────────┘   │
└──────────────┬──────────────────────────────┘
               │
               ▼
┌─────────────────────────────────────────────┐
│                  Model                      │
│              (Data Layer)                   │
│  ┌─────────────────────────────────────┐   │
│  │  - user_model.dart                  │   │
│  │  - roi_data.dart                    │   │
│  └─────────────────────────────────────┘   │
└─────────────────────────────────────────────┘
```

---

## 📁 Project Structure

```
apex_investment_project/
│
├── lib/
│   ├── main.dart                          # App entry point
│   │
│   ├── core/                              # Core configurations
│   │   └── theme/
│   │       └── apptheme.dart              # App theme & colors
│   │
│   ├── models/                            # Data models
│   │   ├── user_model.dart
│   │   └── roi_data.dart
│   │
│   ├── services/                          # API & Business Services
│   │   ├── api_client.dart                # HTTP client wrapper
│   │   ├── auth_service.dart              # Authentication APIs
│   │   ├── otp_service.dart               # OTP verification
│   │   └── transaction_service.dart       # Transaction APIs
│   │
│   ├── viewmodels/                        # State management
│   │   ├── auth_view_model.dart           # Auth state
│   │   ├── home_view_model.dart           # Home state
│   │   ├── profile_view_model.dart        # Profile state
│   │   ├── transaction_view_model.dart    # Transaction state
│   │   └── transaction_status_view_model.dart
│   │
│   ├── Ui/                                # User Interface
│   │   ├── screen/
│   │   │   ├── auth/
│   │   │   │   ├── splash_screen.dart
│   │   │   │   ├── login_screen.dart
│   │   │   │   ├── signup_screen.dart
│   │   │   │   └── otp_verification_screen.dart
│   │   │   │
│   │   │   ├── transaction/
│   │   │   │   └── transaction_details_screen.dart
│   │   │   │
│   │   │   ├── home_screen.dart           # Main dashboard
│   │   │   ├── referrellevel.dart         # 12-level system
│   │   │   ├── stake_screen.dart          # Staking module
│   │   │   ├── mining_screen.dart         # Mining module
│   │   │   ├── profile_screen.dart        # User profile
│   │   │   ├── withdraw_screen.dart       # Withdrawals
│   │   │   ├── p2p_transfer_screen.dart   # P2P transfers
│   │   │   ├── purchase_apex_screen.dart  # Buy Apex
│   │   │   ├── rank_screen.dart           # User rankings
│   │   │   └── Bottom_nav_bar_Screen.dart # Navigation
│   │   │
│   │   └── widgets/                       # Reusable components
│   │       └── ...
│   │
│   └── utils/                             # Utilities & helpers
│       └── ...
│
├── assets/
│   └── images/                            # App images & icons
│
├── android/                               # Android configuration
├── ios/                                   # iOS configuration
├── web/                                   # Web configuration
│
├── pubspec.yaml                           # Dependencies
├── README.md                              # This file
│
└── Documentation/                         # Detailed guides
    ├── LEVEL_SYSTEM_README.md
    ├── REFERRAL_SYSTEM_README.md
    ├── BONUS_SYSTEM_GUIDE.md
    ├── PROFIT_SHARE_HISTORY_README.md
    └── MVVM_REFACTORING_GUIDE.md
```

---

## 🚀 Installation

### Prerequisites

- **Flutter SDK**: 3.9.2 or higher
- **Dart SDK**: 3.9.2 or higher
- **Android Studio** / **VS Code** with Flutter extensions
- **Xcode** (for iOS development on macOS)

### Step 1: Clone the Repository

```bash
git clone <repository-url>
cd apex_invesment_project
```

### Step 2: Install Dependencies

```bash
flutter pub get
```

### Step 3: Run the Application

```bash
# Development mode
flutter run

# Release mode (Android)
flutter run --release

# Build APK
flutter build apk --release

# Build iOS
flutter build ios --release
```

---

## ⚙️ Configuration

### API Configuration

Update the API base URL in `lib/services/api_client.dart`:

```dart
static const String baseUrl = 'https://api.getapextoken.com/api';
```

### Environment Setup

Create a `.env` file in the root directory (if using environment variables):

```env
API_BASE_URL=https://api.getapextoken.com/api
APP_NAME=APEX Investment
```

---

## 📱 Screens & Modules

### 1. **Authentication**
- **Splash Screen** - App initialization
- **Login** - Phone/Email authentication
- **Signup** - New user registration
- **OTP Verification** - Phone number verification

### 2. **Home Dashboard**
- Account balance display
- Quick actions (Stake, Withdraw, Transfer)
- ROI statistics
- Recent transactions

### 3. **Referral & Levels**
- 12-level referral hierarchy
- Team member listing per level
- Profit share and bonus tracking
- Referral code sharing
- Level unlock progress

### 4. **Staking**
- Investment calculator
- Stake Apex Coins
- Active stakes overview
- ROI tracking
- Lock period management

### 5. **Mining**
- Start/Stop mining
- Mining rate display
- Accumulated rewards
- Mining history

### 6. **Transactions**
- **Purchase Apex** - Buy Apex Coins
- **Withdraw** - Cash out earnings
- **P2P Transfer** - Send to other users
- **Transaction History** - Complete log

### 7. **Profile**
- User information
- Profile picture upload
- Account statistics
- Settings

---

## 🔌 API Integration

### Base URL
```
https://api.getapextoken.com/api
```

### Key Endpoints

#### Authentication
```
POST   /auth/signup              - Register new user
POST   /auth/login               - User login
POST   /auth/verify-otp          - Verify OTP
POST   /auth/resend-otp          - Resend OTP
```

#### User Management
```
GET    /users/{userId}           - Get user details
PUT    /users/{userId}           - Update user profile
GET    /users/referralStats      - Get referral statistics
```

#### Transactions
```
POST   /transactions/stake       - Create stake
POST   /transactions/withdraw    - Withdraw funds
POST   /transactions/p2p         - P2P transfer
GET    /transactions/history     - Transaction history
```

#### Referral System
```
GET    /users/bonusHistory       - Get bonus earnings
GET    /users/profitShareHistory - Get profit share data
GET    /users/referralStats      - Get network stats
```

### API Client Structure

```dart
class ApiClient {
  static const String baseUrl = 'https://api.getapextoken.com/api';
  
  static Future<Map<String, dynamic>> post(
    String endpoint, 
    Map<String, dynamic> body,
  ) async {
    // Implementation
  }
  
  static Future<Map<String, dynamic>> get(String endpoint) async {
    // Implementation
  }
}
```

---

## 🔄 State Management

### Provider Pattern

The app uses **Provider** for state management:

```dart
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => AuthViewModel()),
    ChangeNotifierProvider(create: (_) => HomeViewModel()),
    ChangeNotifierProvider(create: (_) => ProfileViewModel()),
    ChangeNotifierProvider(create: (_) => TransactionViewModel()),
  ],
  child: const MyApp(),
)
```

### ViewModel Example

```dart
class HomeViewModel extends ChangeNotifier {
  Map<String, dynamic>? _userData;
  bool _isLoading = false;
  
  Future<void> fetchUserData() async {
    _isLoading = true;
    notifyListeners();
    
    final result = await TransactionService.fetchUserDetails();
    
    if (result['success']) {
      _userData = result['data'];
    }
    
    _isLoading = false;
    notifyListeners();
  }
}
```

---

## 🎨 Theme & UI

### Design System

- **Theme**: Dark theme with gradient accents
- **Primary Color**: Apex Blue (#0066FF)
- **Typography**: Google Fonts (Poppins, Roboto)
- **Icons**: Material Icons, Lucide Icons

### Key UI Components

```dart
// AppColors (core/theme/apptheme.dart)
class AppColors {
  static const primary = Color(0xFF0066FF);
  static const background = Color(0xFF121212);
  static const surface = Color(0xFF1E1E1E);
  static const success = Color(0xFF4CAF50);
  static const error = Color(0xFFD32F2F);
}
```

### Responsive Design

- Adaptive layouts for different screen sizes
- Bottom navigation for mobile
- Drawer navigation for tablet/desktop

---

## 📚 Documentation

Detailed documentation is available in the project:

| Document | Description |
|----------|-------------|
| [LEVEL_SYSTEM_README.md](LEVEL_SYSTEM_README.md) | Complete guide to the 12-level referral system |
| [REFERRAL_SYSTEM_README.md](REFERRAL_SYSTEM_README.md) | Referral mechanics and implementation |
| [BONUS_SYSTEM_GUIDE.md](BONUS_SYSTEM_GUIDE.md) | Bonus calculation and distribution |
| [PROFIT_SHARE_HISTORY_README.md](PROFIT_SHARE_HISTORY_README.md) | Profit sharing documentation |
| [MVVM_REFACTORING_GUIDE.md](MVVM_REFACTORING_GUIDE.md) | Architecture patterns used |

---

## 🏗️ Build & Deployment

### Android Build

```bash
# Debug APK
flutter build apk --debug

# Release APK
flutter build apk --release

# App Bundle (for Play Store)
flutter build appbundle --release
```

### iOS Build

```bash
# Debug build
flutter build ios --debug

# Release build
flutter build ios --release

# Create IPA
flutter build ipa --release
```

### Web Build

```bash
flutter build web --release
```

### Build Configuration

**Android** (`android/app/build.gradle`):
- Min SDK: 21
- Target SDK: 34
- Version: 1.0.0+1

**iOS** (`ios/Runner/Info.plist`):
- iOS Deployment Target: 12.0
- Version: 1.0.0

---

## 📦 Dependencies

### Core Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # UI & Navigation
  cupertino_icons: ^1.0.8
  curved_navigation_bar: ^1.0.3
  google_fonts: ^6.0.0
  lucide_icons: latest
  
  # State Management
  provider: ^6.1.5
  
  # Networking
  http: ^1.1.0
  
  # Local Storage
  shared_preferences: ^2.2.3
  
  # Utilities
  image_picker: ^1.0.0
  intl_phone_field: ^3.2.0
  intl: ^0.18.1
```

---

## 🤝 Contributing

### Development Workflow

1. **Create a branch** for your feature
   ```bash
   git checkout -b feature/your-feature-name
   ```

2. **Make your changes** following the code style

3. **Test thoroughly**
   ```bash
   flutter test
   ```

4. **Commit your changes**
   ```bash
   git commit -m "Add: Description of your feature"
   ```

5. **Push and create a Pull Request**
   ```bash
   git push origin feature/your-feature-name
   ```

### Code Style Guidelines

- Follow [Effective Dart](https://dart.dev/guides/language/effective-dart) guidelines
- Use meaningful variable and function names
- Add comments for complex logic
- Keep functions small and focused
- Use const constructors where possible

---

## 🔒 Security

- Secure token storage using SharedPreferences
- HTTPS-only API communication
- Input validation on all forms
- OTP-based authentication
- Encrypted user sessions

---

## 📞 Support & Contact

For issues, questions, or contributions:

- **Email**: support@apex-investment.com
- **GitHub Issues**: [Create an issue](https://github.com/your-repo/issues)
- **Documentation**: See docs folder

---

## 📄 License

This project is **private** and proprietary. All rights reserved.

---

## 🙏 Acknowledgments

- Flutter Team for the amazing framework
- Provider package maintainers
- Open source community

---

<div align="center">

**Made with ❤️ by the APEX Team**

*Version 1.0.0 - Last Updated: February 2026*

</div>
