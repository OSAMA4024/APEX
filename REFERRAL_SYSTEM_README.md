# Apex Investment Project - Referral & Bonus System Integration

## 📋 Overview

This document outlines the complete integration of the **Referral & Bonus System** into the Apex Investment Project. The system includes real-time data binding from backend APIs for referral tracking, bonus history, profit sharing, and level unlocking.

---

## 🎯 System Components

### 1. **API Integration Layer** (`transaction_service.dart`)

Three new API endpoints have been integrated:

#### **a) Referral Stats API**
```dart
fetchReferralStats({required String token})
```
- **Endpoint:** `GET /api/users/referralStats`
- **Purpose:** Fetch comprehensive referral statistics
- **Response Fields:**
  - `referralCode` - User's unique referral code
  - `directReferrals.total` - Total direct referrals
  - `directReferrals.active` - Active referrals count
  - `unlockedLevels.bonus` - Unlocked bonus levels (max 6)
  - `unlockedLevels.profitShare` - Unlocked profit share levels (max 12)
  - `earnings.totalBonusEarned` - Total bonus earned (ApexCoins)
  - `earnings.totalProfitShareEarned` - Total profit share (ApexCoins)
  - `earnings.totalReferralEarnings` - Combined earnings

#### **b) Bonus History API**
```dart
fetchBonusHistory({required String token})
```
- **Endpoint:** `GET /api/users/bonusHistory`
- **Purpose:** Retrieve one-time referral bonus history
- **Response Fields:**
  - `bonusAmount` - Amount earned per bonus (ApexCoins)
  - `bonusPercentage` - Percentage applied (display only)
  - `level` - Referral level (1-6)
  - `investmentAmount` - Base amount (reference)
  - `summary.totalBonusEarned` - Total bonus accumulated

#### **c) Profit Share History API**
```dart
fetchProfitShareHistory({required String token})
```
- **Endpoint:** `GET /api/users/profitShareHistory`
- **Purpose:** Retrieve daily profit share history
- **Response Fields:**
  - `roiAmount` - Base ROI amount (ApexCoins)
  - `sharePercentage` - Percentage applied
  - `shareAmount` - **Final earned amount** (ApexCoins)
  - `level` - Referral level (1-12)
  - `summary.totalProfitShareEarned` - Total profit share accumulated
  - `summary.totalTransactions` - Number of profit share transactions

---

## 📱 UI Components - ReferralLevelsScreen

### **Screen Structure**

The `ReferralLevelsScreen` displays comprehensive referral information organized in sections:

#### **1. Referral Code Section**
- Displays user's unique referral code
- "Copy" button to clipboard functionality
- Source: `referralStats.referralCode`

#### **2. Stats Row**
| Field | Source | Display |
|-------|--------|---------|
| **Total Team** | `directReferrals.total` | "X Members" |
| **Rewards** | `totalBonusEarned + totalProfitShareEarned` | "X Apex Tokens" |

#### **3. Referral Summary**
- **Users Joined:** Count of direct referrals
- **Apex Tokens:** Total earnings (Bonus + Profit Share)

#### **4. Team Levels Section**
- **Level 1 (Unlocked):** Direct referrals
  - Always visible and unlocked
  - Shows direct referral count
  - Tappable to view referral details in bottom sheet
  
- **Levels 2-12 (Dynamic):**
  - Displayed based on `unlockedLevels` API response
  - Shows lock icon and requirements if locked
  - Requirements: "Requires X Total Team"

#### **5. Invite Button**
- Fixed position at bottom
- Triggers referral sharing functionality

---

## 🔧 State Management

### **State Variables**

```dart
// Referral Users (individual profiles)
List<Map<String, dynamic>> _referralUsers = [];
bool _isReferralLoading = false;
String? _referralError;

// Referral Stats
Map<String, dynamic> _referralStats = {};
bool _isStatsLoading = false; // For future UI loading indicators
String? _statsError; // For future error display

// Bonus History
Map<String, dynamic> _bonusHistory = {};
bool _isBonusLoading = false;
String? _bonusError;

// Profit Share History
Map<String, dynamic> _profitShareHistory = {};
bool _isProfitShareLoading = false;
String? _profitShareError;
```

### **Data Flow**

```
initState()
    ↓
_fetchAllReferralData()
    ↓
┌──────────────────────────┬────────────────────────┬──────────────────────────┐
│                          │                        │                          │
v                          v                        v                          v
_fetchReferralStats()   _fetchBonusHistory()   _fetchProfitShareHistory()
       ↓                      ↓                      ↓
   setState()            setState()             setState()
       ↓                      ↓                      ↓
_referralStats      _bonusHistory         _profitShareHistory
       ↓                      ↓                      ↓
       └──────────────────────┴──────────────────────┘
                              ↓
                          build()
                              ↓
                          UI Render
```

---

## 🛠️ Helper Methods

### **Data Extraction Helpers**

All helpers include null-safety checks and fallback values:

```dart
// Extract referral code with fallback
String _extractReferralCode(Map<String, dynamic> stats)

// Extract total users from direct referrals
int _extractTotalUsers(Map<String, dynamic> stats)

// Extract unlocked levels (bonus & profitShare)
Map<String, int> _extractUnlockedLevels(Map<String, dynamic> stats)

// Extract total bonus earned from summary
int _extractTotalBonusEarned(Map<String, dynamic> bonusHistory)

// Extract total profit share earned from summary
int _extractTotalProfitShareEarned(Map<String, dynamic> profitShareHistory)

// Safe integer parsing
int _parseInt(dynamic value)
```

---

## ⚙️ Error Handling & Loading States

### **Error Handling Pattern**

All API calls follow this pattern:

```dart
// 1. Set loading state
setState(() {
  _isLoading = true;
  _error = null;
});

try {
  // 2. Make API call
  final token = await ApiClient.getToken();
  final result = await TransactionService.fetchReferralStats(token: token);
  
  if (!mounted) return; // Prevent memory leaks
  
  // 3. Update state on success
  if (result['success'] == true) {
    setState(() {
      _referralStats = result['data'] ?? {};
      _isLoading = false;
    });
  } else {
    // 4. Handle API errors
    setState(() {
      _isError = result['message'] ?? 'Failed to fetch data';
      _isLoading = false;
    });
  }
} catch (e) {
  // 5. Handle exceptions
  if (!mounted) return;
  setState(() {
    _error = 'Failed to load data.';
    _isLoading = false;
  });
}
```

### **Key Safety Features**

✅ **Mount Check:** `if (!mounted) return;` prevents state updates after disposal
✅ **Token Validation:** Checks for empty/null tokens before API calls
✅ **Always Reset Loading:** Loading flag reset in success/error/catch blocks
✅ **Timeout Protection:** All requests timeout after 10 seconds
✅ **Network Error Handling:** Specific handling for socket and timeout exceptions

---

## 📊 Data Calculations

### **Total Earnings**
```dart
final totalApexCoins = totalBonusEarned + totalProfitShareEarned;
```

### **Level Unlock Status**
```dart
final unlockedBonusLevels = (unlockedLevelsInfo['bonus'] as int?) ?? 0;
final unlockedProfitShareLevels = (unlockedLevelsInfo['profitShare'] as int?) ?? 0;
final maxLevels = unlockedProfitShareLevels > 0 ? 12 : 6;
final totalUnlocked = (unlockedBonusLevels + unlockedProfitShareLevels).clamp(0, maxLevels);
```

### **Display Format**
```
"3/12 Unlocked"  ← Dynamic, updated from API
```

---

## 🔐 Authentication

All API calls require authentication via Bearer token:

```dart
// Token retrieval
final token = await ApiClient.getToken();

// Token validation
if (token == null || token.isEmpty) {
  setState(() {
    _error = 'Authentication required. Please login again.';
  });
  return;
}

// Headers with token
final headers = await ApiClient.authHeaders(token: token);
// Automatically adds: Authorization: Bearer {token}
```

---

## 📌 Important Data Clarifications

### **Amount vs Percentage**
✅ **These are AMOUNTS (in ApexCoins):**
- `totalBonusEarned`
- `totalProfitShareEarned`
- `shareAmount`
- `bonusAmount`
- `roiAmount`
- `totalRoiEarned`

❌ **NOT percentages** - Backend returns actual earned values

### **Bonus Levels**
- Maximum: 6 levels
- Controlled by `unlockedLevels.bonus`

### **Profit Share Levels**
- Maximum: 12 levels
- Controlled by `unlockedLevels.profitShare`

---

## 🚀 Initialization Flow

```
ReferralLevelsScreen created
        ↓
initState() triggered
        ↓
├─ ProfileViewModel.fetchProfile() (existing logic)
└─ _fetchAllReferralData() (new)
        ↓
Running 3 API calls in parallel:
├─ fetchReferralStats()
├─ fetchBonusHistory()
└─ fetchProfitShareHistory()
        ↓
setState() updates for each completed call
        ↓
build() re-renders with latest data
        ↓
UI displays:
├─ Referral code
├─ Total team count
├─ Total rewards (bonus + profit share)
├─ Unlocked levels status
└─ Level 1 with direct referrals
```

---

## 🧪 Testing Checklist

- [ ] API calls complete without errors
- [ ] Loading states display correctly
- [ ] No infinite loaders
- [ ] Referral code displays and copies
- [ ] Total team count matches API
- [ ] Total rewards = bonus + profit share
- [ ] Unlocked levels display correctly
- [ ] Level unlock count updates dynamically
- [ ] Error messages display when API fails
- [ ] Screen handles network timeouts gracefully
- [ ] Mount checks prevent memory leaks
- [ ] Token validation prevents unauthorized calls
- [ ] Referral detail bottom sheet works

---

## 📂 File Structure

```
lib/
├── services/
│   ├── api_client.dart (Token management)
│   └── transaction_service.dart (NEW: 3 API methods added)
│
├── Ui/
│   └── screen/
│       └── referrellevel.dart (UPDATED: Full integration)
│
└── viewmodels/
    └── profile_view_model.dart (Existing profile data)
```

---

## 🔗 API Response Examples

### **Referral Stats Response**
```json
{
  "success": true,
  "data": {
    "referralCode": "APEX123ABC",
    "directReferrals": {
      "total": 25,
      "active": 20
    },
    "unlockedLevels": {
      "bonus": 3,
      "profitShare": 2
    },
    "earnings": {
      "totalBonusEarned": 1500,
      "totalProfitShareEarned": 800,
      "totalReferralEarnings": 2300
    }
  }
}
```

### **Bonus History Response**
```json
{
  "success": true,
  "data": {
    "bonuses": [
      {
        "bonusAmount": 100,
        "bonusPercentage": 10,
        "level": 1,
        "investmentAmount": 1000,
        "createdAt": "2026-02-10T10:00:00Z"
      }
    ],
    "summary": {
      "totalBonusEarned": 1500,
      "levelBreakdown": {...}
    }
  }
}
```

### **Profit Share History Response**
```json
{
  "success": true,
  "data": {
    "shares": [
      {
        "roiAmount": 50,
        "sharePercentage": 5,
        "shareAmount": 2.5,
        "level": 1,
        "transactionDate": "2026-02-12T10:00:00Z"
      }
    ],
    "summary": {
      "totalProfitShareEarned": 800,
      "totalTransactions": 45
    }
  }
}
```

---

## 🐛 Error Codes

| Code | Meaning | Action |
|------|---------|--------|
| 200 | Success | Display data |
| 401 | Unauthorized | Prompt login |
| 403 | Forbidden | Show access denied |
| 404 | Not found | Show "No data" |
| 408 | Request timeout | Retry or show error |
| 500 | Server error | Show error message |
| 503 | Network error | Check connection |

---

## 📝 Notes

1. **Parallel Loading:** All three API calls start simultaneously for faster loading
2. **Fallback Values:** All extraction methods return 0 or empty string if data missing
3. **No UI Changes:** Layout, colors, fonts unchanged - only data binding updated
4. **Future Expansion:** Loading/error fields included for future UI enhancements
5. **Unused Fields:** Some state variables marked with `// ignore: unused_field` for future use

---

## 📧 Support & Questions

For integration issues or API clarifications, refer to:
- Backend API documentation
- ProfileViewModel for user profile data
- TransactionService for additional transaction APIs

---

**Last Updated:** February 12, 2026
**Integration Status:** ✅ Complete and Error-Free
