# Referral Level System - Complete Guide

## Overview
The Apex Investment Project implements a **12-level referral system** that rewards users for building their network. The system combines **Bonus rewards** and **Profit Share earnings** to incentivize team growth.

---

## System Architecture

### Data Sources
The level system fetches data from three API endpoints:

1. **`/api/users/referralStats`** - Referral statistics and unlock status
2. **`/api/users/bonusHistory`** - Bonus earnings from referrals
3. **`/api/users/profitShareHistory`** - Profit share from downline investments

### Key Components
- **Screen**: `ReferralLevelsScreen` (referrellevel.dart)
- **Services**: `TransactionService`, `ApiClient`
- **View Model**: `ProfileViewModel`
- **Theme**: `AppColors`

---

## Level Structure

### Total Levels: 12
- **Levels 1-6**: Basic Bonus Levels
- **Levels 7-12**: Extended Profit Share Levels (unlocked with deep network)

### Maximum Unlocked Levels Calculation
```dart
final maxLevels = unlockedProfitShareLevels > 0 ? 12 : 6;
```
- If profit share is unlocked → 12 total levels
- If only bonus is available → 6 total levels

---

## Reward Percentages by Level

| Level | Type | Profit Share % | Bonus % | Description |
|-------|------|----------------|---------|-------------|
| **1** | Unlocked | 20% | 10% | Direct Referrals |
| **2** | Locked | 7% | 4% | Indirect Network |
| **3** | Locked | 6% | 3% | Deep Network |
| **4** | Locked | 5% | 2% | Extended Network |
| **5** | Locked | 2% | 1% | Extended Network |
| **6** | Locked | 1% | 1% | Extended Network |
| **7** | Locked | 1% | 0% | Deep Network |
| **8** | Locked | 0.5% | 0% | Deep Network |
| **9** | Locked | 0.5% | 0% | Deep Network |
| **10** | Locked | 0.5% | 0% | Deep Network |
| **11** | Locked | 0.5% | 0% | Deep Network |
| **12** | Locked | 0.5% | 0% | Deep Network |

---

## How Levels Work

### 1. Level Unlocking
Levels are unlocked based on network growth tracked by the backend:

```dart
final unlockedBonusLevels = stats['unlockedLevels']['bonus'];
final unlockedProfitShareLevels = stats['unlockedLevels']['profitShare'];
final totalUnlocked = (unlockedBonusLevels + unlockedProfitShareLevels).clamp(0, maxLevels);
```

**Display Logic:**
- If `totalUnlocked >= 2` → Show Level 2 as unlocked
- If `totalUnlocked >= 3` → Show Level 3 as unlocked
- Otherwise → Show locked level card with percentages

### 2. Level User Fetching
When a user taps on an unlocked level:

```dart
onTap: () {
  setState(() { _selectedLevel = level; });
  _fetchUsersForLevel(level, context, isDark);
}
```

**Process:**
1. Sets the selected level
2. Calls `_fetchUsersForLevel()` which:
   - Fetches profit share history
   - Extracts users from `referralPath` array
   - Filters users by level number
   - Displays users in a bottom sheet modal

### 3. Referral Path Structure
Each profit share transaction contains a referral path showing the chain:

```dart
{
  "fromUserId": { "fullName": "John Doe" },
  "referralPath": [
    { "userId": "123", "fullName": "User A", "level": 1 },
    { "userId": "456", "fullName": "User B", "level": 2 },
    { "userId": "789", "fullName": "User C", "level": 3 }
  ],
  "transactions": [
    {
      "level": 1,
      "roiAmount": 100.00,
      "sharePercentage": 20,
      "shareAmount": 20.00,
      "isClaimed": true,
      "claimDate": "2026-02-01"
    }
  ]
}
```

---

## Earnings Calculation

### Total Commission (Apex Tokens)
```dart
final totalBonusEarned = bonusHistory['summary']['totalBonusEarned'];
final totalProfitShareEarned = profitShareHistory['summary']['totalProfitShareEarned'];
final totalApexCoins = totalBonusEarned + totalProfitShareEarned;
```

### Profit Share Breakdown
Each transaction shows:
- **Level**: Which level of the referral chain
- **ROI Amount**: The base ROI from the referred user
- **Share Percentage**: The % earned at that level
- **Share Amount**: Calculated earnings (ROI × Share %)
- **Status**: Claimed or Pending

**Example:**
```
Level 1 • 20% Share
ROI: 100.00 → Earned: $20.00
Status: Claimed
```

---

## User Interface Elements

### 1. Referral Code Section
- **Display**: User's unique referral code
- **Action**: Copy button → Copies to clipboard
- **Source**: `_referralStats['referralCode']` or `ProfileViewModel.referralCode`

### 2. Stats Cards
**Total Team:**
- Shows direct referrals count from `stats['directReferrals']['total']`

**Commission:**
- Shows total Apex Tokens earned (bonus + profit share)
- Highlighted in primary color

### 3. Level Cards

#### Unlocked Level Card
```dart
_levelCard(
  isDark,
  icon: Icons.groups,
  title: "Level 1",
  subtitle: "Direct Referrals",
  members: "5 Members",
  share: "0%",
  onTap: () => _fetchUsersForLevel(1)
)
```
- **Interactive**: Tappable to view members
- **Visual**: Primary color highlight
- **Info**: Shows member count and share percentage

#### Locked Level Card
```dart
_lockedLevel(isDark, "Level 4", "5%", "2%")
```
- **Visual**: Lock icon with border
- **Info**: Shows Profit Share % and Bonus %
- **Style**: Grayed out appearance

### 4. Progress Indicator
Shows unlocked levels:
```
3/12 Unlocked
● ● ● ○ ○ ○ ○ ○ ○ ○ ○ ○
```
- Filled circles = unlocked
- Empty circles = locked

### 5. Bottom Sheet - Level Details
Displays when tapping an unlocked level:
- **Header**: Level number and icon
- **Content**: List of users in that level
- **User Card**: Name, email/phone, Apex Tokens, join date

---

## Data Flow Diagram

```
┌─────────────────────────────────────────────┐
│         ReferralLevelsScreen                │
│              (initState)                    │
└────────────────┬────────────────────────────┘
                 │
                 ├── fetchProfile()
                 │
                 └── _fetchAllReferralData()
                     │
                     ├── _fetchReferralStats()
                     │   └── GET /api/users/referralStats
                     │       • referralCode
                     │       • directReferrals.total
                     │       • unlockedLevels.bonus
                     │       • unlockedLevels.profitShare
                     │
                     ├── _fetchBonusHistory()
                     │   └── GET /api/users/bonusHistory
                     │       • summary.totalBonusEarned
                     │
                     └── _fetchProfitShareHistory()
                         └── GET /api/users/profitShareHistory
                             • profitShares[]
                             • summary.totalProfitShareEarned
                             • summary.claimed/unclaimed

┌─────────────────────────────────────────────┐
│      User Taps Level Card                   │
└────────────────┬────────────────────────────┘
                 │
                 └── _fetchUsersForLevel(level)
                     │
                     └── Extract users from profitShares.referralPath
                         where user.level == selectedLevel
                         │
                         └── _showReferralDetails()
                             • Display bottom sheet
                             • Show filtered users
                             • Show user details
```

---

## Key Methods

### Level Unlocking Logic
```dart
if (totalUnlocked >= 2)
  _levelCard(...) // Show unlocked
else
  _lockedLevel(...) // Show locked
```

### User Extraction
```dart
// From profit share history
for (var share in profitShares) {
  final referralPath = share['referralPath'];
  for (var pathItem in referralPath) {
    if (pathItem['level'] == selectedLevel) {
      levelUsers.add(pathItem);
    }
  }
}
```

### Member Count Display
Currently shows `totalUsersFromStats` for all levels. This counts only direct referrals.

---

## State Management

### Loading States
- `_isReferralLoading`: Loading referral users
- `_isStatsLoading`: Loading referral stats
- `_isBonusLoading`: Loading bonus history
- `_isProfitShareLoading`: Loading profit share history

### Error Handling
```dart
if (_referralError != null)
  _errorCard(isDark, _referralError!)
```
Displays error messages for failed API calls.

### Data Caching
```dart
String _lastReferralKey = '';

bool _shouldFetchReferralUsers(List<String> ids) {
  final key = ids.join(',');
  if (_lastReferralKey == key && _referralUsers.length == ids.length) {
    return false; // Already fetched
  }
  return true; // Need to fetch
}
```

---

## User Journey

### Step 1: Screen Load
1. App opens `ReferralLevelsScreen`
2. Three API calls execute in parallel:
   - Referral stats
   - Bonus history  
   - Profit share history
3. UI displays loading state

### Step 2: Data Display
1. Referral code shown with copy button
2. Total team count displayed
3. Total commission (Apex Tokens) displayed
4. Levels 1-3 shown (based on unlock status)
5. Levels 4-12 shown as locked

### Step 3: View Level Details
1. User taps on an unlocked level card
2. App fetches profit share history
3. Extracts users for that specific level
4. Bottom sheet displays with:
   - Level header
   - List of users
   - User details (name, contact, tokens, join date)

### Step 4: Share Referral Code
1. User taps "Copy" button
2. Referral code copied to clipboard
3. SnackBar confirmation shown
4. User can share via messaging apps

---

## Performance Optimizations

### Parallel API Calls
```dart
await Future.wait([
  _fetchReferralStats(),
  _fetchBonusHistory(),
  _fetchProfitShareHistory(),
]);
```
All three APIs load simultaneously for faster data retrieval.

### Conditional Rendering
Only unlocked levels render interactive cards, reducing widget tree complexity.

### Token Formatting
```dart
final decimals = shareAmount.abs() < 1 ? 4 : 2;
```
Adaptive decimal places for better readability.

---

## Visual Design

### Color Scheme
- **Primary**: Action buttons, highlights
- **Success**: Claimed transactions  
- **Text Secondary**: Subtitles, descriptions
- **Surface Dark**: Card backgrounds (dark mode)
- **Background Dark**: Screen background

### Card Styles
- **Unlocked Level**: Solid border, clickable, icon highlighted
- **Locked Level**: Dashed border, lock icon, grayed percentages
- **User Card**: Avatar, name, contact, earnings badge

### Icons
- `Icons.groups` - Level 1 (Direct)
- `Icons.diversity_3` - Level 2 (Indirect)
- `Icons.hub` - Level 3 (Deep Network)
- `Icons.lock` - Locked levels

---

## Error Scenarios

### No Referrals
```dart
if (_referralUsers.isEmpty)
  // Show "No users found" message
```

### API Failure
```dart
if (token == null)
  _referralError = 'Authentication required. Please login again.';
```

### Network Error
```dart
catch (e) {
  _referralError = 'Failed to load users.';
}
```

---

## Future Enhancements

### Potential Improvements
1. **Level-specific member counts**: Track actual members per level
2. **Real-time updates**: WebSocket for live referral notifications
3. **Achievements**: Badges for unlocking levels
4. **Analytics**: Graphs showing team growth over time
5. **Filters**: Sort users by earnings, join date, activity
6. **Search**: Find specific users in your network
7. **Export**: Download referral data as CSV/PDF

---

## Technical Notes

### Dependencies
```yaml
dependencies:
  flutter: sdk
  provider: ^6.x.x # State management
```

### Services Used
- `ApiClient.getToken()` - Authentication
- `TransactionService.fetchReferralStats()`
- `TransactionService.fetchBonusHistory()`
- `TransactionService.fetchProfitShareHistory()`
- `TransactionService.fetchUserDetails()`

### Navigation
```dart
Navigator.push(context, MaterialPageRoute(
  builder: (context) => ReferralLevelsScreen(),
));
```

---

## Troubleshooting

### Issue: Levels not unlocking
**Check:** Backend API response for `unlockedLevels` object

### Issue: Users not showing
**Check:** `profitShareHistory` contains `referralPath` arrays

### Issue: Referral code not copying
**Check:** Clipboard permissions in AndroidManifest.xml / Info.plist

### Issue: Loading infinitely
**Check:** API token validity and network connection

---

## Summary

The **Referral Level System** is a sophisticated 12-tier network marketing structure that:

✅ **Rewards** users with bonuses and profit shares  
✅ **Tracks** multi-level referral chains  
✅ **Visualizes** team growth and earnings  
✅ **Motivates** users to build deep networks  
✅ **Provides** transparency with detailed transaction history

The system progressively unlocks deeper levels as users grow their team, with diminishing but ongoing rewards up to 12 levels deep.

---

**Last Updated**: February 13, 2026  
**Version**: 1.0  
**File**: lib/Ui/screen/referrellevel.dart
