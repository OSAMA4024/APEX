# Profit Share History UI README

## Overview
This document describes how the Profit Share History UI is mapped to the backend API and how loading, empty, and error states are handled. The UI is implemented inside the existing referral screen without changing the app theme, layout system, or business rules.

## Screen Location
- File: lib/Ui/screen/referrellevel.dart
- Section: Profit Share Summary and Profit Share History list

## API Endpoint
- GET /api/users/profitShareHistory

## Response Structure
- data.profitShares: list of profit share transactions
- data.summary: totals and breakdown
- data.pagination: pagination info

## UI Mapping (Profit Share List)
For each item in data.profitShares:
- level -> Label: "Level {level} Profit Share"
- fromUserId.fullName -> Label: "From: {fullName}"
- shareAmount -> Earned amount (currency). This is the final earned amount.
- sharePercentage -> Informational only (percent text)
- roiAmount -> Secondary info (ROI amount)
- claimDate -> Formatted date (fallback to createdAt)

## Summary Section (Top of Profit Share UI)
From data.summary:
- totalProfitShareEarned -> Total Earned
- totalTransactions -> Transactions count
- levelBreakdown -> Optional chips showing level totals and counts

## Loading and Error States
- While fetching: show loading card with spinner
- Error: show error card with backend message
- Empty list: show "No profit share history found"

## Pagination Handling
- data.pagination is read safely but the UI does not paginate yet
- The list renders all items provided by the API

## Implementation Notes
- No backend logic changes
- No UI redesign
- No business rule changes
- Uses existing state management and theme styles
- UI rebuilds only on data changes

## Key Files
- lib/Ui/screen/referrellevel.dart
- lib/services/transaction_service.dart

## Checklist
- Mapping of level and shareAmount is correct
- shareAmount is treated as currency, not percent
- sharePercentage is informational text only
- Loading and error states are stable
- Empty state is handled
