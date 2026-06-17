# Mining System Integration Guide

This document combines the client-facing flow and the backend developer integration guide for the mining + AdMob flow.

---

## Client: Mining system summary (from client)

- User clicks **Mining Start** to start mining a session.
- A mining session runs for **24 hours**. Completing the full cycle earns **1 token**.
- Progress is shown as a percentage (0.0 - 1.0 or 0% - 100%). Calculate from elapsed time vs hours-per-token.
- Users may accelerate progress by watching rewarded ads. Watching **5 rewarded ads** in a cycle activates a boost.
- After completing 5 ads (or server conditions), the mining percentage/progress is updated and may move to boosted speed.
- When progress reaches 100% the user earns 1 token.
- After verification/claim, the mining session ends and the reward is finalized; user can start a new cycle if allowed.

---

## Backend dev guide (provided)

### Base URL
All mining endpoints are under:

```
https://<your-backend-domain>/api/mining
```

All protected endpoints require the user's JWT in the header:

```
Authorization: Bearer <token>
```

### Core concept
- Time-based token miner. Users mine 1 Apex Coin per cycle.
- Watching ads boosts the mining speed.
  - Normal speed: 1 token per 24 hours (`baseHoursPerToken`).
  - Boosted speed: 1 token per 12 hours (`boostHoursPerToken`) after watching `adsPerCycle` ads.
- Configuration values are dynamic — always fetch from `/api/mining/config` first.

### API endpoints

1) GET /api/mining/config — Public
- Fetch current mining configuration. Call on app startup.
- Example response:
```
{
  "id": "uuid",
  "baseHoursPerToken": 24,
  "boostHoursPerToken": 12,
  "adsPerCycle": 5,
  "sessionIdleGraceSeconds": 120,
  "isActive": true
}
```

2) GET /api/mining/status — Protected
- Get current mining state for the logged-in user.
- Example response:
```
{
  "message": "Mining status retrieved",
  "data": {
    "progress": 0.45678900,
    "timeRemainingSeconds": 47089,
    "adsRemaining": 3,
    "session": {
      "id": "session-uuid",
      "status": "active",
      "startedAt": "2026-05-21T10:00:00Z",
      "lastSeenAt": "2026-05-21T10:30:00Z",
      "adsWatched": 2,
      "boostActive": false,
      "boostActivatedAt": null,
      "hoursPerToken": 24.00,
      "minedAmount": 0.45678900
    },
    "config": { /* ... */ },
    "tokenMined": false,
    "requiresRestart": false
  }
}
```
- `progress` is 0.0 to 1.0 — use to drive UI progress ring/bar.
- If `tokenMined: true` is returned, trigger credit animation and call `/start` again.

3) POST /api/mining/start — Protected
- Start a mining session. No body required.
- Response: same shape as `/status`. 201 if new, 200 if already active.

4) POST /api/mining/ping — Protected
- Keep-alive heartbeat. Call every 30–60 seconds while mining screen is visible.
- No body required. Response: same data shape. Check `tokenMined` — if true, cycle completed.
- If app stops pinging for longer than `sessionIdleGraceSeconds`, the session auto-expires with `stop_reason: "timeout"`.

5) POST /api/mining/stop — Protected
- Gracefully stop mining (e.g., user navigates away). Progress is saved.

6) POST /api/mining/ad-watched — Protected (CRITICAL)
- Called after the user finishes watching a rewarded ad. This consumes the verified AdMob reward and increments the ad counter.
- Request body:
```
{
  "adNetwork": "admob",
  "rewardId": "<transaction_id from AdMob SDK>",
  "adUnitId": "ca-app-pub-XXXXXXXX/XXXXXXXXXX"
}
```
- `rewardId` MUST match the transaction ID received by the backend via SSV from AdMob; the backend will reject unmatched or missing SSV records.
- Response: same data shape. When `adsWatched == adsPerCycle`, `boostActive` becomes `true` and `hoursPerToken` will switch to `boostHoursPerToken`.

---

## AdMob integration requirements

- AdMob App ID: `ca-app-pub-7142115583651872~1333665523`
- Rewarded Ad Unit ID (production): `ca-app-pub-7142115583651872/9600992182`
- SSV Callback URL (register in AdMob console):
  `https://<your-backend-domain>/api/mining/admob/ssv`
- Backend env var: `ADMOB_CUSTOM_SECRET` (server-side HMAC secret for SSV verification)

### Important: customData
- When showing the rewarded ad from Flutter, pass `customData` containing a unique `rewardId` (UUID). This value is included in AdMob's SSV callback and must match the `rewardId` sent later to `/ad-watched`.

### Flow summary
1. Flutter shows ad with `customData=rewardId`.
2. AdMob fires SSV GET to `/api/mining/admob/ssv?...&custom_data=rewardId&...`.
3. Backend marks the incoming SSV callback as `verified` for that `rewardId`.
4. Ad finishes in client → Flutter calls `POST /api/mining/ad-watched` with the same `rewardId`.
5. Backend finds the `verified` reward, marks it consumed, increments `ads_watched`, and updates session state.

### SSV verification
- Backend verifies AdMob SSV using a custom HMAC-SHA256 scheme with `ADMOB_CUSTOM_SECRET`. This is server-to-server only. The Flutter client does not need to compute the HMAC token (server handles verification).

---

## Boost logic
- Boost becomes active once `adsWatched == adsPerCycle` (configurable, default 5).
- While boost is active, server returns `hoursPerToken` = `boostHoursPerToken` (e.g., 12), reducing time required to reach 1 token.

### UI behaviors Flutter should implement
- Display `adsRemaining` from `/status`.
- Show a `Watch Ad` button when `adsRemaining > 0`.
- Disable/Hide button when `adsRemaining == 0` (boost active or no ads left).
- Show boost indicator when `boostActive == true`.

---

## Integration notes for Flutter implementation
- Always call `/api/mining/config` on app or screen startup to get dynamic values.
- Use `/start` to begin a session and `/ping` periodically while visible.
- Use `progress` and `timeRemainingSeconds` from `/status` to display consistent progress.
- Follow the SSV flow: ensure `customData` (rewardId) is stable and used both in AdMob show and `/ad-watched` body.
- Do not embed production SSV secrets in the client; server handles SSV validation.

---

## Files
- This guide has been added to the repository as `docs/Mining System Integration Guide.md`.

If you want, I can also store the original Word file under `docs/originals/Mining System Integration Guide.docx` (binary copy). Let me know if you'd like that and I will add it.
