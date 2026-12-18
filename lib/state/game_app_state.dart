import 'dart:math';
import 'package:flutter/foundation.dart';
import '../data/office_catalog.dart';
import '../models/office_models.dart';
import '../services/ad_service.dart';
import '../services/audio_service.dart';
import '../services/iap_service.dart';
import '../services/storage_service.dart';
import '../theme/app_theme.dart';

class GameAppState extends ChangeNotifier {
  final StorageService _storage = StorageService();
  final AudioService audio = AudioService();
  final AdService ads = AdService();
  final IapService iap = IapService();

  SavedPlayerData data = SavedPlayerData();
  bool ready = false;
  int pendingCelebrationCoins = 0;

  Future<void> bootstrap() async {
    data = await _storage.load();
    await audio.init(
      sfx: data.sfxEnabled,
      rain: data.rainEnabled,
      haptics: data.hapticsEnabled,
    );
    await ads.init(removeAdsOwned: data.removeAdsOwned);
    await iap.init(
      onUnlocked: () {
        activateRemoveAds();
      },
    );
    ready = true;
    notifyListeners();
  }

  Future<void> _persist() async {
    await _storage.save(data);
    notifyListeners();
  }

  // --- Theme & Settings ---
  Future<void> setTheme(AppThemeStyle style) async {
    data.themeStyle = style;
    audio.playButton();
    await _persist();
  }

  Future<void> setSfxEnabled(bool value) async {
    data.sfxEnabled = value;
    audio.sfxEnabled = value;
    if (value) audio.playButton();
    await _persist();
  }

  Future<void> setRainEnabled(bool value) async {
    data.rainEnabled = value;
    audio.rainEnabled = value;
    await audio.syncRainAmbient();
    await _persist();
  }

  Future<void> setHapticsEnabled(bool value) async {
    data.hapticsEnabled = value;
    audio.hapticsEnabled = value;
    if (value) audio.playButton();
    await _persist();
  }

  Future<void> completeOnboarding() async {
    data.onboardingDone = true;
    await _persist();
  }

  Future<void> resetOnboardingForReplay() async {
    data.onboardingDone = false;
    await _persist();
  }

  // --- Currency & Boosters ---
  Future<void> addCoins(int amount) async {
    data.coins += amount;
    await _persist();
  }

  Future<bool> spendCoins(int amount) async {
    if (data.coins < amount) return false;
    data.coins -= amount;
    await _persist();
    return true;
  }

  Future<void> addBoosters({int hints = 0, int gloves = 0}) async {
    data.hintBoosters += hints;
    data.gloveBoosters += gloves;
    await _persist();
  }

  Future<bool> useHintBooster() async {
    if (data.hintBoosters <= 0) return false;
    data.hintBoosters--;
    await _persist();
    return true;
  }

  Future<bool> useGloveBooster() async {
    if (data.gloveBoosters <= 0) return false;
    data.gloveBoosters--;
    await _persist();
    return true;
  }

  // --- Level Completion & Stats ---
  Future<void> recordLevelVictory({
    required int levelNumber,
    required int itemsTidied,
    required int maxComboInLevel,
    required bool noTrayOverflow,
    required int coinsEarned,
  }) async {
    data.totalItemsTidied += itemsTidied;
    if (maxComboInLevel > data.bestCombo) {
      data.bestCombo = maxComboInLevel;
    }
    if (noTrayOverflow) {
      data.cleanLevelsCount++;
    }
    if (levelNumber > data.highestCompletedLevel) {
      data.highestCompletedLevel = levelNumber;
    }
    if (levelNumber == data.currentLevel) {
      data.currentLevel = levelNumber + 1;
    }
    data.coins += coinsEarned;
    pendingCelebrationCoins = coinsEarned;
    data.lastOfflineCheckMs = DateTime.now().millisecondsSinceEpoch;
    await _persist();
  }

  void clearCelebrationCoins() {
    pendingCelebrationCoins = 0;
  }

  // --- Remove Ads IAP (USD 4.99) ---
  Future<void> activateRemoveAds() async {
    data.removeAdsOwned = true;
    ads.setRemoveAds(true);
    await _persist();
  }

  // --- Daily Rewards ---
  String _todayIso() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  bool get canClaimDailyReward => data.lastDailyClaimIso != _todayIso();

  int get nextDailyDayIndex => (data.dailyStreak % OfficeCatalog.dailyRewards.length);

  Future<DailyRewardDef?> claimDailyReward() async {
    if (!canClaimDailyReward) return null;
    final reward = OfficeCatalog.dailyRewards[nextDailyDayIndex];
    data.dailyStreak++;
    data.lastDailyClaimIso = _todayIso();
    data.coins += reward.coins;
    data.hintBoosters += reward.hints;
    data.gloveBoosters += reward.gloves;
    audio.playCoin();
    await _persist();
    return reward;
  }

  // --- Offline Desk Rewards (accumulates while away up to 8 hours) ---
  int get offlinePendingCoins {
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final elapsedMinutes = max(0, (nowMs - data.lastOfflineCheckMs) ~/ 60000);
    // Earn 1 coin per 3 minutes away (min 15 min to show badge, capped at 8 hours = 160 coins)
    final cappedMinutes = min(elapsedMinutes, 480);
    final baseRate = 1 + (data.highestCompletedLevel ~/ 3);
    final earned = (cappedMinutes ~/ 3) * baseRate;
    return min(earned, 240);
  }

  bool get hasOfflineRewardReady => offlinePendingCoins >= 10;

  Future<int> claimOfflineReward({int multiplier = 1}) async {
    final base = offlinePendingCoins;
    if (base <= 0) return 0;
    final total = base * multiplier;
    data.coins += total;
    data.lastOfflineCheckMs = DateTime.now().millisecondsSinceEpoch;
    audio.playCoin();
    await _persist();
    return total;
  }

  // --- Achievements ---
  int achievementProgress(AchievementDef def) {
    switch (def.id) {
      case 'first_office':
      case 'levels_3':
      case 'levels_6':
      case 'levels_12':
        return data.highestCompletedLevel;
      case 'tidy_50':
      case 'tidy_200':
      case 'tidy_500':
        return data.totalItemsTidied;
      case 'combo_5':
      case 'combo_10':
        return data.bestCombo;
      case 'zero_overflow':
        return data.cleanLevelsCount;
      default:
        return 0;
    }
  }

  bool isAchievementClaimable(AchievementDef def) {
    return !data.claimedAchievements.contains(def.id) &&
        achievementProgress(def) >= def.target;
  }

  int get claimableAchievementsCount =>
      OfficeCatalog.achievements.where(isAchievementClaimable).length;

  Future<bool> claimAchievement(AchievementDef def) async {
    if (!isAchievementClaimable(def)) return false;
    data.claimedAchievements.add(def.id);
    data.coins += def.coinReward;
    audio.playCoin();
    await _persist();
    return true;
  }

  Future<void> markRated() async {
    data.hasRatedApp = true;
    await _persist();
  }
}
