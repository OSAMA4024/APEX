# 📱 APEX Investment Platform - Comprehensive Documentation

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-3.9.2-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.9.2-0175C2?logo=dart&logoColor=white)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-brightgreen)
![Architecture](https://img.shields.io/badge/Architecture-MVVM-orange)
![State Management](https://img.shields.io/badge/State-Provider-blue)

**A Modern Investment & Passive Income Platform Built with Flutter**

[🎯 Quick Start](#-quick-start) • [📚 Features](#-features) • [🏗️ Architecture](#-architecture) • [📖 Documentation](#-documentation) • [🔗 API Reference](#-api-integration)

</div>

---

## 📋 Table of Contents

1. [🎯 Quick Start](#-quick-start)
2. [📚 Features](#-features)
3. [🏗️ Architecture](#-architecture)
4. [📁 Project Structure](#-project-structure)
5. [💾 Installation & Setup](#-installation--setup)
6. [⚙️ Configuration](#-configuration)
7. [🚀 Running the Application](#-running-the-application)
8. [📱 Screens & Modules](#-screens--modules)
9. [🔗 API Integration](#-api-integration)
10. [🎛️ State Management](#-state-management)
11. [💾 Data Storage](#-data-storage)
12. [🔐 Authentication & Security](#-authentication--security)
13. [🎨 Theme & UI Components](#-theme--ui-components)
14. [📊 Data Models](#-data-models)
15. [🛠️ Development Guide](#-development-guide)
16. [🐛 Troubleshooting](#-troubleshooting)
17. [📞 Support & Contributing](#-support--contributing)

---

## 🎯 Quick Start

### Prerequisites
- Flutter 3.9.2 or higher
- Dart 3.9.2 or higher
- Android SDK 21+ (for Android)
- Xcode 12+ (for iOS)
- Git

### Installation in 3 Steps

```bash
# 1. Clone the repository
git clone <repository-url>
cd apex_investment_project

# 2. Install dependencies
flutter pub get

# 3. Run the application
flutter run
```

### Build for Production

```bash
# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# iOS
flutter build ios --release
```

---

## 📚 Features

### 🔐 Authentication System
- **Phone/Email Registration** - User account creation with email/phone verification
- **OTP Verification** - Secure one-time password authentication
- **Token-Based Auth** - JWT tokens for secure API requests
- **Session Management** - Automatic session handling and token refresh
- **Profile Management** - Edit profile with image upload capability

### 💰 Investment Features
| Feature | Description |
|---------|-------------|
| **Staking** | Lock Apex Coins with guaranteed ROI (5%, 10%, 15%, 20% p.a.) |
| **ROI Calculator** | Real-time calculation of returns on investment |
| **Stake History** | Track all active and completed stakes |
| **Withdrawal System** | Secure withdrawal with approval workflow |
| **Flexible Terms** | 30, 60, 90, 180, 365 day staking periods |

### 🌐 12-Level Referral System

| Level | Profit Share | Bonus | Requirements |
|-------|--------------|-------|--------------|
| **Level 1** | 20% | 10% | Direct Referral |
| **Level 2** | 7% | 4% | Team of 2+ |
| **Level 3** | 6% | 3% | Team of 5+ |
| **Level 4** | 5% | 2% | Team of 10+ |
| **Level 5** | 2% | 1% | Team of 20+ |
| **Level 6** | 1% | 1% | Team of 50+ |
| **Level 7-12** | 0.5%-1% | 0% | Progressive |

**Earnings Mechanism:**
- **Profit Share**: Earn when downline members stake
- **Bonus**: Earn on direct referral registration
- **Team Rewards**: Unlock higher levels as team grows
- **Real-time Tracking**: Monitor all earnings instantly

### ⛏️ Mining Module
- **Daily Mining Rewards** - Automated daily Apex Coin generation
- **Mining Rate Tracking** - View current and historical mining rates
- **Mining History** - Complete audit trail of mining activities
- **Passive Income** - Earn without active participation

### 💸 Transaction Features
- **P2P Transfers** - Send Apex Tokens to other users
- **Purchase Apex** - Buy Apex Coins via multiple payment gateways
- **Wallet Management** - View balance and transaction history
- **Payment Gateway Integration** - Support multiple payment methods
- **Transaction History** - Complete transaction audit trail

### 📊 Analytics & Dashboard
- **Personal Dashboard** - Overview of all earnings and activities
- **Team Statistics** - View team performance and growth
- **ROI Dashboard** - Real-time ROI calculations and projections
- **Earnings Break-down** - Visualize income sources
- **Performance Metrics** - Track key performance indicators

---

## 🏗️ Architecture

### Design Pattern: MVVM (Model-View-ViewModel)

The application follows the MVVM architectural pattern with **Provider** for state management:

```
┌──────────────────────────────────────────────────┐
│                   UI Layer                       │
│            (Screens & Widgets)                   │
│                                                  │
│  • Splash Screen      • Mining Screen            │
│  • Login/Signup       • Profile Screen           │
│  • Home Screen        • Withdraw Screen          │
│  • Referral Screen    • P2P Transfer             │
│  • Staking Screen     • Purchase Apex            │
│                                                  │
└──────────────┬─────────────────────────────────┘
               │
               ▼
┌──────────────────────────────────────────────────┐
│              ViewModel Layer                     │
│        (Business Logic & State Management)       │
│                                                  │
│  • AuthViewModel            • HomeViewModel      │
│  • ProfileViewModel         • TransactionVM      │
│  • TransactionStatusVM      • Custom Logic       │
│                                                  │
└──────────────┬─────────────────────────────────┘
               │
               ▼
┌──────────────────────────────────────────────────┐
│              Service Layer                       │
│         (API & Business Logic)                   │
│                                                  │
│  • AuthService          • OTPService             │
│  • TransactionService   • ApiClient (HTTP)       │
│                                                  │
└──────────────┬─────────────────────────────────┘
               │
               ▼
┌──────────────────────────────────────────────────┐
│              Model Layer                         │
│          (Data & Data Structures)                │
│                                                  │
│  • UserModel            • ROIData                │
│  • Custom DTOs          • JSON Serialization     │
│                                                  │
└──────────────────────────────────────────────────┘
```

### Data Flow Diagram

```
User Input (UI)
     ↓
ViewModel (Provider - notifyListeners)
     ↓
Service Layer (API/Business Logic)
     ↓
API Client (HTTP Requests)
     ↓
Backend Server
     ↓
Response Data
     ↓
Model (Parsing)
     ↓
ViewModel (Update State)
     ↓
UI Rebuild (Listeners)
```

---

## 📁 Project Structure

```
apex_investment_project/
│
├── lib/
│   ├── main.dart                              # 🎯 Entry point
│   │
│   ├── core/                                  # 🎨 Core configurations
│   │   └── theme/
│   │       └── apptheme.dart                  # Colors, fonts, theme
│   │
│   ├── models/                                # 📊 Data models
│   │   ├── user_model.dart                    # User data structure
│   │   └── roi_data.dart                      # ROI information
│   │
│   ├── services/                              # 🔗 API & Logic
│   │   ├── api_client.dart                    # HTTP client wrapper
│   │   ├── auth_service.dart                  # Auth APIs
│   │   ├── otp_service.dart                   # OTP verification
│   │   └── transaction_service.dart           # Transaction APIs
│   │
│   ├── viewmodels/                            # 🎛️ State management
│   │   ├── auth_view_model.dart               # Auth state
│   │   ├── home_view_model.dart               # Home dashboard state
│   │   ├── profile_view_model.dart            # Profile state
│   │   ├── transaction_view_model.dart        # Transaction state
│   │   ├── transaction_status_view_model.dart # Status tracking
│   │   └── purchase_apex_view_model.dart      # Purchase state
│   │
│   ├── Ui/                                    # 📱 User Interface
│   │   ├── screen/
│   │   │   ├── auth/
│   │   │   │   ├── splash_screen.dart         # App splash screen
│   │   │   │   ├── login_screen.dart          # User login
│   │   │   │   ├── signup_screen.dart         # User registration
│   │   │   │   └── otp_verification_screen.dart # OTP entry
│   │   │   │
│   │   │   ├── home_screen.dart               # 📊 Main dashboard
│   │   │   ├── referrellevel.dart             # 🌐 12-level system
│   │   │   ├── stake_screen.dart              # 💰 Staking module
│   │   │   ├── mining_screen.dart             # ⛏️ Mining module
│   │   │   ├── profile_screen.dart            # 👤 User profile
│   │   │   ├── withdraw_screen.dart           # 💳 Withdrawals
│   │   │   ├── p2p_transfer_screen.dart       # 💸 P2P transfers
│   │   │   ├── purchase_apex_screen.dart      # 🛍️ Buy Apex
│   │   │   ├── rank_screen.dart               # 🏆 Rankings
│   │   │   ├── Bottom_nav_bar_Screen.dart     # 🧭 Bottom navigation
│   │   │   │
│   │   │   └── transaction/
│   │   │       └── transaction_details_screen.dart # Transaction form
│   │   │
│   │   └── widgets/                           # 🧩 Reusable components
│   │       └── [Custom widgets and components]
│   │
│   └── utils/                                 # 🛠️ Utilities
│       └── [Helper functions and utilities]
│
├── android/                                   # 🤖 Android native code
├── ios/                                       # 🍎 iOS native code
├── web/                                       # 🌐 Web platform
├── macos/                                     # 🖥️ macOS platform
├── windows/                                   # 💻 Windows platform
├── linux/                                     # 🐧 Linux platform
│
├── assets/
│   └── images/                                # 📸 App images
│
├── test/                                      # ✅ Unit tests
│
└── pubspec.yaml                               # 📦 Dependencies
```

---

## 💾 Installation & Setup

### Step 1: Install Flutter & Dart

**Windows:**
```bash
# Download Flutter SDK from https://flutter.dev/docs/get-started/install/windows
# Add Flutter to PATH
# Verify installation
flutter doctor
```

**macOS:**
```bash
# Using Homebrew
brew install flutter

# Or download manually from https://flutter.dev/docs/get-started/install/macos
flutter doctor
```

**Linux:**
```bash
# Download and extract
git clone https://github.com/flutter/flutter.git -b stable
export PATH="$PATH:`pwd`/flutter/bin"

# Verify
flutter doctor
```

### Step 2: Clone Repository

```bash
git clone https://github.com/yourusername/apex_investment_project.git
cd apex_investment_project
```

### Step 3: Install Dependencies

```bash
# Get all pub packages
flutter pub get

# Verify plugin dependencies
flutter pub upgrade

# Check for any issues
flutter analyze
```

### Step 4: Setup Platform-Specific Files

**Android:**
```bash
cd android
./gradlew clean
cd ..
```

**iOS:**
```bash
cd ios
pod install
cd ..
```

---

## ⚙️ Configuration

### API Configuration

**File:** `lib/services/api_client.dart`

```dart
// Base URL for all API requests
class ApiClient {
  static const String baseUrl = 'https://api.getapextoken.com/api';
  
  // Timeout settings
  static const Duration timeout = Duration(seconds: 30);
}
```

### Theme Configuration

**File:** `lib/core/theme/apptheme.dart`

```dart
// Customize colors, fonts, and theme
class ApexTheme {
  // Define colors
  static const Color primaryColor = Color(0xFF00D4FF);
  static const Color accentColor = Color(0xFFFF6B00);
  
  // Define theme
  static ThemeData get darkTheme { /* ... */ }
}
```

### Environment Variables

Create `.env` file in root:
```env
# If needed for API keys or configurations
API_BASE_URL=https://api.getapextoken.com/api
API_TIMEOUT=30
```

---

## 🚀 Running the Application

### Debug Mode
```bash
# Run on connected device or emulator
flutter run

# Run with verbose logging
flutter run -v

# Run on specific device
flutter run -d <device-id>
```

### Profile Mode (Performance Testing)
```bash
flutter run --profile
```

### Release Mode
```bash
flutter run --release
```

### Web Platform
```bash
# Run on Chrome
flutter run -d chrome

# Run on Firefox
flutter run -d firefox
```

### Build Platform

**Android APK:**
```bash
flutter build apk --release
# Output: build/app/outputs/flutter-app.apk
```

**Android App Bundle:**
```bash
flutter build appbundle --release
# Output: build/app/outputs/bundle/release/app-release.aab
```

**iOS:**
```bash
flutter build ios --release
# Output: build/ios/Release-iphoneos/
```

**Web:**
```bash
flutter build web --release
# Output: build/web/
```

---

## 📱 Screens & Modules

### 1. 🔐 Authentication Module

#### Splash Screen
- **Purpose**: App initialization and route management
- **File**: `lib/Ui/screen/auth/splash_screen.dart`
- **Features**:
  - Auto-routing based on authentication status
  - Splash animation
  - Token validation

#### Login Screen
- **Purpose**: User authentication
- **File**: `lib/Ui/screen/auth/login_screen.dart`
- **Features**:
  - Email/Phone login
  - Password authentication
  - "Remember me" option
  - Forgot password link

#### Signup Screen
- **Purpose**: New user registration
- **File**: `lib/Ui/screen/auth/signup_screen.dart`
- **Features**:
  - User information collection
  - Email/Phone verification
  - Password strength validation
  - Terms & conditions acceptance

#### OTP Verification Screen
- **Purpose**: Two-factor authentication
- **File**: `lib/Ui/screen/auth/otp_verification_screen.dart`
- **Features**:
  - OTP input field
  - Resend OTP timer
  - Automatic verification

### 2. 📊 Dashboard

#### Home Screen
- **Purpose**: Main dashboard showing earnings overview
- **File**: `lib/Ui/screen/home_screen.dart`
- **Features**:
  - Account balance display
  - Quick stats (Total Earnings, Active Stakes)
  - Recent transactions
  - Navigation to other modules
  - Referral code display
  - Mining rewards summary

#### Bottom Navigation
- **Purpose**: Screen navigation
- **File**: `lib/Ui/screen/Bottom_nav_bar_Screen.dart`
- **Routes**:
  - Home → Home Screen
  - Invest → Stake Screen
  - Refer → Referral Levels Screen
  - Mine → Mining Screen
  - Profile → Profile Screen

### 3. 💰 Investment Module

#### Staking Screen
- **Purpose**: Manage investments
- **File**: `lib/Ui/screen/stake_screen.dart`
- **Features**:
  - Stake creation form
  - ROI calculator
  - Stake amount input
  - Duration selection
  - Active stakes list
  - Stake history
  - Withdrawal management

**Key Actions:**
```
1. User enters amount
2. System calculates ROI
3. User selects period
4. User confirms stake
5. Funds locked
6. ROI starts accumulating
```

### 4. 🌐 Referral Module

#### Referral Levels Screen
- **Purpose**: Manage 12-level referral system
- **File**: `lib/Ui/screen/referrellevel.dart`
- **Features**:
  - Level unlock status
  - Team member count per level
  - Referral earnings breakdown
  - Referral link management
  - Team performance metrics
  - Level progression tracker

**Data Displayed:**
```
Level 1: Members | Profit Share | Bonuses
Level 2: Members | Profit Share | Bonuses
...
Level 12: Members | Profit Share | Bonuses
```

### 5. ⛏️ Mining Module

#### Mining Screen
- **Purpose**: Passive income generation
- **File**: `lib/Ui/screen/mining_screen.dart`
- **Features**:
  - Mining rate display
  - Daily mining rewards
  - Mining history
  - Start/stop mining
  - Mining statistics

### 6. 💳 Transactions & Withdrawals

#### Withdraw Screen
- **Purpose**: Cash withdrawal
- **File**: `lib/Ui/screen/withdraw_screen.dart`
- **Features**:
  - Withdrawal amount input
  - Bank details entry
  - Processing status
  - Withdrawal history

#### P2P Transfer Screen
- **Purpose**: Send tokens to other users
- **File**: `lib/Ui/screen/p2p_transfer_screen.dart`
- **Features**:
  - Recipient selection
  - Amount input
  - Transaction confirmation
  - Transfer history

#### Purchase Apex Screen
- **Purpose**: Buy Apex Coins
- **File**: `lib/Ui/screen/purchase_apex_screen.dart`
- **Features**:
  - Amount selection
  - Payment gateway selection
  - Transaction processing
  - Purchase history

#### Transaction Details Screen
- **Purpose**: Transaction submission with receipts
- **File**: `lib/Ui/screen/transaction/transaction_details_screen.dart`
- **Features**:
  - Form inputs
  - Screenshot upload
  - Payment gateway selection
  - Transaction submission

### 7. 👤 Profile Module

#### Profile Screen
- **Purpose**: User account management
- **File**: `lib/Ui/screen/profile_screen.dart`
- **Features**:
  - User information display
  - Edit profile
  - Avatar upload
  - Account settings
  - Logout

#### Rank/Rankings Screen
- **Purpose**: User rankings and achievements
- **File**: `lib/Ui/screen/rank_screen.dart`
- **Features**:
  - Global rankings
  - Performance metrics
  - Achievements
  - Badges

---

## 🔗 API Integration

### Base Configuration

**Base URL**: `https://api.getapextoken.com/api`

**Authentication**: JWT Token (Bearer Token in Authorization header)

```dart
Authorization: Bearer <jwt_token>
```

### API Client

**File**: `lib/services/api_client.dart`

```dart
// GET Request
Future<T> get<T>(String endpoint) async {
  final response = await http.get(
    Uri.parse('$baseUrl/$endpoint'),
    headers: _getHeaders(),
  ).timeout(_timeout);
}

// POST Request
Future<T> post<T>(String endpoint, dynamic body) async {
  final response = await http.post(
    Uri.parse('$baseUrl/$endpoint'),
    headers: _getHeaders(),
    body: jsonEncode(body),
  ).timeout(_timeout);
}

// Helper to add auth headers
Map<String, String> _getHeaders() {
  final token = _getStoredToken(); // From SharedPreferences
  return {
    'Content-Type': 'application/json',
    if (token != null) 'Authorization': 'Bearer $token',
  };
}
```

### Authentication APIs

**File**: `lib/services/auth_service.dart`

#### 1. Register User
```
POST /auth/register

Request:
{
  "name": "John Doe",
  "email": "john@example.com",
  "phone": "+1234567890",
  "password": "SecurePass123!"
}

Response:
{
  "success": true,
  "message": "Registration successful",
  "data": {
    "userId": "user123",
    "email": "john@example.com"
  }
}
```

#### 2. Send OTP
```
POST /auth/send-otp

Request:
{
  "email": "john@example.com"
}

Response:
{
  "success": true,
  "message": "OTP sent successfully"
}
```

#### 3. Verify OTP
```
POST /auth/verify-otp

Request:
{
  "email": "john@example.com",
  "otp": "123456"
}

Response:
{
  "success": true,
  "message": "OTP verified",
  "data": {
    "token": "eyJhbGc...",
    "user": { /* user data */ }
  }
}
```

#### 4. Login
```
POST /auth/login

Request:
{
  "email": "john@example.com",
  "password": "SecurePass123!"
}

Response:
{
  "success": true,
  "message": "Login successful",
  "data": {
    "token": "eyJhbGc...",
    "user": {
      "id": "user123",
      "name": "John Doe",
      "email": "john@example.com",
      "balance": 1000
    }
  }
}
```

### Transaction APIs

**File**: `lib/services/transaction_service.dart`

#### 1. Fetch User Profile
```
GET /user/profile

Response:
{
  "success": true,
  "data": {
    "id": "user123",
    "name": "John Doe",
    "email": "john@example.com",
    "balance": 5000,
    "referralCode": "REF123456",
    "totalEarnings": 15000
  }
}
```

#### 2. Create Stake
```
POST /investments/stake

Request:
{
  "amount": 1000,
  "duration": 30,
  "roiPercentage": 5
}

Response:
{
  "success": true,
  "data": {
    "stakeId": "stake123",
    "amount": 1000,
    "expectedReturn": 1050,
    "dueDate": "2026-03-19"
  }
}
```

#### 3. Fetch Stakes
```
GET /investments/stakes

Response:
{
  "success": true,
  "data": [
    {
      "stakeId": "stake123",
      "amount": 1000,
      "roiPercentage": 5,
      "expectedReturn": 1050,
      "status": "active",
      "startDate": "2026-02-17",
      "dueDate": "2026-03-19"
    }
  ]
}
```

#### 4. Fetch Referral Stats
```
GET /referral/stats

Response:
{
  "success": true,
  "data": {
    "referralCode": "REF123456",
    "totalTeamMembers": 150,
    "totalEarnings": 25000,
    "levels": [
      {
        "level": 1,
        "members": 5,
        "profitShare": 20,
        "bonus": 10,
        "totalEarnings": 5000
      },
      {
        "level": 2,
        "members": 20,
        "profitShare": 7,
        "bonus": 4,
        "totalEarnings": 3500
      }
    ]
  }
}
```

#### 5. Fetch Mining Data
```
GET /mining/data

Response:
{
  "success": true,
  "data": {
    "miningRate": 10.5,
    "totalMined": 500,
    "dailyReward": 10.5,
    "status": "active"
  }
}
```

#### 6. Withdraw Funds
```
POST /withdrawals/request

Request:
{
  "amount": 500,
  "bankAccount": "1234567890",
  "bankCode": "000"
}

Response:
{
  "success": true,
  "data": {
    "withdrawalId": "w123",
    "amount": 500,
    "status": "pending",
    "requestDate": "2026-02-17"
  }
}
```

#### 7. P2P Transfer
```
POST /transfers/p2p

Request:
{
  "recipientId": "user456",
  "amount": 100
}

Response:
{
  "success": true,
  "data": {
    "transferId": "t123",
    "amount": 100,
    "recipient": "user456",
    "timestamp": "2026-02-17T10:30:00Z"
  }
}
```

---

## 🎛️ State Management

### Provider Package

**Version**: 6.1.5+1

The app uses **ChangeNotifierProvider** for state management with `MultiProvider` setup in `main.dart`.

### ViewModel Examples

#### AuthViewModel
```dart
class AuthViewModel extends ChangeNotifier {
  // State
  bool _isLoading = false;
  String? _token;
  User? _user;

  // Getters
  bool get isLoading => _isLoading;
  String? get token => _token;
  User? get user => _user;
  bool get isAuthenticated => _token != null;

  // Methods
  Future<void> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();
    
    try {
      final response = await authService.login(email, password);
      _token = response.token;
      _user = response.user;
    } catch (e) {
      // Handle error
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    _token = null;
    _user = null;
    notifyListeners();
  }
}
```

#### Using in UI
```dart
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<AuthViewModel>(
      builder: (context, authVM, _) {
        if (authVM.isLoading) {
          return CircularProgressIndicator();
        }
        
        return Text('Welcome ${authVM.user?.name}');
      },
    );
  }
}
```

### ViewModels Available

| ViewModel | Purpose |
|-----------|---------|
| `AuthViewModel` | Authentication and login state |
| `HomeViewModel` | Dashboard and home screen data |
| `ProfileViewModel` | User profile management |
| `TransactionViewModel` | Transaction operations |
| `TransactionStatusViewModel` | Transaction status tracking |
| `PurchaseApexViewModel` | Apex coin purchase state |

---

## 💾 Data Storage

### Local Storage with SharedPreferences

**File**: Uses `shared_preferences` package for local storage

```dart
// Store data
final prefs = await SharedPreferences.getInstance();
await prefs.setString('auth_token', token);
await prefs.setString('user_id', userId);

// Retrieve data
final token = prefs.getString('auth_token');
final userId = prefs.getString('user_id');

// Clear data
await prefs.clear();
```

### Stored Data

| Key | Type | Purpose |
|-----|------|---------|
| `auth_token` | String | JWT authentication token |
| `user_id` | String | Current user ID |
| `user_name` | String | User's full name |
| `user_email` | String | User's email |
| `referral_code` | String | User's referral code |
| `last_login` | String (DateTime) | Last login timestamp |

---

## 🔐 Authentication & Security

### Security Features

1. **Token-Based Auth** - JWT tokens stored securely
2. **OTP Verification** - Two-factor authentication
3. **HTTPS Only** - All API calls over HTTPS
4. **Token Expiry** - Automatic token refresh
5. **Secure Storage** - Sensitive data in SharedPreferences
6. **Input Validation** - Client-side validation

### Authentication Flow

```
User Input (Email/Phone, Password)
        ↓
Validation (Email format, Password strength)
        ↓
API Call to /auth/login
        ↓
Backend Verification
        ↓
Return JWT Token
        ↓
Store Token Locally
        ↓
Update AuthViewModel
        ↓
Navigate to Home Screen
```

### Token Handling

```dart
// Get token for API requests
String? _getToken() {
  final prefs = SharedPreferences.getInstance();
  return prefs.then((p) => p.getString('auth_token'));
}

// Refresh token if expired
Future<String> _refreshToken() async {
  final response = await apiClient.post('/auth/refresh', {});
  final newToken = response['token'];
  
  // Save new token
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('auth_token', newToken);
  
  return newToken;
}

// Add token to requests
Map<String, String> _buildHeaders() {
  final token = _getToken();
  return {
    'Content-Type': 'application/json',
    'Authorization': 'Bearer $token',
  };
}
```

---

## 🎨 Theme & UI Components

### Theme Configuration

**File**: `lib/core/theme/apptheme.dart`

```dart
class ApexTheme {
  // Colors
  static const Color primaryColor = Color(0xFF00D4FF);    // Cyan
  static const Color accentColor = Color(0xFFFF6B00);     // Orange
  static const Color backgroundColor = Color(0xFF0A0E27); // Dark Blue
  static const Color surfaceColor = Color(0xFF1A1F3A);    // Dark Surface
  static const Color successColor = Color(0xFF34C759);    // Green
  static const Color errorColor = Color(0xFFFF3B30);      // Red

  // Dark Theme
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      // ... more theme configuration
    );
  }
}
```

### Custom Widgets

#### Common UI Components
- `GradientButton` - Gradient-styled buttons
- `CustomTextField` - Text input fields
- `LoadingDialog` - Loading indicators
- `ErrorDialog` - Error messages
- `SuccessDialog` - Success messages
- `ReferralCard` - Referral level display
- `StakeCard` - Stake display component
- `EarningsCard` - Earnings summary card

---

## 📊 Data Models

### User Model

```dart
class User {
  final String id;
  final String name;
  final String email;
  final String phone;
  final double balance;
  final String referralCode;
  final String? profileImage;
  final DateTime createdAt;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.balance,
    required this.referralCode,
    this.profileImage,
    required this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      balance: json['balance'].toDouble(),
      referralCode: json['referralCode'],
      profileImage: json['profileImage'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'balance': balance,
      'referralCode': referralCode,
      'profileImage': profileImage,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
```

### Stake Model

```dart
class Stake {
  final String stakeId;
  final double amount;
  final int duration;        // in days
  final double roiPercentage;
  final double expectedReturn;
  final String status;       // active, completed, withdrawn
  final DateTime startDate;
  final DateTime dueDate;

  Stake({
    required this.stakeId,
    required this.amount,
    required this.duration,
    required this.roiPercentage,
    required this.expectedReturn,
    required this.status,
    required this.startDate,
    required this.dueDate,
  });

  // ROI data
  class ROIData {
    final double roiPercentage;
    final String duration;
    final double dailyReturn;
    
    const ROIData({
      required this.roiPercentage,
      required this.duration,
      required this.dailyReturn,
    });
  }
}
```

### Referral Level Model

```dart
class ReferralLevel {
  final int level;
  final int memberCount;
  final double profitShare;
  final double bonus;
  final double totalEarnings;
  final bool isUnlocked;

  ReferralLevel({
    required this.level,
    required this.memberCount,
    required this.profitShare,
    required this.bonus,
    required this.totalEarnings,
    required this.isUnlocked,
  });
}
```

---

## 🛠️ Development Guide

### Adding a New Feature

#### 1. Create Model (if needed)
```dart
// lib/models/feature_model.dart
class Feature {
  final String id;
  final String name;
  
  Feature({required this.id, required this.name});
  
  factory Feature.fromJson(Map<String, dynamic> json) {}
  Map<String, dynamic> toJson() {}
}
```

#### 2. Create Service
```dart
// lib/services/feature_service.dart
class FeatureService {
  final ApiClient apiClient;
  
  FeatureService(this.apiClient);
  
  Future<List<Feature>> fetchFeatures() async {
    final response = await apiClient.get('/features');
    // Parse and return
  }
}
```

#### 3. Create ViewModel
```dart
// lib/viewmodels/feature_view_model.dart
class FeatureViewModel extends ChangeNotifier {
  final FeatureService _service;
  
  List<Feature> _features = [];
  bool _isLoading = false;
  
  List<Feature> get features => _features;
  bool get isLoading => _isLoading;
  
  Future<void> loadFeatures() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      _features = await _service.fetchFeatures();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
```

#### 4. Create Screen/UI
```dart
// lib/Ui/screen/feature_screen.dart
class FeatureScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<FeatureViewModel>(
      builder: (context, viewModel, _) {
        if (viewModel.isLoading) {
          return Center(child: CircularProgressIndicator());
        }
        
        return ListView.builder(
          itemCount: viewModel.features.length,
          itemBuilder: (context, index) {
            final feature = viewModel.features[index];
            return ListTile(title: Text(feature.name));
          },
        );
      },
    );
  }
}
```

#### 5. Update Routes (in main.dart)
```dart
routes: {
  '/feature': (context) => const FeatureScreen(),
}
```

### Code Style Guide

- **Naming**: camelCase for variables, PascalCase for classes
- **Constants**: Use `const` keyword extensively
- **Null Safety**: Use null-aware operators (`?.`, `??`)
- **Comments**: Add comments for complex logic
- **Imports**: Organize imports (dart, flutter, packages, project)

### Debugging

**Enable Debug Logging:**
```bash
flutter run -v
```

**Use Flutter DevTools:**
```bash
flutter pub global activate devtools
flutter devtools
```

**Common Debug Techniques:**
```dart
// Print debugging
print('Debug: $value');

// Debugger breakpoints
debugger();

// Assert conditions
assert(value != null, 'Value cannot be null');
```

---

## 🐛 Troubleshooting

### Common Issues & Solutions

#### 1. "Flutter doctor" shows issues
```bash
# Fix Android SDK issues
flutter doctor --android-licenses

# Fix missing SDKs
flutter doctor
```

#### 2. Dependencies conflict
```bash
# Clear pub cache
flutter pub cache clean

# Reinstall dependencies
rm -rf pubspec.lock
flutter pub get
```

#### 3. Build failures
```bash
# Clean build
flutter clean
flutter pub get
flutter run
```

#### 4. Connection refused (API)
- Check if backend server is running
- Verify API base URL in `api_client.dart`
- Check network connectivity
- Verify HTTPS certificate validity

#### 5. Token expiration issues
- Token automatically refreshes on API call
- Check `SharedPreferences` for stored token
- Clear app data and re-login if issues persist

#### 6. UI rendering issues
- Rebuild Flutter: `flutter pub get && flutter clean`
- Check for layout issues with `flutter inspector`
- Verify theme configuration

#### 7. Image not loading
- Check image path in `pubspec.yaml`
- Verify image assets exist
- Clear app cache

### Debug Commands

```bash
# Analyze code for issues
flutter analyze

# Check project structure
flutter pub outdated

# Run tests
flutter test

# Profile app performance
flutter run --profile

# Generate app size profile
flutter build apk --analyze-size
```

---

## 📞 Support & Contributing

### Getting Help

1. **Documentation Files**:
   - [APEX_PROJECT_README.md](APEX_PROJECT_README.md) - Full project overview
   - [REFERRAL_SYSTEM_README.md](REFERRAL_SYSTEM_README.md) - Referral system details
   - [MVVM_REFACTORING_GUIDE.md](MVVM_REFACTORING_GUIDE.md) - Architecture guide
   - [BONUS_SYSTEM_GUIDE.md](BONUS_SYSTEM_GUIDE.md) - Bonus system details
   - [PROFIT_SHARE_HISTORY_README.md](PROFIT_SHARE_HISTORY_README.md) - Profit share tracking

2. **External Resources**:
   - [Flutter Documentation](https://flutter.dev/docs)
   - [Dart Documentation](https://dart.dev/guides)
   - [Provider Package Docs](https://pub.dev/packages/provider)

### Contributing

1. Create feature branch: `git checkout -b feature/your-feature`
2. Make changes following code style guide
3. Test thoroughly
4. Commit changes: `git commit -m "Add: your feature description"`
5. Push to branch: `git push origin feature/your-feature`
6. Create Pull Request with detailed description

### Code Review Checklist

- [ ] Code follows project style guide
- [ ] No console errors or warnings
- [ ] All tests passing
- [ ] Documentation updated
- [ ] Feature tested on multiple devices
- [ ] Performance verified

---

## 📊 Project Statistics

- **Total Screens**: 15+
- **APIs Integrated**: 20+
- **State Management**: 6 ViewModels
- **Lines of Code**: 5000+
- **Documentation Files**: 6+
- **Supported Platforms**: Android, iOS, Web, macOS, Windows, Linux

---

## 🔄 Version History

### v1.0.0 (Current)
- ✅ Complete authentication system
- ✅ Investment staking module
- ✅ 12-level referral system
- ✅ Mining module
- ✅ P2P transfers
- ✅ Withdrawal system
- ✅ MVVM architecture
- ✅ Provider state management

---

## 📄 License

**Private & Proprietary**

All rights reserved. This project and its contents are confidential and proprietary to APEX Investment Platform.

---

## 👥 Team

- **Project Lead**: APEX Team
- **Development**: Flutter Development Team
- **Design**: UI/UX Design Team
- **Backend**: Backend Development Team

---

## 🎉 Acknowledgments

- Built with [Flutter](https://flutter.dev)
- State management with [Provider](https://pub.dev/packages/provider)
- HTTP client powered by [http](https://pub.dev/packages/http)
- UI Enhanced with custom widgets and Material Design 3

---

<div align="center">

**Made with ❤️ by APEX Team**

Last Updated: February 17, 2026

For more information, visit the project documentation

</div>
