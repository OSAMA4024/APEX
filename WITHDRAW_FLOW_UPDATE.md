# Withdraw Flow Update - OTP Verification Implementation

## Overview
The withdrawal system has been updated to implement a two-step OTP verification process as per the new API requirements.

## Changes Made

### 1. **New Model: `withdrawal_model.dart`**
Created comprehensive model classes to handle the new withdrawal flow:

- **`WithdrawalRequest`**: Encapsulates withdrawal request data
  - `amount`: Withdrawal amount
  - `walletAddress`: Destination wallet address
  - `network`: Network type (BEP20, TRC20, etc.)

- **`WithdrawalData`**: Handles the withdrawal response data
  - `withdrawalId`: Unique withdrawal identifier
  - `amount`: Original amount
  - `systemFee`: Fee charged by system
  - `amountToReceive`: Net amount after fees
  - `walletAddress`: Destination wallet
  - `network`: Selected network
  - `status`: Current status (pending, processing, completed, rejected)
  - `verificationStatus`: OTP verification status
  - `otpExpiresInSeconds`: OTP expiration time (default: 600 seconds)

- **`WithdrawalResponse`**: Wrapper for API responses

### 2. **Updated Service: `withdraw_service.dart`**
Added new method `verifyOtp()` for OTP verification:

```dart
static Future<Map<String, dynamic>> verifyOtp({
  required String withdrawalId,
  required String otp,
  String? token,
})
```

**Features:**
- Validates withdrawal ID and OTP inputs
- Sends POST request to `/api/withdrawals/verify-otp`
- Includes proper error handling for:
  - Network errors
  - Timeout exceptions
  - Authentication failures
  - Server errors
- Returns structured response with success status and message

### 3. **Enhanced UI: `withdraw_screen.dart`**
Updated the withdrawal screen with OTP verification flow:

**New State Variables:**
- `_otpController`: TextEditingController for OTP input
- `_currentWithdrawalId`: Stores the current withdrawal ID pending verification
- `_isVerifyingOtp`: Flag to track OTP verification progress
- `_otpTimeRemaining`: Tracks OTP expiration countdown

**New Methods:**

1. **`_verifyOtp()`**: Handles OTP verification
   - Validates OTP input (6 digits)
   - Calls WithdrawService.verifyOtp()
   - On success: Clears form, updates balance, shows success message
   - On failure: Shows error message

2. **`_showOtpVerificationDialog()`**: Displays OTP verification dialog
   - Shows withdrawal summary details
   - Displays fee breakdown
   - Wallet and network information
   - 6-digit OTP input field
   - Cancel and Verify buttons

3. **`_otpDetailRow()`**: Helper widget for displaying details in the dialog

**Updated Method:**
- **`_submitWithdrawal()`**: Modified to:
  - Extract `withdrawalId` and `otpExpiresInSeconds` from response
  - Store withdrawal ID in state for OTP verification
  - Show OTP verification dialog instead of directly processing
  - Display detailed breakdown before OTP entry

**Updated `dispose()`:**
- Properly disposes `_otpController`

## API Flow

### Step 1: Request Withdrawal
```
POST /api/withdrawals/requestWithdrawal
Body: {
  "amount": 16,
  "walletAddress": "274ry87wrhfusvg87w",
  "network": "BEP20"
}

Response: {
  "message": "Withdrawal request created. Verify OTP sent to your email to continue processing.",
  "data": {
    "withdrawalId": "WD-MO6VCKUH-W6F5U5",
    "amount": 16,
    "systemFee": 0.8,
    "amountToReceive": 15.2,
    "walletAddress": "274ry87wrhfusvg87w",
    "network": "BEP20",
    "status": "pending",
    "verificationStatus": "otp_pending",
    "otpExpiresInSeconds": 600
  }
}
```

### Step 2: Verify OTP
```
POST /api/withdrawals/verify-otp
Body: {
  "withdrawalId": "WD-MO6VCKUH-W6F5U5",
  "otp": "486206"
}

Response: {
  "message": "Withdrawal verified successfully. Processing will begin shortly.",
  "data": { ... }
}
```

## User Experience

1. **User enters withdrawal details**
   - Amount, wallet address, and network selection
   - Validation ensures sufficient balance

2. **Withdrawal request is submitted**
   - API creates withdrawal request
   - System generates and sends OTP to user's email

3. **OTP verification dialog appears**
   - Shows withdrawal summary with fees
   - User enters 6-digit OTP
   - Displays countdown timer for OTP expiration

4. **OTP verification**
   - User clicks "Verify" button
   - System validates OTP with API
   - On success: Clears form, updates balance, shows success message
   - On failure: Shows error and allows retry

5. **Completion**
   - Withdrawal is marked as verified and begins processing
   - User balance is updated
   - Transaction history is refreshed

## Error Handling

The implementation includes comprehensive error handling for:
- Invalid inputs (empty fields, wrong OTP format)
- Network connectivity issues
- Request timeouts
- Authentication failures
- Server errors
- OTP expiration

All errors are displayed to the user with clear, actionable messages.

## Security Features

- OTP validation (6 digits only)
- Withdrawal ID association with OTP
- Token-based authentication
- Error messages don't expose sensitive information
- OTP expiration enforced by server

## Files Modified/Created

1. **Created**: `/lib/models/withdrawal_model.dart`
2. **Modified**: `/lib/services/withdraw_service.dart`
3. **Modified**: `/lib/Ui/screen/withdraw_screen.dart`

## Testing Recommendations

1. Test withdrawal request with valid amount and wallet address
2. Test OTP verification with correct and incorrect OTPs
3. Test OTP expiration handling
4. Test network error scenarios
5. Test balance update after successful withdrawal
6. Test form validation for all input fields
7. Test UI responsiveness in OTP dialog
