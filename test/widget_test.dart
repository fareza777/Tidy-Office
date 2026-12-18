import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tidy_office/data/office_catalog.dart';
import 'package:tidy_office/state/game_app_state.dart';
import 'package:tidy_office/theme/app_theme.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('OfficeCatalog & Zero-Clone Level Integrity', () {
    test('All 83 distinct office items have valid definitions and unique IDs', () {
      expect(OfficeCatalog.items.length, 83);
      for (final entry in OfficeCatalog.items.entries) {
        expect(entry.value.id, entry.key);
        expect(entry.value.assetPath.startsWith('assets/images/items/'), isTrue);
        expect(entry.value.baseScale, inInclusiveRange(0.50, 1.15));
      }
    });

    test('All 12 levels spawn 100% unique zero-clone items matching basket counts inside room bounds', () {
      for (int lv = 1; lv <= 12; lv++) {
        final levelDef = OfficeCatalog.getLevel(lv);
        final items = OfficeCatalog.buildLevelItems(levelDef);
        expect(items.length, levelDef.totalItems, reason: 'Level $lv item total mismatch');

        // ZERO CLONES check: every placed item in a level has a distinct itemId!
        final uniqueIds = items.map((i) => i.itemId).toSet();
        expect(
          uniqueIds.length,
          items.length,
          reason: 'Level $lv contains duplicate/twin itemIds!',
        );

        for (final bp in levelDef.baskets) {
          final count = items.where((i) => i.categoryKey == bp.categoryKey).length;
          expect(count, bp.count, reason: 'Level $lv category ${bp.categoryKey} mismatch');
          for (final id in bp.itemIds) {
            expect(OfficeCatalog.items.containsKey(id), isTrue);
          }
        }

        for (final it in items) {
          expect(it.normX, inInclusiveRange(0.10, 0.90));
          expect(it.normY, inInclusiveRange(0.32, 0.86));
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

      expect(state.data.themeStyle, AppThemeStyle.daylight);
      expect(state.data.currentLevel, 1);
      expect(state.canClaimDailyReward, isTrue);

      final daily = await state.claimDailyReward();
      expect(daily, isNotNull);
      expect(daily!.day, 1);
      expect(state.canClaimDailyReward, isFalse);

      await state.recordLevelVictory(
        levelNumber: 1,
        itemsTidied: 24,
        maxComboInLevel: 6,
        noTrayOverflow: true,
        coinsEarned: 35,
      );
      expect(state.data.currentLevel, 2);
      expect(state.data.highestCompletedLevel, 1);

      final firstAch = OfficeCatalog.achievements.firstWhere((a) => a.id == 'first_office');
      final comboAch = OfficeCatalog.achievements.firstWhere((a) => a.id == 'combo_5');
      expect(state.isAchievementClaimable(firstAch), isTrue);
      expect(state.isAchievementClaimable(comboAch), isTrue);

      final beforeCoins = state.data.coins;
      final claimed = await state.claimAchievement(firstAch);
      expect(claimed, isTrue);
      expect(state.data.coins, beforeCoins + firstAch.coinReward);

      await state.activateRemoveAds();
      expect(state.data.removeAdsOwned, isTrue);
      expect(state.ads.removeAds, isTrue);
    });
  });
}
