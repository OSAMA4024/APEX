# Referral & Levels Screen - API Documentation

## Overview
The Referral & Levels Screen displays a user's referral network across 12 levels with member counts, earnings, and detailed user information. It integrates **4 API endpoints** working together to provide comprehensive referral data.

---

## API Endpoints

### 1. **GET /api/users/referralStats** (Primary Stats API)

Fetches overall referral statistics including referral code, direct referral count, and earnings data.

#### Request
```http
GET /api/users/referralStats
Authorization: Bearer {token}
```

#### Response (Success)
```json
{
  "success": true,
  "data": {
    "referralCode": "APEX1234",
    "directReferrals": {
      "total": 23
    },
    "unlockedLevels": {
      "bonus": 5
    },
    "earnings": {
      "totalBonusEarned": 305
    },
    "recentActivity": {
      "bonuses": [...],
      "profitShares": [...]
    }
  }
}
```

#### Data Map
| Field | Type | Usage | Purpose |
|-------|------|-------|---------|
| `referralCode` | String | Referral Code Section | Share code for inviting friends |
| `directReferrals.total` | Int | Stats Card ("Total Team") | Count of all direct referrals (23) |
| `unlockedLevels.bonus` | Int | Level Progress | Number of unlocked levels |
| `earnings.totalBonusEarned` | Int | Stats Card ("Commission") | Total earnings from referrals |

#### Screen Usage
- **Referral Code Display**: Shows user's unique referral code with copy-to-clipboard feature
- **Total Team Stat**: "23 Members" - aggregate count of all direct referrals
- **Commission Stat**: "305 Apex" - total bonus earned (fallback if bonusHistory API fails)

---

### 2. **GET /api/users/referralLevels** (Level Details API)

Fetches detailed structure of referral levels with member counts and user arrays for each level.

#### Request
```http
GET /api/users/referralLevels
Authorization: Bearer {token}
```

#### Response (Success)
```json
{
  "success": true,
  "data": {
    "levels": {
      "level1": {
        "count": 12,
        "users": [
          {
            "id": "user123",
            "fullName": "John Doe",
            "email": "john@example.com",
            "isActive": true,
            "lockedApexCoins": 100,
            "createdAt": "2025-10-15T14:30:00Z"
          },
          ...
        ]
      },
      "level2": {
        "count": 6,
        "users": [...]
      },
      "level3": {
        "count": 3,
        "users": [...]
      },
      "level4": {
        "count": 1,
        "users": [...]
      },
      "level5": {
        "count": 0,
        "users": []
      }
    }
  }
}
```

#### Level Structure
| Level | Count | Users | Share | Unlock Condition |
|-------|-------|-------|-------|------------------|
| Level 1 | 12 | Direct Referrals | 20% | Always available |
| Level 2 | 6 | Refs of Refs | 7% | ≥1 Level 1 member |
| Level 3 | 3 | Deep Network | 6% | ≥1 Level 2 member |
| Level 4 | 1 | Extended | 5% | ≥1 Level 3 member |
| Level 5 | 0 | Extended | 2% | ≥1 Level 4 member |
| Level 6-12 | 0 | Extended | 0.5-1% | Locked (no users) |

#### User Object Fields
```json
{
  "id": "USER_ID",                    // Unique identifier
  "fullName": "Full Name",            // Display name
  "email": "user@example.com",        // Email address
  "phoneNumber": "1234567890",        // Contact number (optional)
  "isActive": true,                   // Account status
  "lockedApexCoins": 100,             // Locked coins in user account
  "createdAt": "2025-10-15T14:30:00Z" // Join date
}
```

#### Screen Usage
- **Level Cards**: Member counts (Level 1: 12 Members, Level 2: 6 Members, etc.)
- **Level Unlocking**: Determines which levels show as unlocked vs locked
- **Bottom Sheet Modal**: Detailed user list when level card is tapped
- **User Detail Display**: Shows name, email, join date, and locked apex coins

---

### 3. **GET /api/users/bonusHistory** (Bonus Earnings API)

Fetches detailed bonus earning history for referral bonuses.

#### Request
```http
GET /api/users/bonusHistory
Authorization: Bearer {token}
```

#### Response (Success)
```json
{
  "success": true,
  "data": {
    "bonuses": [
      {
        "id": "bonus123",
        "amount": 50,
        "referralLevel": 1,
        "earnedAt": "2025-12-01T10:15:00Z",
        "status": "completed"
      },
      ...
    ],
    "totalEarned": 305
  }
}
```

#### Data Map
| Field | Type | Usage | Purpose |
|-------|------|-------|---------|
| `totalEarned` | Int | Stats Card ("Commission") | Primary source for total earnings display |
| `bonuses[].amount` | Int | History Details | Individual bonus amounts |
| `bonuses[].referralLevel` | Int | History Details | Level where bonus was earned |

#### Screen Usage
- **Commission Stat**: Primary source for "305 Apex" displayed in stats card
- **Fallback Logic**: If referralStats API doesn't have `earnings.totalBonusEarned`, use `bonuses.totalEarned` here

---

### 4. **GET /api/users/profitShareHistory** (Profit Share API)

Fallback API for extracting user data by referral level when referralLevels API lacks data.

#### Request
```http
GET /api/users/profitShareHistory
Authorization: Bearer {token}
```

#### Response (Success)
```json
{
  "success": true,
  "data": {
    "profitShares": [
      {
        "id": "share123",
        "amount": 25,
        "earnedAt": "2025-12-01T10:15:00Z",
        "referralPath": [
          {
            "userId": "user123",
            "level": 1,
            "fullName": "John Doe",
            "email": "john@example.com"
          },
          {
            "userId": "user456",
            "level": 2,
            "fullName": "Jane Smith",
            "email": "jane@example.com"
          }
        ]
      },
      ...
    ]
  }
}
```

#### Screen Usage
- **Fallback Data Source**: Used only if referralLevels API doesn't return level data
- **User Extraction**: Parses `referralPath[].level` to identify users at specific levels
- **Last Resort**: When tapping a level card without referralLevels data

---

## Data Flow Diagram

```
┌─────────────────────────────────────────────────────────────┐
│           Referral & Levels Screen Init                      │
└────────────────────────┬────────────────────────────────────┘
                         │
         ┌───────────────┼───────────────┐
         ▼               ▼               ▼
    ┌─────────┐    ┌─────────┐    ┌──────────────┐
    │ReferralStats│ BonusHistory│ ReferralLevels│
    │ (API 2)  │    │ (API 3) │    │  (API 1)     │
    └────┬────┘    └────┬────┘    └──────┬───────┘
         │              │                │
    [Referral Code] [Commission] [Level Data + Users]
    [Total Team]        ↓              ▼
         │          Bonus              Member Counts
         │          Earned             User Arrays
         │              │                │
         └──────────────┼────────────────┘
                        ▼
                ┌──────────────────┐
                │   UI Rendering   │
                ├──────────────────┤
                │ Stats Cards      │
                │ Level Cards      │
                │ Bottom Sheets    │
                └──────────────────┘
```

---

## Integration Details

### Initialization Flow

```dart
@override
void initState() {
  context.read<ProfileViewModel>().fetchProfile();
  _fetchAllReferralData();  // Calls all 3 APIs in parallel
}

Future<void> _fetchAllReferralData() async {
  await Future.wait([
    _fetchReferralStats(),      // API 2
    _fetchBonusHistory(),       // API 3
    _fetchReferralLevels(),     // API 1
  ]);
}
```

### Data Priority Rules

#### For Member Counts (Level Cards)
1. **Primary**: `_referralLevels['levels']['level{N}']['count']` (API 1)
2. **Fallback**: `_profitShareHistory` extraction (API 4)
3. **Result**: Level 1 shows 12, Level 2 shows 6, etc.

#### For Commission Display
1. **Primary**: `_referralStats['earnings']['totalBonusEarned']` (API 2)
2. **Secondary**: `_bonusHistory['totalEarned']` (API 3)
3. **Result**: "305 Apex" in stats card

#### For Referral Code
1. **Primary**: `_referralStats['referralCode']` (API 2)
2. **Fallback**: `ProfileViewModel.referralCode`
3. **Result**: "APEX1234" displayed with copy button

#### For Level Unlocking
- Check if `_getLevelMemberCount(level) > 0`
- Determines if level card is shown (unlocked) or locked view

### User Detail Fetching

When a level card is tapped:

```dart
Future<void> _fetchUsersForLevel(int level, ...) async {
  // 1. Check if API 1 has level data
  final levels = _referralLevels['levels'];
  final levelData = levels['level$level'];
  
  if (levelData != null && levelData['users'] != null) {
    // Show users from API 1 in bottom sheet
    _showReferralDetails(context, isDark, users);
    return;
  }
  
  // 2. Fallback: Extract from profitShareHistory (API 4)
  // Parse referralPath for matching level users
}
```

---

## Error Handling

### States
| State | Condition | UI Display |
|-------|-----------|-----------|
| **Loading** | API call in progress | CircularProgressIndicator |
| **Error** | API returns failure | Error card with message |
| **Empty** | API succeeds but no data | "No users" placeholder |
| **Loaded** | API returns data | Full UI rendering |

### Recovery
- **Token Missing**: Shows "Authentication required. Please login again."
- **API Failure**: Gracefully falls back to next data source
- **Network Error**: Displays friendly error message in bottom sheet

---

## Key Calculations

### Total Unlocked Levels
```dart
int totalUnlocked = 0;
for (int i = 1; i <= 12; i++) {
  if (_isLevelUnlocked(i)) {  // Checks if _getLevelMemberCount(i) > 0
    totalUnlocked = i;
  } else {
    break;  // Stop at first locked level
  }
}
// Display: "5/12 Unlocked"
```

### Level Unlock Status
```dart
bool _isLevelUnlocked(int level) {
  return _getLevelMemberCount(level) > 0;
}
```

---

## Example Real Data Flow

### Step 1: Fetch APIs
```
referralStats → { "directReferrals": { "total": 23 }, "earnings": { "totalBonusEarned": 305 } }
bonusHistory → { "totalEarned": 305 }
referralLevels → { "level1": { "count": 12, "users": [...] }, "level2": { "count": 6, "users": [...] } }
```

### Step 2: Build UI
```
Stats Cards:
  - "Total Team" card: 23 Members (from API 2)
  - "Commission" card: 305 Apex (from API 3 if available, else API 2)

Level Cards:
  - Level 1: "12 Members" ✓ Unlocked (from API 1)
  - Level 2: "6 Members" ✓ Unlocked (from API 1)
  - Level 3: "0 Members" ✗ Locked (from API 1)
```

### Step 3: User Taps Level 1
```
Bottom Sheet Shows:
  - 12 users from referralLevels['level1']['users']
  - Each showing: Name, Email, Join Date, Locked Apex Coins
```

---

## Testing Checklist

- [ ] Referral code displays and can be copied
- [ ] Total team shows 23 members
- [ ] Commission shows 305 Apex
- [ ] Level 1 shows 12 members (not 23)
- [ ] Level 2 shows 6 members
- [ ] Tapping Level 1 shows 12 users in bottom sheet
- [ ] Each user shows correct locked apex coins amount
- [ ] Levels 5+ show as locked (0 members)
- [ ] "5/12 Unlocked" badge displays correctly
- [ ] Error states show friendly messages
- [ ] App recovers if token expires

---

## API Timeout & Retry

- **Timeout**: 30 seconds per request
- **Retry**: None (handled by TransactionService)
- **Parallel Calls**: All 3 APIs called simultaneously via `Future.wait()`

---

## Dependencies

- **TransactionService**: Handles all API calls with authentication
- **ApiClient**: Token management and HTTP client
- **ProfileViewModel**: Fallback for referral code and profile data

