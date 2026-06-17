# Profit Share (Downchain) API Documentation

## Overview

The Profit Share system allows users to earn income from their downchain network. Users can view available claimable amounts from their referrals at various levels and claim these earnings to their account.

---

## API Endpoints

### 1. Fetch Available Downchain Profit Shares

**Endpoint:** `GET /api/users/availableDownchainProfitShares`

**Method:** `fetchAvailableDownchainProfitShares(token: String)`

**Location:** `lib/services/transaction_service.dart`

**Authentication:** Required (Bearer Token)

**Purpose:** Retrieves all available profit share earnings from downchain referrals with detailed breakdown by referral level.

#### Request
```dart
final result = await TransactionService.fetchAvailableDownchainProfitShares(
  token: token,
);
```

#### Response (Success - 200)
```json
{
  "message": "Available downchain profit shares calculated",
  "data": {
    "totalClaimable": 1.33,
    "details": [
      {
        "downchainUserId": "6984b34824d3f3d534eaed07",
        "downchainUserName": "umer",
        "downchainUserEmail": "umeralialvi1@gmail.com",
        "level": 1,
        "sharePercentage": 10,
        "downchainClaimableAmount": 2.27,
        "uplineShareAmount": 0.23,
        "activeEntries": 2
      },
      {
        "downchainUserId": "6984b4f624d3f3d534eaed33",
        "downchainUserName": "chaudary wasif ali",
        "downchainUserEmail": "chwasifali202034et1st@gmail.com",
        "level": 2,
        "sharePercentage": 7,
        "downchainClaimableAmount": 0.27,
        "uplineShareAmount": 0.02,
        "activeEntries": 1
      }
    ],
    "activeDirectReferrals": 5,
    "unlockedLevels": 5,
    "downchainUsersCount": 5
  }
}
```

#### Response Fields

| Field | Type | Description |
|-------|------|-------------|
| `totalClaimable` | Number | Total amount available for claiming from all referrals |
| `details` | Array | Array of downchain referral details |
| `activeDirectReferrals` | Integer | Number of active direct referrals |
| `unlockedLevels` | Integer | Number of unlocked referral levels |
| `downchainUsersCount` | Integer | Total count of downchain users |

#### Detail Object Fields

| Field | Type | Description |
|-------|------|-------------|
| `downchainUserId` | String | MongoDB ID of the referral user |
| `downchainUserName` | String | Name of the referral user |
| `downchainUserEmail` | String | Email of the referral user |
| `level` | Integer | Referral level (1, 2, 3, etc.) |
| `sharePercentage` | Number | Share percentage for this level |
| `downchainClaimableAmount` | Number | Total claimable from this referral |
| `uplineShareAmount` | Number | Your share amount from this referral |
| `activeEntries` | Integer | Number of active investment entries |

#### Error Responses

**401 Unauthorized**
```json
{
  "success": false,
  "statusCode": 401,
  "message": "Unauthorized. Invalid or expired token."
}
```

**500 Server Error**
```json
{
  "success": false,
  "statusCode": 500,
  "message": "Server error, please try again later"
}
```

**503 Network Error**
```json
{
  "success": false,
  "statusCode": 503,
  "message": "Network error. Please check your internet connection."
}
```

**408 Timeout**
```json
{
  "success": false,
  "statusCode": 408,
  "message": "Request timeout. Please try again."
}
```

---

### 2. Claim Downchain Profit Shares

**Endpoint:** `POST /api/users/claimDownchainProfitShares`

**Method:** `claimDownchainProfitShares(token: String)`

**Location:** `lib/services/transaction_service.dart`

**Authentication:** Required (Bearer Token)

**Purpose:** Claims all available profit share earnings and transfers them to the user's main account.

#### Request
```dart
final result = await TransactionService.claimDownchainProfitShares(
  token: token,
);
```

#### Response (Success - 200/201)
```json
{
  "message": "Downchain profit shares claimed successfully",
  "data": {
    "totalClaimedAmount": 1.33,
    "newAccountBalance": 300.56,
    "totalProfitShareEarned": 1.44,
    "claimDetails": [
      {
        "downchainUserId": "6984b34824d3f3d534eaed07",
        "downchainUserName": "umer",
        "level": 1,
        "sharePercentage": 10,
        "downchainClaimableAmount": 2.27,
        "shareAmount": 0.23,
        "entries": [
          {
            "entryId": "6984cf3bd34804d589b137b6",
            "amount": 50,
            "daysSinceLastClaim": 9,
            "claimableProfit": 1.2
          },
          {
            "entryId": "6986c3d3af0acbad26e0af4f",
            "amount": 50,
            "daysSinceLastClaim": 8,
            "claimableProfit": 1.07
          }
        ]
      }
    ],
    "claimedAt": "2026-02-15T16:02:28.420Z",
    "activeDirectReferrals": 5,
    "unlockedLevels": 5,
    "downchainUsersProcessed": 5
  }
}
```

#### Response Fields

| Field | Type | Description |
|-------|------|-------------|
| `totalClaimedAmount` | Number | Total amount claimed in this transaction |
| `newAccountBalance` | Number | Updated main account balance after claim |
| `totalProfitShareEarned` | Number | Cumulative total earned from profit shares |
| `claimDetails` | Array | Detailed breakdown of claims per referral |
| `claimedAt` | String | ISO timestamp of claim transaction |
| `activeDirectReferrals` | Integer | Current active direct referrals |
| `unlockedLevels` | Integer | Current unlocked levels |
| `downchainUsersProcessed` | Integer | Total users processed in this claim |

#### Claim Detail Object Fields

| Field | Type | Description |
|-------|------|-------------|
| `downchainUserId` | String | Referral user's ID |
| `downchainUserName` | String | Referral user's name |
| `level` | Integer | Referral level |
| `sharePercentage` | Number | Share percentage for this level |
| `downchainClaimableAmount` | Number | Total claimable from this referral |
| `shareAmount` | Number | Actually claimed amount from this referral |
| `entries` | Array | Individual investment entries from this referral |

#### Entry Object Fields

| Field | Type | Description |
|-------|------|-------------|
| `entryId` | String | MongoDB ID of the investment entry |
| `amount` | Number | Investment amount |
| `daysSinceLastClaim` | Integer | Days since last claim on this entry |
| `claimableProfit` | Number | Profit available to claim for this entry |

#### Error Responses

**500 Server Error**
```json
{
  "success": false,
  "statusCode": 500,
  "message": "Server error, please try again later"
}
```

**503 Network Error**
```json
{
  "success": false,
  "statusCode": 503,
  "message": "Network error. Please check your internet connection."
}
```

**408 Timeout**
```json
{
  "success": false,
  "statusCode": 408,
  "message": "Request timeout. Please try again."
}
```

---

## Implementation in HomeScreen

### State Variables

```dart
num totalProfitShareEarned = 0;      // Total earned from profit shares
num totalUnclaimedProfitShare = 0;   // Amount available to claim
int unclaimedProfitShareCount = 0;   // Number of unclaimed entries
```

### Fetching Available Profit Shares

```dart
Future<void> _fetchUnclaimedCounts(String token) async {
  try {
    final unclaimedProfitResult =
        await TransactionService.fetchAvailableDownchainProfitShares(
          token: token,
        ).timeout(
          const Duration(seconds: 8),
          onTimeout: () => {'success': false, 'data': null},
        );
    
    if (unclaimedProfitResult['success'] &&
        unclaimedProfitResult['data'] != null) {
      final unclaimedProfit = unclaimedProfitResult['data'];
      totalUnclaimedProfitShare =
          num.tryParse(
            (unclaimedProfit['totalClaimable'] ?? 0).toString(),
          ) ?? 0;
      
      unclaimedProfitShareCount =
          int.tryParse(
            (unclaimedProfit['downchainUsersCount'] ?? 0).toString(),
          ) ?? 0;
    }
  } catch (e) {
    print('Error fetching profit shares: $e');
  }
}
```

### Claiming Profit Shares

```dart
Future<void> _handleClaimProfitShareTap() async {
  try {
    final token = await ApiClient.getToken();

    if (token == null) {
      _showErrorSnackBar('Authentication required');
      return;
    }

    if (unclaimedProfitShareCount == 0) {
      _showInfoSnackBar('No unclaimed profit shares to claim');
      return;
    }

    if (mounted) {
      setState(() {
        isLoading = true;
      });
    }

    final result = 
        await TransactionService.claimDownchainProfitShares(token: token);

    if (!mounted) return;

    if (result['success']) {
      final data = result['data'] ?? {};
      final totalClaimedAmount = data['totalClaimedAmount'] ?? 0.0;
      final newAccountBalance = data['newAccountBalance'] ?? accountBalance;

      setState(() {
        accountBalance = newAccountBalance;
        totalUnclaimedProfitShare = 0;
        unclaimedProfitShareCount = 0;
        _subtitles[4] = 'No unclaimed Profit Shares';
        isLoading = false;
      });

      _showInfoSnackBar(
        'Successfully claimed \$${totalClaimedAmount.toStringAsFixed(2)}',
      );
    } else {
      setState(() {
        isLoading = false;
      });
      _showErrorSnackBar(
        result['message'] ?? 'Failed to claim profit shares',
      );
    }
  } catch (e) {
    if (mounted) {
      setState(() {
        isLoading = false;
      });
      _showErrorSnackBar('Failed to claim profit shares');
    }
  }
}
```

---

## Deprecated Methods

The following methods are deprecated and maintained for backward compatibility only:

- `fetchUnclaimedProfitShares()` → Use `fetchAvailableDownchainProfitShares()` instead
- `claimProfitShares()` → Use `claimDownchainProfitShares()` instead

These methods now redirect to their new counterparts.

---

## Referral Levels

| Level | Share % | Access |
|-------|---------|--------|
| 1 | 10% | Direct referrals |
| 2 | 7% | Level 1 referrals' referrals |
| 3 | 6% | Level 2 referrals' referrals |
| 4+ | Varies | Deeper levels unlocked |

---

## Key Features

### Downchain Network Benefits
- Earn from multiple levels of referral network
- Real-time breakdown by referral and level
- Track individual entry details
- View historical claims

### Security
- Token-based authentication required
- 10-second request timeout
- Comprehensive error handling
- Network resilience with retry capability

### Data Accuracy
- Daily profit calculations
- Accurate share percentage application
- Entry-level profit tracking
- Balance verification after claim

---

## Error Handling

All API methods follow a consistent error handling pattern:

```dart
if (result['success']) {
  // Handle success
  final data = result['data'];
} else {
  // Handle error
  final errorMessage = result['message'];
  final statusCode = result['statusCode'];
}
```

---

## Updated: February 15, 2026

- ✅ New API endpoints implemented
- ✅ Detailed claim breakdown added
- ✅ Downchain user processing tracked
- ✅ Entry-level profit tracking
- ✅ Backward compatibility maintained
