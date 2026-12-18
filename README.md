# Tidy Office — F7 Developer

A cozy 2.5D isometric office-organizing and layered-pile sorting puzzle game built with Flutter for Android (Google Play), crafted to deliver crisp tactile satisfaction, playful elastic animations, and relaxed untimed gameplay.

## Highlights

- **Cozy 2.5D Isometric Office Art:** Six illustrated uncluttered office rooms (*Sunny Cubicle*, *Corner Executive*, *Office Break Room*, *Strategy Boardroom*, *Creative Studio*, and *IT Tech Hub*) paired with 27 hand-styled transparent office supply sprites.
- **Layered Pile-Digging & Tray Strategy:** Tap matching items to launch them along curved Bézier arcs with multi-color sparkle trails straight into the active blue organizer baskets. Use the 5-slot (+2 unlockable) holding tray to dig through stacked clutter without overflowing.
- **Juicy Tweens & Feedback:** Elastic basket squash-and-stretch bounces, cyan completion flashes with spring checkmarks, auto-draining tray cascades, combo callouts (*Nice!*, *On Fire!*, *Spotless!*), pinch-to-zoom canvas, and a floating radial cleanliness meter.
- **Purely Non-Musical Tactile Audio:** Crisp office Foley SFX (paper lift, wooden tray tap, plastic bin snap, stamp click) plus optional natural window-rain ambiance.
- **F7 Developer Standards:**
  - Dual sequential splash screen (Tidy Office key art followed by silent F7 Developer brand video).
  - Default English UI and Light Mode (*Daylight*) with *Warm Sunset* and *Night Shift* theme settings.
  - 3-slide Onboarding, 7-Day Daily Rewards, 10 Office Achievements, Offline Desk Bonus (up to 8 hours), Settings, Rate, Share, and About.
  - AdMob integration (SafeArea Banner, polite post-level Interstitial, Rewarded Ads for *Fill*, *Unlock*, extra tray slots, boosters, and 2x rewards).
  - Remove Ads In-App Purchase (`remove_ads_499`, USD 4.99) with Restore Purchases.

## Build Outputs

- **Android APK:** `releases/TidyOffice-v1.0.0-release.apk`
- **Android App Bundle (Google Play):** `releases/TidyOffice-v1.0.0-release.aab`

## Development

```bash
flutter pub get
flutter analyze
flutter test
flutter build apk --release
flutter build appbundle --release
```
