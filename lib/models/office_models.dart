import 'dart:ui';

enum SurfaceKind {
  deskTop,
  lowTable,
  rugFloor,
}

enum SurfacePreference {
  deskOnly,      // Mugs, donuts, keyboards, mice, lamps, staplers, clocks, succulents -> NEVER on floor!
  floorOnly,     // Briefcases -> ALWAYS upright on rug/floor!
  deskPreferred, // Laptops, notebooks, phones, badges -> prefers desk, can sit on rug
  anySurface,    // Folders, clipboards, bottles, lunch bags, cables, headphones -> desk or rug
}

class SurfaceSlot {
  final double x;
  final double y;
  final SurfaceKind kind;
  final double flatTiltDeg;

  const SurfaceSlot(
    this.x,
    this.y,
    this.kind, {
    this.flatTiltDeg = 0.0,
  });
}

class OfficeItemDef {
  final String id;
  final String name;
  final String categoryKey;
  final String categoryLabel;
  final String assetPath;
  final double baseScale;
  final bool isUpright;
  final SurfacePreference surfacePref;
  final double shadowWidthFactor;

  const OfficeItemDef({
    required this.id,
    required this.name,
    required this.categoryKey,
    required this.categoryLabel,
    required this.assetPath,
    this.baseScale = 1.0,
    this.isUpright = true,
    this.surfacePref = SurfacePreference.anySurface,
    this.shadowWidthFactor = 0.72,
  });
}

enum PlacedItemState {
  inRoom,
  flyingToBasket,
  flyingToTray,
  inTray,
  collected,
}

class PlacedItem {
  final String uid;
  final String itemId;
  final String categoryKey;
  final double normX;
  final double normY;
  final double rotationDeg;
  final double scale;
  final int layer;
  PlacedItemState state;

  PlacedItem({
    required this.uid,
    required this.itemId,
    required this.categoryKey,
    required this.normX,
    required this.normY,
    required this.rotationDeg,
    required this.scale,
    required this.layer,
    this.state = PlacedItemState.inRoom,
  });
}

class BasketOrder {
  final String id;
  final String categoryKey;
  final String label;
  final String sampleItemId;
  final int requiredCount;
  int collectedCount;
  final List<String> collectedItemIds;
  bool isCompleting;
  bool isCompleted;

  BasketOrder({
    required this.id,
    required this.categoryKey,
    required this.label,
    required this.sampleItemId,
    required this.requiredCount,
    this.collectedCount = 0,
    List<String>? collectedItemIds,
    this.isCompleting = false,
    this.isCompleted = false,
  }) : collectedItemIds = collectedItemIds ?? <String>[];

  bool get isFull => collectedCount >= requiredCount;
}

class RoomZone {
  final double cx;
  final double cy;
  final double rx;
  final double ry;
  final double weight;

  const RoomZone({
    required this.cx,
    required this.cy,
    required this.rx,
    required this.ry,
    this.weight = 1.0,
  });
}

class BasketBlueprint {
  final String categoryKey;
  final String label;
  final List<String> itemIds;
  final int count;

  const BasketBlueprint({
    required this.categoryKey,
    required this.label,
    required this.itemIds,
    required this.count,
  });
}

class OfficeLevelDef {
  final int levelNumber;
  final String roomTitle;
  final String departmentTag;
  final String description;
  final String roomAsset;
  final List<SurfaceSlot> slots;
  final List<BasketBlueprint> baskets;
  final int seed;
  final int coinReward;

  const OfficeLevelDef({
    required this.levelNumber,
    required this.roomTitle,
    required this.departmentTag,
    required this.description,
    required this.roomAsset,
    required this.slots,
    required this.baskets,
    required this.seed,
    required this.coinReward,
  });

  int get totalItems => baskets.fold<int>(0, (sum, b) => sum + b.count);
}

class AchievementDef {
  final String id;
  final String title;
  final String description;
  final int target;
  final int coinReward;
  final String iconKey;

  const AchievementDef({
    required this.id,
    required this.title,
    required this.description,
    required this.target,
    required this.coinReward,
    required this.iconKey,
  });
}

class DailyRewardDef {
  final int day;
  final String title;
  final int coins;
  final int hints;
  final int gloves;

  const DailyRewardDef({
    required this.day,
    required this.title,
    this.coins = 0,
    this.hints = 0,
    this.gloves = 0,
  });
}

class FlyingItemAnim {
  final String id;
  final String itemId;
  final Offset startGlobal;
  final Offset endGlobal;
  final double startScale;
  final double endScale;
  final double startRotationDeg;
  final bool toBasket;
  final int targetIndex;
  final String? basketId;
  final String placedUid;
  final int startTimeMs;
  final int durationMs;

  const FlyingItemAnim({
    required this.id,
    required this.itemId,
    required this.startGlobal,
    required this.endGlobal,
    required this.startScale,
    required this.endScale,
    required this.startRotationDeg,
    required this.toBasket,
    required this.targetIndex,
    this.basketId,
    required this.placedUid,
    required this.startTimeMs,
    required this.durationMs,
  });
}
