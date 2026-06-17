# Promo Banners Feature (Post-Login)

This document explains how the dynamic promotional banners work after login, and how the current implementation is structured.

---

## What this feature does

After a successful login:

1. App saves `token` and `userId`
2. App requests active banners from backend
3. If a banner is available and not already shown before, app opens full-screen promo
4. If no banner (or API error), app navigates directly to Home

This behavior is similar to wallet apps that show promotional cards/screens once on session entry.

---

## API contract used

### Endpoint

`GET /api/banners/active`

### Query params

- `userId=<logged_in_user_id>`

### Headers

- `Authorization: Bearer <token>`
- `Accept: application/json`

### Expected response

```json
{
  "success": true,
  "data": [
    {
      "id": "string",
      "title": "string",
      "description": "string",
      "image": "string (URL)",
      "actionLink": "string",
      "actionType": "external_url",
      "duration": 5
    }
  ]
}
```

---

## Files added/updated

### Added

- `lib/models/banner_model.dart`
  - Strongly-typed banner model
  - Safe parsing for null/missing fields

- `lib/services/api_service.dart`
  - `BannerApiService.fetchActiveBanners(...)`
  - `BannerApiService.getFirstUnseenBanner(...)`
  - Seen-banner caching using `SharedPreferences`

- `lib/Ui/screen/promo_screen.dart`
  - Full-screen promo image (`CachedNetworkImage`)
  - Fade-in animation
  - Top-right close button
  - Auto-close after `duration`
  - Opens external link with `url_launcher`

### Updated

- `lib/Ui/screen/auth/login_screen.dart`
  - Added post-login route decision:
    - Promo screen if available
    - Home screen fallback if empty/failure

- `pubspec.yaml`
  - Added dependencies:
    - `cached_network_image`
    - `url_launcher`

---

## Runtime flow (current implementation)

1. User taps **Login**
2. Login API succeeds
3. App extracts `token`, `userId`, and verifies account status
4. App calls:
   - `BannerApiService.getFirstUnseenBanner(token, userId)`
5. If banner exists:
   - `Navigator.pushReplacement(...)` to `PromoScreen`
6. If no banner / error:
   - `Navigator.pushReplacement(...)` to `BottomNav(initialIndex: 0)`

---

## Banner display behavior

- **Image loading**: cached with placeholder and error widget
- **Close behavior**:
  - Manual close from top-right `X`
  - Automatic close using server `duration`
- **Tap behavior**:
  - If `actionType == external_url` and `actionLink` exists,
    link opens externally
  - Then promo closes and app moves to Home

---

## One-time display logic (bonus)

Seen banners are cached locally in `SharedPreferences` by banner `id`.

- Key: `seen_promo_banner_ids`
- Once a banner is closed/opened, it is marked seen
- Same banner id is not shown again on next login

> If backend sends a new banner with new `id`, it will appear again.

---

## Base URL configuration

Current service uses:

- `https://api.getapextoken.com`

inside:

- `lib/services/api_service.dart`

If you need local testing (like `http://192.168.x.x:5000`), change `_baseUrl` in that file.

---

## Error handling strategy

- Timeout, network failure, malformed response are all handled
- On any banner API failure, app still proceeds to Home (non-blocking)
- Login success is never blocked by promo endpoint failures

---

## Important notes

- Promo appears **only after successful login**
- Navigation uses `pushReplacement` to avoid stacking old auth routes
- `duration` is clamped to safe range (`1` to `120` seconds)

---

## How to test quickly

1. Login with a verified user
2. Ensure backend returns at least one active banner
3. Confirm promo opens
4. Tap image and verify external URL opens
5. Re-login with same banner id and confirm it does not show again
6. Make API return empty list and verify direct navigation to Home
7. Simulate API failure and verify fallback to Home

---

## Future improvements (optional)

- Show multiple banners as carousel sequence
- Add analytics events (shown, clicked, dismissed)
- Add cache expiry policy for seen IDs
- Integrate same promo flow after OTP verification (signup path)
