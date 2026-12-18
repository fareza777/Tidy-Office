import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_theme.dart';

class SavedPlayerData {
  int currentLevel;
  int highestCompletedLevel;
  int coins;
  int hintBoosters;
  int gloveBoosters;
  int totalItemsTidied;
  int bestCombo;
  int cleanLevelsCount;
  int dailyStreak;
  String? lastDailyClaimIso;
  int lastOfflineCheckMs;
  bool onboardingDone;
  bool removeAdsOwned;
  bool sfxEnabled;
  bool rainEnabled;
  bool hapticsEnabled;
  AppThemeStyle themeStyle;
  Set<String> claimedAchievements;
  bool hasRatedApp;

  SavedPlayerData({
    this.currentLevel = 1,
    this.highestCompletedLevel = 0,
    this.coins = 100,
    this.hintBoosters = 3,
    this.gloveBoosters = 2,
    this.totalItemsTidied = 0,
    this.bestCombo = 0,
    this.cleanLevelsCount = 0,
    this.dailyStreak = 0,
    this.lastDailyClaimIso,
    int? lastOfflineCheckMs,
    this.onboardingDone = false,
    this.removeAdsOwned = false,
    this.sfxEnabled = true,
    this.rainEnabled = false,
    this.hapticsEnabled = true,
    this.themeStyle = AppThemeStyle.daylight,
    Set<String>? claimedAchievements,
    this.hasRatedApp = false,
  })  : lastOfflineCheckMs = lastOfflineCheckMs ?? DateTime.now().millisecondsSinceEpoch,
        claimedAchievements = claimedAchievements ?? <String>{};

  Map<String, dynamic> toJson() => {
        'currentLevel': currentLevel,
        'highestCompletedLevel': highestCompletedLevel,
        'coins': coins,
        'hintBoosters': hintBoosters,
        'gloveBoosters': gloveBoosters,
        'totalItemsTidied': totalItemsTidied,
        'bestCombo': bestCombo,
        'cleanLevelsCount': cleanLevelsCount,
        'dailyStreak': dailyStreak,
        'lastDailyClaimIso': lastDailyClaimIso,
        'lastOfflineCheckMs': lastOfflineCheckMs,
        'onboardingDone': onboardingDone,
        'removeAdsOwned': removeAdsOwned,
        'sfxEnabled': sfxEnabled,
        'rainEnabled': rainEnabled,
        'hapticsEnabled': hapticsEnabled,
        'themeStyle': themeStyle.index,
        'claimedAchievements': claimedAchievements.toList(),
        'hasRatedApp': hasRatedApp,
      };

  factory SavedPlayerData.fromJson(Map<String, dynamic> map) {
    final themeIdx = (map['themeStyle'] as int?) ?? 0;
    final safeTheme = AppThemeStyle.values[themeIdx.clamp(0, AppThemeStyle.values.length - 1)];
    return SavedPlayerData(
      currentLevel: (map['currentLevel'] as int?) ?? 1,
      highestCompletedLevel: (map['highestCompletedLevel'] as int?) ?? 0,
      coins: (map['coins'] as int?) ?? 100,
      hintBoosters: (map['hintBoosters'] as int?) ?? 3,
      gloveBoosters: (map['gloveBoosters'] as int?) ?? 2,
      totalItemsTidied: (map['totalItemsTidied'] as int?) ?? 0,
      bestCombo: (map['bestCombo'] as int?) ?? 0,
      cleanLevelsCount: (map['cleanLevelsCount'] as int?) ?? 0,
      dailyStreak: (map['dailyStreak'] as int?) ?? 0,
      lastDailyClaimIso: map['lastDailyClaimIso'] as String?,
      lastOfflineCheckMs: (map['lastOfflineCheckMs'] as int?) ?? DateTime.now().millisecondsSinceEpoch,
      onboardingDone: (map['onboardingDone'] as bool?) ?? false,
      removeAdsOwned: (map['removeAdsOwned'] as bool?) ?? false,
      sfxEnabled: (map['sfxEnabled'] as bool?) ?? true,
      rainEnabled: (map['rainEnabled'] as bool?) ?? false,
      hapticsEnabled: (map['hapticsEnabled'] as bool?) ?? true,
      themeStyle: safeTheme,
      claimedAchievements: ((map['claimedAchievements'] as List?) ?? const []).map((e) => e.toString()).toSet(),
      hasRatedApp: (map['hasRatedApp'] as bool?) ?? false,
    );
  }
}

class StorageService {
  static const String _saveKey = 'f7_tidy_office_save_v1';
  SharedPreferences? _prefs;

  Future<SavedPlayerData> load() async {
    _prefs ??= await SharedPreferences.getInstance();
    final raw = _prefs!.getString(_saveKey);
    if (raw == null || raw.isEmpty) {
      final fresh = SavedPlayerData();
      await save(fresh);
      return fresh;
    }
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return SavedPlayerData.fromJson(decoded);
    } catch (_) {
      return SavedPlayerData();
    }
  }

  Future<void> save(SavedPlayerData data) async {
    _prefs ??= await SharedPreferences.getInstance();
    await _prefs!.setString(_saveKey, jsonEncode(data.toJson()));
  }
}
