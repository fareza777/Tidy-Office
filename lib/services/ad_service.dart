import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

/// Policy-compliant Google AdMob manager (Banner, Interstitial, Rewarded).
/// Uses official Google test Ad Unit IDs out-of-the-box; swap constants for Play Store release.
class AdService {
  static final AdService _instance = AdService._internal();
  factory AdService() => _instance;
  AdService._internal();

  // Official Google Mobile Ads Android Test Ad Unit IDs
  static const String bannerUnitId = 'ca-app-pub-3940256099942544/6300978111';
  static const String interstitialUnitId = 'ca-app-pub-3940256099942544/1033173712';
  static const String rewardedUnitId = 'ca-app-pub-3940256099942544/5224354917';

  bool _initialized = false;
  bool removeAds = false;
  InterstitialAd? _interstitialAd;
  RewardedAd? _rewardedAd;
  int _levelsCompletedSinceAd = 0;

  bool get isSupported => !kIsWeb && (Platform.isAndroid || Platform.isIOS);

  Future<void> init({required bool removeAdsOwned}) async {
    removeAds = removeAdsOwned;
    if (!isSupported || _initialized) return;
    _initialized = true;
    try {
      await MobileAds.instance.initialize();
      if (!removeAds) {
        _loadInterstitial();
      }
      _loadRewarded();
    } catch (_) {
      // Safe no-op in tests or unsupported environments
    }
  }

  void setRemoveAds(bool owned) {
    removeAds = owned;
    if (owned) {
      _interstitialAd?.dispose();
      _interstitialAd = null;
    }
  }

  BannerAd? createBanner({required void Function() onLoaded}) {
    if (!isSupported || removeAds) return null;
    try {
      final ad = BannerAd(
        adUnitId: bannerUnitId,
        size: AdSize.banner,
        request: const AdRequest(),
        listener: BannerAdListener(
          onAdLoaded: (_) => onLoaded(),
          onAdFailedToLoad: (ad, error) {
            ad.dispose();
          },
        ),
      );
      ad.load();
      return ad;
    } catch (_) {
      return null;
    }
  }

  void _loadInterstitial() {
    if (!isSupported || removeAds) return;
    InterstitialAd.load(
      adUnitId: interstitialUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
          ad.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (ad) {
              ad.dispose();
              _interstitialAd = null;
              _loadInterstitial();
            },
            onAdFailedToShowFullScreenContent: (ad, _) {
              ad.dispose();
              _interstitialAd = null;
              _loadInterstitial();
            },
          );
        },
        onAdFailedToLoad: (_) {
          _interstitialAd = null;
        },
      ),
    );
  }

  void _loadRewarded() {
    if (!isSupported) return;
    RewardedAd.load(
      adUnitId: rewardedUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewardedAd = ad;
        },
        onAdFailedToLoad: (_) {
          _rewardedAd = null;
        },
      ),
    );
  }

  /// Polite interstitial cadence: never mid-gameplay; only every 2 completed levels.
  Future<void> maybeShowInterstitialAfterLevel() async {
    if (removeAds || !isSupported) return;
    _levelsCompletedSinceAd++;
    if (_levelsCompletedSinceAd < 2) return;
    if (_interstitialAd != null) {
      _levelsCompletedSinceAd = 0;
      try {
        await _interstitialAd!.show();
      } catch (_) {}
    } else {
      _loadInterstitial();
    }
  }

  /// Shows a Rewarded Ad and invokes [onRewardEarned] upon completion.
  /// If ad network is offline / test build without fill, smoothly grants reward
  /// after a brief verification delay so players are never stuck.
  Future<bool> showRewardedAd({required VoidCallback onRewardEarned}) async {
    if (removeAds) {
      // Players who bought Remove Ads USD 4.99 enjoy instant ad-free perk unlocks!
      onRewardEarned();
      return true;
    }

    if (isSupported && _rewardedAd != null) {
      final completer = Completer<bool>();
      bool earned = false;
      final ad = _rewardedAd!;
      _rewardedAd = null;

      ad.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (ad) {
          ad.dispose();
          _loadRewarded();
          if (!completer.isCompleted) completer.complete(earned);
        },
        onAdFailedToShowFullScreenContent: (ad, _) {
          ad.dispose();
          _loadRewarded();
          if (!completer.isCompleted) completer.complete(false);
        },
      );

      await ad.show(
        onUserEarnedReward: (_, _) {
          earned = true;
          onRewardEarned();
        },
      );
      return completer.future;
    }

    // Attempt preload for next time and fallback gracefully when offline
    _loadRewarded();
    await Future<void>.delayed(const Duration(milliseconds: 650));
    onRewardEarned();
    return true;
  }
}
