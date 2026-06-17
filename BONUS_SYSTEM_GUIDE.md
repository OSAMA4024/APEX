# APEX BONUS SYSTEM - Developer Guide

## 🎯 Overview

The Apex bonus system has two components:
1. **One-Time Bonus** - Awarded when users lock ApexCoins
2. **Daily Referral Bonus (Profit Share)** - Awarded based on daily profits

Both are tracked in the user's referral chain up to 6 and 12 levels respectively.

---

## 💰 One-Time Bonus (Referral Bonus)

### **What Triggers It?**
When a user locks (stakes) ApexCoins, the backend automatically distributes bonuses to their referral chain.

**POST /lockApexCoins** → Triggers bonus distribution

### **How Is It Distributed?**

The system walks up the referral chain and:
1. Identifies each upline user (up to 6 levels)
2. Checks if they have minimum active direct referrals
3. If eligible, awards them a percentage of the locked amount
4. Records the transaction in bonus history

### **Bonus Percentages**

| Level | % of Locked Amount | Min Active Referrals | Example |
|-------|-------------------|-------------------|---------|
| 1 | 9% | 1 | Lock 100 → Upline gets 9 |
| 2 | 4% | ≥2 | Lock 100 → Upline gets 4 |
| 3 | 3% | ≥3 | Lock 100 → Upline gets 3 |
| 4 | 2% | ≥2 | Lock 100 → Upline gets 2 |
| 5 | 1% | ≥1 | Lock 100 → Upline gets 1 |
| 6 | 1% | ≥1 | Lock 100 → Upline gets 1 |

**Total Maximum:** 9 + 4 + 3 + 2 + 1 + 1 = **20% of locked amount**

### **Example Scenario**

User C locks 1000 ApexCoins. User C's referral chain:
- User B (Level 1) - 5 active referrals ✅ Gets 9% = 90
- User A (Level 2) - 3 active referrals ✅ Gets 4% = 40
- User Z (Level 3) - 1 active referral ❌ Needs ≥3, gets 0
- User Y (Level 4) - 2 active referrals ✅ Gets 2% = 20
- User X (Level 5) - 1 active referral ✅ Gets 1% = 10
- User W (Level 6) - 0 active referrals ❌ Needs ≥1, gets 0

**Total distributed:** 90 + 40 + 0 + 20 + 10 + 0 = **160 ApexCoins**

### **Important Notes**

✅ **Only one-time per locking action** - Each lock triggers bonus distribution once
✅ **Active referrals required** - User must have locked coins to count as "active"
✅ **Immediate credit** - Bonus is credited immediately when lock is recorded
✅ **Tracked in history** - GET `/api/users/bonusHistory` shows all bonuses received

---

## 📈 Daily Referral Bonus (Profit Share)

### **What Triggers It?**
When a user claims their daily profits, the system distributes profit shares to their upline.

**POST /claimDailyProfits** → Triggers profit share distribution

### **How Is It Distributed?**

When user claims daily profit:
1. All eligible uplines (up to 12 levels) receive a share
2. Each receives a percentage of the **claimed daily profit**
3. Requires minimum active direct referrals for each level
4. Recurring - happens every time profits are claimed

### **Profit Share Percentages**

| Level | % of Daily Profit | Min Active Referrals | Example |
|-------|------------------|-------------------|---------|
| 1 | 10% | ≥1 | Claim 100 → Upline gets 10 |
| 2 | 7% | ≥1 | Claim 100 → Upline gets 7 |
| 3 | 6% | ≥3 | Claim 100 → Upline gets 6 |
| 4 | 5% | ≥3 | Claim 100 → Upline gets 5 |
| 5 | 2% | ≥2 | Claim 100 → Upline gets 2 |
| 6 | 1% | ≥1 | Claim 100 → Upline gets 1 |
| 7 | 1% | ≥1 | Claim 100 → Upline gets 1 |
| 8 | 0.5% | ≥1 | Claim 100 → Upline gets 0.5 |
| 9 | 0.5% | ≥1 | Claim 100 → Upline gets 0.5 |
| 10 | 0.5% | ≥1 | Claim 100 → Upline gets 0.5 |
| 11 | 0.5% | ≥1 | Claim 100 → Upline gets 0.5 |
| 12 | 0.5% | ≥1 | Claim 100 → Upline gets 0.5 |

**Total Maximum:** 10 + 7 + 6 + 5 + 2 + 1 + 1 + 0.5 + 0.5 + 0.5 + 0.5 + 0.5 = **34.5% of profit**

### **Example Scenario**

User D claims 50 ApexCoins daily profit. User D's referral chain:
- User C (Level 1) - 2 active referrals ✅ Gets 10% = 5
- User B (Level 2) - 3 active referrals ✅ Gets 7% = 3.5
- User A (Level 3) - 5 active referrals ✅ Gets 6% = 3
- User Z (Level 4) - 1 active referral ❌ Needs ≥3, gets 0
- ... (continues up to Level 12)

**Total distributed that day:** 5 + 3.5 + 3 + ... = **~17 ApexCoins**

(And this repeats every day when profits are claimed!)

### **Important Notes**

✅ **Recurring bonus** - Happens every time user claims profits
✅ **Limited upline chain** - Max 12 levels (vs 6 for one-time bonus)
✅ **Higher percentages** - More generous than one-time bonus
✅ **Active referrals cap** - Most levels need ≥1, some need ≥3
✅ **Tracked in history** - GET `/api/users/profitShareHistory` shows all shares

---

## 🔄 API Reference

### **Get Referral Stats**
```
Endpoint: GET /api/users/referralStats
Auth: Bearer token required
Response: Includes unlocked levels, level requirements, and earnings summary
```

**Key Fields:**
- `unlockedLevels.bonus` - How many bonus levels you've unlocked (0-6)
- `unlockedLevels.profitShare` - How many profit share levels (0-12)
- `levelRequirements.bonus` - Min active referrals per bonus level
- `levelRequirements.profitShare` - Percentages for profit share levels
- `earnings.totalBonusEarned` - Total bonuses received
- `earnings.totalProfitShareEarned` - Total profit shares received

### **Get Bonus History**
```
Endpoint: GET /api/users/bonusHistory
Auth: Bearer token required
Response: List of bonuses received + summary
```

**Key Fields per Bonus:**
- `bonusAmount` - Actual amount received (ApexCoins)
- `bonusPercentage` - Which percentage applied (level)
- `level` - Position in referral chain (1-6)
- `activeDirectReferralsAtTime` - How many the upline had at lock time
- `fromUserId` - Who paid the bonus (their referral)
- `investmentAmount` - How much they locked

**Summary:**
- `totalBonusEarned` - Total from all bonuses
- `levelBreakdown` - How much per level

### **Get Profit Share History**
```
Endpoint: GET /api/users/profitShareHistory
Auth: Bearer token required
Response: List of profit shares received + summary
```

**Key Fields per Share:**
- `shareAmount` - Actual amount received (ApexCoins)
- `sharePercentage` - Which percentage applied (level)
- `level` - Position in referral chain (1-12)
- `roiAmount` - Base profit that was claimed
- `claimDate` - When it was claimed
- `fromUserId` - Who claimed profits (down the chain)
- `activeDirectReferralsAtTime` - How many they had at claim time

**Summary:**
- `totalProfitShareEarned` - Total from all shares
- `totalTransactions` - Number of times you received shares
- `levelBreakdown` - How much per level

---

## 📊 Data Structures

### **Bonus History Entry**
```json
{
  "_id": "69899a55c4e3ebda7a0cb413",
  "userId": "your-user-id",
  "fromUserId": {
    "_id": "referrer-id",
    "fullName": "Referrer Name",
    "email": "referrer@email.com"
  },
  "investmentAmount": 100,
  "bonusPercentage": 3,
  "bonusAmount": 3,
  "level": 3,
  "activeDirectReferralsAtTime": 3,
  "createdAt": "2026-02-09T08:27:01.451Z"
}
```

### **Profit Share Entry**
```json
{
  "_id": "698daf12f1a8cc108e18e32e",
  "userId": "your-user-id",
  "fromUserId": {
    "_id": "referrer-id",
    "fullName": "Referrer Name",
    "email": "referrer@email.com"
  },
  "roiAmount": 0.2,
  "sharePercentage": 6,
  "shareAmount": 0.012,
  "level": 3,
  "activeDirectReferralsAtTime": 3,
  "claimDate": "2026-02-12T10:44:31.950Z",
  "createdAt": "2026-02-12T10:44:34.074Z"
}
```

---

## 🎯 UI Display Guidelines

### **Show Unlocked Levels**
```dart
final bonusLevels = referralStats['unlockedLevels']['bonus']; // 0-6
final profitLevels = referralStats['unlockedLevels']['profitShare']; // 0-12
final totalUnlocked = bonusLevels + profitLevels; // Max 6+12=18
print('$totalUnlocked/18 Unlocked');
```

### **Show Level Requirements**
```dart
final bonusRequirements = referralStats['levelRequirements']['bonus'];
// bonusRequirements = {
//   "1": 9, "2": 4, "3": 3, "4": 2, "5": 1, "6": 1
// }
print('Level 1 needs 1 active referral (9% bonus)');
print('Level 2 needs 2 active referrals (4% bonus)');
```

### **Show Earnings**
```dart
final bonusEarned = referralStats['earnings']['totalBonusEarned']; // 3
final profitEarned = referralStats['earnings']['totalProfitShareEarned']; // 0.02
final total = bonusEarned + profitEarned; // 3.02
print('Total Earnings: $total Apex Tokens');
```

### **Show Bonus Activity**
```dart
final bonusHistory = referralStats['recentActivity']['bonuses'];
// List of recent bonuses with all details

final profitHistory = referralStats['recentActivity']['profitShares'];
// List of recent profit shares with all details
```

---

## 🔑 Key Takeaways

| Feature | Bonus | Profit Share |
|---------|-------|--------------|
| **Trigger** | Lock coins | Claim profits |
| **Frequency** | One-time per lock | Every claim (daily) |
| **Max Levels** | 6 | 12 |
| **Max Rate** | 9% (direct) | 10% (direct) |
| **Total Distributed** | ~20% | ~34.5% |
| **API** | `/bonusHistory` | `/profitShareHistory` |

---

## 📝 Important Notes

1. **Active Referrals = Locked Coins** - A referral only counts as "active" when they've locked ApexCoins
2. **Dynamic Unlocking** - Unlock bonus/profit share levels as you get more active referrals
3. **Recurring Income** - Profit share is daily recurring, bonus is one-time
4. **Chain Walking** - Both walk up to 6/12 levels, skipping ineligible uplines
5. **Real-Time Crediting** - Both are credited immediately when triggered
6. **No Calculation on Frontend** - UI just displays what backend calculated

---

**For questions or clarifications, refer to the backend API documentation or contact the development team.**
