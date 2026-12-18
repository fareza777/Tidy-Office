import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tidy_office/data/office_catalog.dart';
import 'package:tidy_office/state/game_app_state.dart';
import 'package:tidy_office/theme/app_theme.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('OfficeCatalog & Level Integrity', () {
    test('All 27 office items have valid definitions and unique IDs', () {
      expect(OfficeCatalog.items.length, 27);
      for (final entry in OfficeCatalog.items.entries) {
        expect(entry.value.id, entry.key);
        expect(entry.value.assetPath.startsWith('assets/images/items/'), isTrue);
      }
    });

    test('All 12 levels + infinite Level 15 spawn exact basket item totals inside room bounds', () {
      for (int lv = 1; lv <= 15; lv++) {
        final levelDef = OfficeCatalog.getLevel(lv);
        final items = OfficeCatalog.buildLevelItems(levelDef);
        expect(items.length, levelDef.totalItems, reason: 'Level $lv item total mismatch');

        // Verify per-category counts match basket requirements exactly
        for (final bp in levelDef.baskets) {
          final count = items.where((i) => i.categoryKey == bp.categoryKey).length;
          expect(count, bp.count, reason: 'Level $lv category ${bp.categoryKey} mismatch');
          for (final id in bp.itemIds) {
            expect(OfficeCatalog.items.containsKey(id), isTrue);
          }
        }

        // Verify every spawned item sits inside isometric room interior bounds
        for (final it in items) {
          expect(it.normX, inInclusiveRange(0.16, 0.84));
          expect(it.normY, inInclusiveRange(0.41, 0.74));
        }
      }
    });
  });

  group('GameAppState F7 Developer Features', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test('Defaults to Light Mode (daylight), tracks victories, achievements, daily rewards, and Remove Ads', () async {
      final state = GameAppState();
      await state.bootstrap();

      // F7 Default Light Mode check
      expect(state.data.themeStyle, AppThemeStyle.daylight);
      expect(state.data.currentLevel, 1);
      expect(state.canClaimDailyReward, isTrue);

      // Claim Day 1 Daily Reward
      final daily = await state.claimDailyReward();
      expect(daily, isNotNull);
      expect(daily!.day, 1);
      expect(state.canClaimDailyReward, isFalse);

      // Record Level 1 victory
      await state.recordLevelVictory(
        levelNumber: 1,
        itemsTidied: 20,
        maxComboInLevel: 6,
        noTrayOverflow: true,
        coinsEarned: 35,
      );
      expect(state.data.currentLevel, 2);
      expect(state.data.highestCompletedLevel, 1);

      // First Desk Cleared & On Fire Streak achievements should now be claimable
      final firstAch = OfficeCatalog.achievements.firstWhere((a) => a.id == 'first_office');
      final comboAch = OfficeCatalog.achievements.firstWhere((a) => a.id == 'combo_5');
      expect(state.isAchievementClaimable(firstAch), isTrue);
      expect(state.isAchievementClaimable(comboAch), isTrue);

      final beforeCoins = state.data.coins;
      final claimed = await state.claimAchievement(firstAch);
      expect(claimed, isTrue);
      expect(state.data.coins, beforeCoins + firstAch.coinReward);

      // Remove Ads activation persists
      await state.activateRemoveAds();
      expect(state.data.removeAdsOwned, isTrue);
      expect(state.ads.removeAds, isTrue);
    });
  });
}
