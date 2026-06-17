# StakeScreen Update Summary

## Overview
Successfully updated StakeScreen to support the new Apex backend staking & ROI system with multiple staking entries, dynamic penalty calculations, and daily ROI records tracking.

## Backend Rules Implemented

### Staking System
- ✅ Support for multiple staking (lock) entries via `lockedCoinsEntries[]`
- ✅ Each entry tracks: amount, lockStartDate, lockEndDate, status, roiRate
- ✅ User can create multiple stake entries (6-month lock period = 180 days)

### Unstake Rules
- ✅ **< 60 days**: Unstake disabled, shows "Locked" status with countdown
- ✅ **60-89 days**: 25% penalty applied
- ✅ **90-179 days**: 20% penalty applied
- ✅ **180+ days**: 10% penalty applied
- ✅ **7-day processing**: Confirmation dialog displays processing timeline
- ✅ Penalty calculation and final amount preview in dialog

### ROI Data Structure
- ✅ Multiple `lockedEntries[]` rendered as dynamic contract list
- ✅ Daily ROI records tracked in `dailyRecords[]` table
- ✅ Per-entry metrics: daily profit, monthly profit, total earned, days elapsed

## Updated Files

### 1. **lib/models/roi_data.dart** - Complete Refactor
**New Classes Added:**
- `LockedCoinsEntry` - Single staking entry model
  - Fields: id, amount, lockStartDate, lockEndDate, status, roiRate, dailyProfit, monthlyProfit, totalEarned
  - Methods: daysElapsed, remainingDays, isUnstakeAllowed, getUnstakePenalty(), getAmountAfterPenalty()
  - Safe JSON parsing with date handling

- `DailyRoiRecord` - ROI transaction log entry
  - Fields: txNo, stakedTokens, earnedTokens, roiPercent, date
  - Safe JSON parsing for historical data

**Updated RoiData Class:**
- Now wraps arrays: `lockedEntries[]`, `dailyRecords[]`
- Computed properties:
  - `totalLockedAmount` - Sum of all active entries
  - `totalEarned` - Aggregate of all entries' earned tokens
  - `averageRoiRate` - Mean ROI across active entries
  - `totalDailyProfit` - Sum of daily profits
  - `totalMonthlyProfit` - Sum of monthly profits
  - `activeEntries` - Filtered list of active contracts

### 2. **lib/Ui/screen/stake_screen.dart** - Major UI Enhancement

**State Management Updates:**
- Removed: unused `roiRate`, `roiIsActive` variables
- Cleaned state to: `roiData`, `apexCoins`, `lockedApexCoins`, `earningsProgress`

**UI Sections Added:**

1. **Active Contracts Section**
   - `_buildContractsList()` - Dynamic rendering of all active entries
   - `_contractCard()` - Individual contract display showing:
     - Contract ID with status badge (Active/Unlock-pending/Unlocked)
     - ROI % rate
     - Locked amount & lock duration
     - Daily, monthly, and total earned profits
     - Conditional unstake button (disabled < 60 days)

2. **Daily ROI Records Table**
   - `_buildDailyRoiTable()` - DataTable with columns:
     - Transaction Number
     - Staked Tokens
     - Earned Tokens (in USD)
     - ROI %
     - Date
   - Shows last 10 records

3. **Unstake Flow**
   - `_showUnstakeDialog()` - Confirmation with:
     - Original amount
     - Penalty % and amount
     - Final amount user receives (highlighted in green)
     - Processing timeline message
   - `_confirmUnstake()` - API call & state refresh

4. **Stake Dialog Update**
   - `_showLockApexDialog()` - Refreshed with:
     - Current exchange rate display
     - 6-month lock period notice
     - Clean validation

**ROI Badge Enhancement:**
- Shows `averageRoiRate` across all active entries
- Displays "ROI Inactive" when no active stakes

**Progress Bar:**
- Uses first active entry's `daysElapsed / 180`
- Shows progress towards 180-day lock period

### 3. **lib/services/transaction_service.dart** - New Method
**Added `unstakeApexCoins()` method:**
- Endpoint: `POST /api/users/unstakeApexCoins`
- Parameters: amount, entryId, token
- Error handling for all HTTP status codes
- Returns standardized response with success/statusCode/message/data

## UI/UX Features

### Production-Ready Design
✅ Reused existing AppColors, InputBackground, SurfaceDark theme
✅ Consistent card styling with borders and opacity
✅ Status badges with color coding (green=active, orange=pending, red=unlocked)
✅ Loading states and error handling
✅ SnackBar feedback for all user actions

### Data Display
✅ Penalty breakdown in dialog (visual clarity)
✅ Dynamic list rendering (scales with multiple entries)
✅ Table with horizontal scroll for ROI records
✅ Empty states for no contracts and no records

### Business Logic
✅ Automatic disable of unstake button before 60 days
✅ Remaining days countdown in button text
✅ 7-day processing information in dialog
✅ Safe numeric parsing with fallbacks
✅ Null-safe data access throughout

## API Integration

**Endpoints Used:**
1. `GET /api/users/:id` - Fetch user details with roiData object
2. `POST /api/users/lockApexCoins` - Create new staking entry
3. `POST /api/users/unstakeApexCoins` - Initiate unstake request

**Response Handling:**
- Parses roiData.lockedEntries[] array of staking contracts
- Parses roiData.dailyRecords[] array of transaction logs
- Safe type casting and null handling throughout

## Testing Checklist

- [ ] Multiple staking entries display correctly
- [ ] Unstake button disabled before 60 days
- [ ] Penalty calculation correct for each time bracket
- [ ] Daily ROI table shows recent transactions
- [ ] Lock dialog shows current exchange rate
- [ ] Empty states show when no stakes active
- [ ] Progress bar updates with days elapsed
- [ ] ROI badge shows average rate

## Code Quality

✅ No unnecessary variables
✅ Type-safe throughout (cast<>() for lists)
✅ Production-ready error handling
✅ Consistent with existing code style
✅ Safe numeric parsing with _toInt/_toDouble helpers
✅ Null-aware operators where appropriate
✅ Clean separation of concerns (UI, model, service)

## Backwards Compatibility

The update maintains the existing UI structure while extending functionality:
- Same AppBar style
- Same button styling
- Same color scheme
- Same navigation patterns
- Same error messaging

All changes are additive (new features) rather than breaking existing patterns.
