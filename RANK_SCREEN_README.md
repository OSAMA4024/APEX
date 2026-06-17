# Rank Screen README

This document explains the full Rank Screen implementation, including APIs used, data flow, UI sections, state management, parsing, and troubleshooting.

## 1. Scope

The Rank Screen shows:
- Current user rank profile
- Progress toward next rank
- Requirement milestones
- Legs overview with expandable members
- Rewards section (when unlocked)
- Ranking ladder

Primary UI file:
- lib/Ui/screen/rank_screen.dart

Primary ViewModel:
- lib/viewmodels/rank_view_model.dart

Primary service:
- lib/services/rank_service.dart

## 2. Architecture

Pattern used:
- MVVM with Provider

Flow:
- UI reads state from RankViewModel
- RankViewModel fetches and transforms data
- RankService performs network calls
- ApiClient provides token, userId, and auth headers

Provider registration:
- RankViewModel is registered globally in lib/main.dart

Navigation usage:
- RankScreen is one tab in BottomNav at lib/Ui/screen/Bottom_nav_bar_Screen.dart

## 3. APIs Used By Rank Screen

Base URL:
- https://api.getapextoken.com/api/ranks

### 3.1 Get user rank details

- Method: GET
- Endpoint: /user/:userId
- Service method: RankService.fetchUserRank
- Purpose: User profile rank, rank details, progress bar, direct requirement
- Called from: RankViewModel.fetchUserRank

### 3.2 Get legs details

- Method: GET
- Endpoint: /legs/:userId
- Service method: RankService.fetchUserRankLegs
- Purpose: Legs summary, member distribution, completion info for each leg
- Called from: RankViewModel.fetchUserRank

### 3.3 Get all ranks ladder

- Method: GET
- Endpoint: /all
- Service method: RankService.fetchAllRanks
- Purpose: Full rank ladder list for display and comparison
- Called from: RankViewModel.fetchUserRank

### 3.4 Get rewards for user

- Method: GET
- Endpoint: /rewards/:userId
- Service method: RankService.fetchRewards
- Purpose: Fetch unlocked rewards records for the current user
- Called from: RankViewModel.fetchUserRank
- Important condition: Called only when progressPercentage is 100 or greater

### 3.5 Claim reward

- Method: POST
- Endpoint: /rewards/claim/:rewardId
- Service method: RankService.claimReward
- Purpose: Claim pending reward
- Called from: RankViewModel.claimReward (triggered by Claim button in RankScreen)

### 3.6 Recalculate rank

- Method: POST
- Endpoint: /recalculate/:userId
- Service method: RankService.recalculateRank
- Purpose: Re-evaluate user rank and refresh data
- Called from: RankViewModel.recalculateRank (Reshuffle button)

## 4. Auth And Headers

All rank APIs use auth headers from ApiClient.authHeaders.

Headers:
- Content-Type: application/json
- Accept: application/json
- Authorization: Bearer token (if available)

Token and userId source:
- ApiClient.getToken
- ApiClient.getUserId

If token or userId is missing:
- RankViewModel sets errorMessage to Authentication required
- Network calls are skipped

## 5. Request Lifecycle

Rank screen startup:
1. RankScreen.initState runs
2. addPostFrameCallback triggers fetchUserRank
3. ViewModel sets isLoading true
4. Calls fetchUserRank, fetchUserRankLegs, fetchAllRanks
5. If progress >= 100, fetchRewards is called
6. ViewModel updates payloads and notifies listeners
7. UI rebuilds with latest data

Pull-to-refresh:
- RefreshIndicator calls RankViewModel.refresh
- refresh delegates to fetchUserRank

## 6. Data Parsing And Mapping

## 6.1 Service response envelope

RankService normalizes responses with this envelope:
- success
- statusCode
- message
- data

The original API JSON body is placed into data.

## 6.2 ViewModel payload mapping

In RankViewModel.fetchUserRank:
- _payload <= result[data]
- _legsPayload <= legsResult[data]
- _allRanksPayload <= allRanksResult[data]
- _rewardsPayload <= rewardsResult[data] (when called)

Getter mappings:
- user <= _payload[user]
- rankDetails <= _payload[rankDetails]
- progressBar <= _payload[progressBar]
- minimumDirectRequirement <= _payload[minimumDirectRequirement]
- legsData <= _legsPayload[legs]
- legs <= legsData[legs]
- rewards <= _rewardsPayload[rewards]
- allRanks <= _allRanksPayload[ranks]

Display formatting:
- currentRankDisplay and nextRankDisplay convert snake_case to Title Case
- progressValue maps percentage to 0.0 - 1.0 for progress bar

## 7. UI Sections And Data Sources

Profile header:
- currentRankDisplay
- rankLevel
- profilePictureUrl

Progress card:
- nextRankDisplay
- progressPercentage
- progressValue
- progressLabel

Requirement milestones:
- totalSales
- requiredSales
- qualifyingDirects
- requiredDirects
- meetsDirectRequirement

Legs overview:
- totalLegMembers
- totalLegStake
- legs list
- each leg shows memberCount, currentAmount, requiredAmount, completion status
- expandable members list shows name, email, totalStaked

Rewards section:
- visible only if hasRewardAt100 is true
- rewards list with pending/claimed status
- claim action uses claimReward API

Ranking ladder:
- allRanks sorted by level
- highlights current rank

## 8. Loading, Error, Empty States

Loading state:
- Shows CircularProgressIndicator when loading and no data available

Error state:
- Shows message and Retry button when error exists and no data available

Partial success behavior:
- If rank or legs payload exists, screen still renders
- errorMessage is cleared when at least one payload is available

Rewards empty state:
- Shows Reward is unlocked, but no reward records were returned yet

## 9. Known Conditions

Rewards endpoint condition:
- /rewards/:userId is not called until progressPercentage >= 100

Legs API shape note:
- API can return top-level keys like success, legs, legCompletionSummary
- RankService wraps that API body into data
- ViewModel reads from legsResult[data], then legsData from key legs

## 10. Troubleshooting

If legs are not showing:
1. Confirm /legs/:userId returns success true
2. Confirm service wraps response into data
3. Confirm _legsPayload is not null
4. Confirm _legsPayload[legs][legs] contains list
5. Hot restart the app after code changes

If rewards are not showing:
1. Confirm progressPercentage is 100 or greater
2. Confirm /rewards/:userId returns success true
3. Confirm response contains rewards array
4. Check if rewards section is conditionally hidden by hasRewardAt100

If rank text shows Unknown Rank:
1. Check user[currentRank]
2. Check fallback rankDetails[name]

## 11. Files Reference

- lib/Ui/screen/rank_screen.dart
- lib/viewmodels/rank_view_model.dart
- lib/services/rank_service.dart
- lib/services/api_client.dart
- lib/main.dart
- lib/Ui/screen/Bottom_nav_bar_Screen.dart

## 12. Quick Verification Checklist

- Rank tab opens without crash
- Profile card shows current rank and level
- Progress percentage and label are visible
- Milestone values render correctly
- Legs list renders and expands members
- Reshuffle button calls recalculate and refreshes data
- Rewards section appears at 100 percent progress
- Claim reward action updates data after success
