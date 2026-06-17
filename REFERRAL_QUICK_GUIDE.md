# Quick Reference Guide - Apex Referral System

## 🚀 Quick Start

### **For UI Integration**

The ReferralLevelsScreen automatically handles all API calls. No additional setup required:

```dart
// Simply navigate to screen
Navigator.push(
  context,
  MaterialPageRoute(builder: (_) => ReferralLevelsScreen()),
);
```

---

## 📊 Key Data Fields

### **From Referral Stats API**

| Field | Type | Display As | Example |
|-------|------|-----------|---------|
| `referralCode` | String | Copy-able referral code | "6f4a00b5" |
| `directReferrals.total` | int | Total Team Members | 21 |
| `directReferrals.active` | int | Active Members (locked coins) | 3 |
| `directReferrals.inactive` | int | Inactive Members | 18 |
| `unlockedLevels.bonus` | int | Unlocked bonus levels (0-6) | 3 |
| `unlockedLevels.profitShare` | int | Unlocked profit levels (0-12) | 3 |
| `levelRequirements.bonus` | Object | Bonus % per level | {1: 9%, 2: 4%, ...} |
| `levelRequirements.profitShare` | Object | Profit share % per level | {1: 10%, 2: 7%, ...} |
| `earnings.totalBonusEarned` | Decimal | Total bonus earned | 3 |
| `earnings.totalProfitShareEarned` | Decimal | Total profit share earned | 0.02 |
| `earnings.totalReferralEarnings` | Decimal | Combined earnings | 3.02 |

### **From Bonus History API**

| Field | Type | Usage | Example |
|-------|------|-------|---------|
| `bonuses[].investmentAmount` | int | Amount user locked | 100 |
| `bonuses[].bonusPercentage` | int | Percentage applied | 3 (for level 3) |
| `bonuses[].bonusAmount` | Decimal | **Final earned amount** (ApexCoins) | 3 |
| `bonuses[].level` | int | Which level in chain | 1-6 |
| `bonuses[].activeDirectReferralsAtTime` | int | Active referrals required | 3 |
| `summary.totalBonusEarned` | Decimal | Total from all bonuses | 3 |
| `summary.levelBreakdown` | Array | Bonus totals per level | [{_id: 3, totalAmount: 3}] |

### **From Profit Share History API**

| Field | Type | Usage | Example |
|-------|------|-------|---------|
| `profitShares[].roiAmount` | Decimal | Base ROI amount | 0.2 |
| `profitShares[].sharePercentage` | int | Percentage applied | 6 (for level 3) |
| `profitShares[].shareAmount` | Decimal | **Final earned amount** (ApexCoins) | 0.012 |
| `profitShares[].level` | int | Which level in chain | 1-12 |
| `profitShares[].activeDirectReferralsAtTime` | int | Active referrals at time | 3 |
| `summary.totalProfitShareEarned` | Decimal | Total from all shares | 0.02 |
| `summary.totalTransactions` | int | Number of profit share entries | 2 |
| `summary.levelBreakdown` | Array | Share totals per level | [{_id: 3, totalAmount: 0.024}] |

---

## 🔄 Data Binding Example

```dart
// Extract and bind referral code
final referralCode = _extractReferralCode(_referralStats);
// UI displays: "APEX123ABC"

// Extract and bind total earnings
final rewards = totalBonusEarned + totalProfitShareEarned;
// UI displays: "2300 Apex Tokens"

// Extract and bind unlocked levels
final unlocked = unlockedBonusLevels + unlockedProfitShareLevels;
// UI displays: "5/12 Unlocked"
```

---

## � Bonus & Profit Share Percentages

### **One-Time Bonus (Referral Bonus)**
Earned when downline locks (stakes) ApexCoins

| Level | Percentage | Example |
|-------|------------|---------|
| 1 (Direct) | 9% | Lock 100 → +9 ApexCoins |
| 2 | 4% | Lock 100 → +4 ApexCoins |
| 3 | 3% | Lock 100 → +3 ApexCoins |
| 4 | 2% | Lock 100 → +2 ApexCoins |
| 5 | 1% | Lock 100 → +1 ApexCoins |
| 6 | 1% | Lock 100 → +1 ApexCoins |

**Max Levels:** 6
**Trigger:** When user locks ApexCoins
**Requirement:** Upline must have minimum active direct referrals for each level

---

### **Daily Referral Bonus (Profit Share)**
Earned daily based on downline's daily profits

| Level | Percentage | Example |
|-------|------------|---------|
| 1 (Direct) | 10% | +20 profit → +2 ApexCoins |
| 2 | 7% | +20 profit → +1.4 ApexCoins |
| 3 | 6% | +20 profit → +1.2 ApexCoins |
| 4 | 5% | +20 profit → +1 ApexCoins |
| 5 | 2% | +20 profit → +0.4 ApexCoins |
| 6 | 1% | +20 profit → +0.2 ApexCoins |
| 7 | 1% | +20 profit → +0.2 ApexCoins |
| 8 | 0.5% | +20 profit → +0.1 ApexCoins |
| 9 | 0.5% | +20 profit → +0.1 ApexCoins |
| 10 | 0.5% | +20 profit → +0.1 ApexCoins |
| 11 | 0.5% | +20 profit → +0.1 ApexCoins |
| 12 | 0.5% | +20 profit → +0.1 ApexCoins |

**Max Levels:** 12
**Trigger:** When user claims daily profits
**Frequency:** Daily (recurring)
**Requirement:** Upline must have minimum active direct referrals for each level

---

## �💡 Understanding Active Direct Referrals

**What are "active direct referrals"?**
Users in your direct referral chain who have locked (staked) ApexCoins

**Why does it matter?**
- To receive a bonus, your upline must have enough active referrals for that level
- More active referrals = higher level bonuses unlocked

**Example:**
```
You (Level 0)
└─ User A (Level 1) - 5 active referrals ✅ Unlocked up to level 5
   └─ User B (Level 2) - 2 active referrals ⚠️ Only unlocked up to level 2
      └─ User C (Level 3) - 0 active referrals ❌ No bonus at this level
```

---

## 🔄 Data Field Reference for Developers

### **Bonus History Entry Structure**
```dart
{
  "investmentAmount": 100,           // Amount user locked
  "bonusPercentage": 3,              // % for this level (3%)
  "bonusAmount": 3,                  // FINAL AMOUNT EARNED
  "level": 3,                        // Position in referral chain
  "activeDirectReferralsAtTime": 3,  // How many active referrals upline had
  "fromUserId": {
    "fullName": "User Name",         // Who made the payment
    "email": "email@example.com"
  },
  "createdAt": "2026-02-09T08:27:01.451Z"
}
```

### **Profit Share Entry Structure**
```dart
{
  "roiAmount": 0.2,                  // Daily profit amount
  "sharePercentage": 6,              // % for this level (6%)
  "shareAmount": 0.012,              // FINAL AMOUNT EARNED
  "level": 3,                        // Position in referral chain
  "activeDirectReferralsAtTime": 3,  // How many active referrals upline had
  "fromUserId": {
    "fullName": "User Name",
    "email": "email@example.com"
  },
  "claimDate": "2026-02-12T10:44:31.950Z"
}
```

---

## ⚠️ Common Issues & Solutions

### **Issue: Screen shows "Loading..." indefinitely**
**Solution:** Check network connectivity and verify token validity
```dart
final token = await ApiClient.getToken();
print('Token exists: ${token != null && token.isNotEmpty}');
```

### **Issue: Rewards show 0**
**Solution:** Check if you have bonuses/profit shares. Debug steps:
```dart
// Check bonus history
print('Bonus summary: ${_bonusHistory['summary']}');
print('Bonus earned: ${_extractTotalBonusEarned(_bonusHistory)}');

// Check profit share history
print('Profit summary: ${_profitShareHistory['summary']}');
print('Profit earned: ${_extractTotalProfitShareEarned(_profitShareHistory)}');

// Check if arrays are empty
print('Has bonuses: ${(_bonusHistory['bonuses'] as List?)?.isNotEmpty ?? false}');
print('Has shares: ${(_profitShareHistory['profitShares'] as List?)?.isNotEmpty ?? false}');

// Reason could be:
// 1. No downline has locked coins yet (no bonuses)
// 2. No daily profits claimed yet (no profit shares)
// 3. You don't meet minimum active referrals for higher levels
```

### **Issue: Levels don't update**
**Solution:** Levels unlock based on your active direct referrals. Check:
```dart
// Get unlocked levels from referralStats
final unlockedBonusLevels = _referralStats['unlockedLevels']?['bonus'] ?? 0;
final unlockedProfitShareLevels = _referralStats['unlockedLevels']?['profitShare'] ?? 0;

// Get your active direct referrals
final activeReferrals = _referralStats['directReferrals']?['active'] ?? 0;
print('Active referrals: $activeReferrals');
print('Bonus levels unlocked: $unlockedBonusLevels');
print('Profit share levels unlocked: $unlockedProfitShareLevels');

// To unlock more levels:
// 1. Invite more people (get more direct referrals)
// 2. Help them lock coins (make them "active")
// 3. Wait for backend to recalculate your unlocked levels
```

---

## 🔐 Authentication

Always ensure token is available:

```dart
final token = await ApiClient.getToken();

if (token == null || token.isEmpty) {
  // Handle: User needs to login
  return;
}

// Make API call
final result = await TransactionService.fetchReferralStats(token: token);
```

---

## 📱 UI States

### **1. Loading State**
- User sees screen loading
- All data sections show skeleton/placeholder
- Managed by internal state, not visible in current UI

### **2. Success State**
- All data displays correctly
- Referral code copyable
- Levels update dynamically

### **3. Error State**
- Check logs for actual error message
- Verify network connection
- Re-navigate to trigger fresh load

---

## 🧮 Calculations Done in UI

```dart
// Total Earnings
totalRewards = totalBonusEarned + totalProfitShareEarned

// Max Levels
maxLevels = profitShareUnlocked > 0 ? 12 : 6

// Total Unlocked
totalUnlocked = (bonusUnlocked + profitShareUnlocked).clamp(0, maxLevels)
```

---

## 📋 Methods Reference

### **Public API Methods**

```dart
// In TransactionService
static Future<Map<String, dynamic>> fetchReferralStats({required String token})
static Future<Map<String, dynamic>> fetchBonusHistory({required String token})
static Future<Map<String, dynamic>> fetchProfitShareHistory({required String token})
```

### **Private Helper Methods**

```dart
// In ReferralLevelsScreen
String _extractReferralCode(Map<String, dynamic> stats)
int _extractTotalUsers(Map<String, dynamic> stats)
Map<String, int> _extractUnlockedLevels(Map<String, dynamic> stats)
int _extractTotalBonusEarned(Map<String, dynamic> bonusHistory)
int _extractTotalProfitShareEarned(Map<String, dynamic> profitShareHistory)
int _parseInt(dynamic value)
```

---

## 🔗 Related Services

```dart
// Token Management
ApiClient.getToken()           // Get stored auth token
ApiClient.authHeaders()        // Get headers with token
ApiClient.saveToken()          // Save token (done after login)

// User Details
TransactionService.fetchUserDetails() // Get individual user data
```

---

## 📡 API Endpoints

| Method | Endpoint | Purpose |
|--------|----------|---------|
| GET | `/api/users/referralStats` | Referral statistics + level requirements |
| GET | `/api/users/bonusHistory` | One-time bonus history |
| GET | `/api/users/profitShareHistory` | Daily profit share history |

**Base URL:** `https://api.getapextoken.com/api`

---

## 📋 Actual API Response Examples

### **Referral Stats Response**
```json
{
  "message": "Referral statistics retrieved",
  "data": {
    "referralCode": "6f4a00b5",
    "directReferrals": {
      "total": 21,
      "active": 3,
      "inactive": 18
    },
    "unlockedLevels": {
      "bonus": 3,
      "maxBonus": 6,
      "profitShare": 3,
      "maxProfitShare": 12
    },
    "levelRequirements": {
      "bonus": {
        "1": 9, "2": 4, "3": 3, "4": 2, "5": 1, "6": 1
      },
      "profitShare": {
        "1": 10, "2": 7, "3": 6, "4": 5, "5": 2,
        "6": 1, "7": 1, "8": 0.5, "9": 0.5, "10": 0.5,
        "11": 0.5, "12": 0.5
      }
    },
    "earnings": {
      "totalBonusEarned": 3,
      "totalProfitShareEarned": 0.02,
      "totalReferralEarnings": 3.02
    }
  }
}
```

### **Bonus History Response**
```json
{
  "message": "Bonus history retrieved",
  "data": {
    "bonuses": [
      {
        "_id": "69899a55c4e3ebda7a0cb413",
        "userId": "6984a86799a9708a6b9f0688",
        "fromUserId": {
          "_id": "69899715c4e3ebda7a0cb36a",
          "fullName": "Hanzala Khattak 1",
          "email": "m.hanzalakhattak47@gmail.com"
        },
        "investmentAmount": 100,
        "bonusPercentage": 3,
        "bonusAmount": 3,
        "level": 3,
        "activeDirectReferralsAtTime": 3,
        "createdAt": "2026-02-09T08:27:01.451Z"
      }
    ],
    "summary": {
      "totalBonusEarned": 3,
      "totalTransactions": 1,
      "levelBreakdown": [
        {
          "_id": 3,
          "totalAmount": 3,
          "count": 1
        }
      ]
    }
  }
}
```

### **Profit Share History Response**
```json
{
  "message": "Profit share history retrieved",
  "data": {
    "profitShares": [
      {
        "_id": "698daf12f1a8cc108e18e32e",
        "userId": "6984a86799a9708a6b9f0688",
        "fromUserId": {
          "_id": "69899715c4e3ebda7a0cb36a",
          "fullName": "Hanzala Khattak 1",
          "email": "m.hanzalakhattak47@gmail.com"
        },
        "roiAmount": 0.2,
        "sharePercentage": 6,
        "shareAmount": 0.012,
        "level": 3,
        "activeDirectReferralsAtTime": 3,
        "claimDate": "2026-02-12T10:44:31.950Z",
        "createdAt": "2026-02-12T10:44:34.074Z"
      }
    ],
    "summary": {
      "totalProfitShareEarned": 0.02,
      "totalTransactions": 2,
      "levelBreakdown": [
        {
          "_id": 3,
          "totalAmount": 0.024,
          "count": 2
        }
      ]
    }
  }
}
```

---

## 🎨 UI Components Used

- `ReferralLevelsScreen` - Main screen
- `CustomAppBar` - Top navigation bar
- `ElevatedButton` - Actions (Copy, Invite)
- `Container` - Section cards
- `ModalBottomSheet` - Referral details overlay
- `CircularProgressIndicator` - Loading indicator
- `TextField` - Read-only referral code display

---

## ✅ Verification Checklist

Before deploying, verify:

- [ ] All 3 API endpoints return 200 status
- [ ] Token is properly stored and retrieved
- [ ] Network errors show friendly messages
- [ ] Timeout doesn't cause infinite loading
- [ ] Memory doesn't leak on screen disposal
- [ ] Values display in correct format
- [ ] No console errors or warnings

---

## 🐛 Debug Tips

```dart
// Print referral stats
print('Stats: $_referralStats');

// Print bonus history
print('Bonus: $_bonusHistory');

// Print profit share
print('Profit Share: $_profitShareHistory');

// Check if data is loaded
print('Stats loaded: ${_referralStats.isNotEmpty}');
print('Bonus loaded: ${_bonusHistory.isNotEmpty}');
print('Profit loaded: ${_profitShareHistory.isNotEmpty}');

// Print calculated values
print('Total Team: ${_extractTotalUsers(_referralStats)}');
print('Total Bonus: ${_extractTotalBonusEarned(_bonusHistory)}');
print('Total Profit: ${_extractTotalProfitShareEarned(_profitShareHistory)}');
print('Total Rewards: ${totalBonusEarned + totalProfitShareEarned}');
print('Unlocked Levels: $totalUnlocked/$maxLevels');

// Print detailed breakdown
print('Active referrals: ${_referralStats['directReferrals']?['active']}');
print('Bonus levels: ${_referralStats['unlockedLevels']?['bonus']}');
print('Profit levels: ${_referralStats['unlockedLevels']?['profitShare']}');
print('Bonus summary: ${_bonusHistory['summary']}');
print('Profit summary: ${_profitShareHistory['summary']}');
```

---

## 📞 Integration Support

**Questions?**
1. Check `REFERRAL_SYSTEM_README.md` for detailed documentation
2. Review API response format in this guide
3. Verify all required fields in backend response
4. Check network logs for actual API payloads

**Version:** 1.0
**Status:** Production Ready ✅
