import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import '../data/office_catalog.dart';
import '../models/office_models.dart';
import '../state/game_app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/tidy_chrome.dart';

class GameplayScreen extends StatefulWidget {
  final GameAppState appState;
  final int levelNumber;

  const GameplayScreen({
    super.key,
    required this.appState,
    required this.levelNumber,
  });

  @override
  State<GameplayScreen> createState() => _GameplayScreenState();
}

class _GameplayScreenState extends State<GameplayScreen>
    with TickerProviderStateMixin {
  late OfficeLevelDef _level;
  late List<PlacedItem> _items;
  final List<BasketOrder> _queue = [];
  final List<BasketOrder?> _activeBaskets = [null, null, null];
  bool _thirdBasketUnlocked = false;
  final List<int> _basketBounceNonces = [0, 0, 0];

  int _unlockedTraySlots = 5;
  final List<PlacedItem?> _traySlots = List<PlacedItem?>.filled(7, null);

  final GlobalKey _stackRootKey = GlobalKey();
  final List<GlobalKey> _basketKeys = [GlobalKey(), GlobalKey(), GlobalKey()];
  final List<GlobalKey> _traySlotKeys = List.generate(7, (_) => GlobalKey());
  final Map<String, GlobalKey> _itemKeys = {};

  final TransformationController _viewController = TransformationController();
  late final Ticker _fxTicker;
  int _nowMs = 0;

  // Active Bézier flight items + sparkle/confetti particles
  final List<FlyingItemAnim> _flyingItems = [];
  final List<_SparkleParticle> _particles = [];
  final Map<String, int> _wiggleEndMs = {};

  // Combo & feedback callouts
  int _comboStreak = 0;
  int _maxCombo = 0;
  int _lastMatchMs = 0;
  String? _calloutText;
  int _calloutNonce = 0;
  bool _hadTrayOverflow = false;

  // Hint target highlight
  String? _hintedUid;
  Timer? _hintTimer;

  // Cleanliness donut milestone popup
  bool _showCleanDonut = false;
  Timer? _donutTimer;

  // Victory state
  bool _victoryTriggered = false;
  bool _showVictoryModal = false;
  int _earnedCoins = 0;
  bool _doubledCoins = false;

  final math.Random _rng = math.Random();

  @override
  void initState() {
    super.initState();
    _initLevel(widget.levelNumber);
    _fxTicker = createTicker(_onTick)..start();
  }

  void _initLevel(int levelNumber) {
    _level = OfficeCatalog.getLevel(levelNumber);
    _items = OfficeCatalog.buildLevelItems(_level);
    _itemKeys.clear();
    for (final it in _items) {
      _itemKeys[it.uid] = GlobalKey();
    }

    _queue.clear();
    for (int i = 0; i < _level.baskets.length; i++) {
      final bp = _level.baskets[i];
      _queue.add(BasketOrder(
        id: 'B_${levelNumber}_$i',
        categoryKey: bp.categoryKey,
        label: bp.label,
        sampleItemId: bp.itemIds.first,
        requiredCount: bp.count,
      ));
    }

    _activeBaskets[0] = _queue.isNotEmpty ? _queue.removeAt(0) : null;
    _activeBaskets[1] = _queue.isNotEmpty ? _queue.removeAt(0) : null;
    _activeBaskets[2] = null;
    _thirdBasketUnlocked = false;
    _unlockedTraySlots = 5;
    for (int i = 0; i < 7; i++) {
      _traySlots[i] = null;
    }

    _flyingItems.clear();
    _particles.clear();
    _wiggleEndMs.clear();
    _comboStreak = 0;
    _maxCombo = 0;
    _hadTrayOverflow = false;
    _hintedUid = null;
    _victoryTriggered = false;
    _showVictoryModal = false;
    _doubledCoins = false;
    _viewController.value = Matrix4.identity();
  }

  @override
  void dispose() {
    _fxTicker.dispose();
    _hintTimer?.cancel();
    _donutTimer?.cancel();
    _viewController.dispose();
    super.dispose();
  }

  void _onTick(Duration elapsed) {
    final prevMs = _nowMs;
    _nowMs = elapsed.inMilliseconds;
    final dt = ((_nowMs - prevMs).clamp(1, 50)) / 1000.0;

    bool needsRepaint = false;

    // Emit colorful Tidy Room confetti sparkle trail behind every flying item!
    if (_flyingItems.isNotEmpty) {
      needsRepaint = true;
      final completed = <FlyingItemAnim>[];
      for (final anim in _flyingItems) {
        final t = ((_nowMs - anim.startTimeMs) / anim.durationMs).clamp(0.0, 1.0);
        if (anim.toBasket && _rng.nextDouble() < 0.72) {
          final pos = _evalBezierPos(anim, Curves.easeInOutCubic.transform(t));
          _spawnTrailDot(pos);
        }
        if (t >= 1.0) {
          completed.add(anim);
        }
      }
      for (final done in completed) {
        _flyingItems.remove(done);
        _onFlightArrived(done);
      }
    }

    // Update particles
    if (_particles.isNotEmpty) {
      needsRepaint = true;
      for (int i = _particles.length - 1; i >= 0; i--) {
        final p = _particles[i];
        p.age += dt;
        if (p.age >= p.life) {
          _particles.removeAt(i);
        } else {
          p.x += p.vx * dt;
          p.y += p.vy * dt;
          p.vy += p.gravity * dt;
          p.rotation += p.spin * dt;
        }
      }
    }

    // Update wiggle timers
    if (_wiggleEndMs.isNotEmpty) {
      needsRepaint = true;
      _wiggleEndMs.removeWhere((_, endMs) => _nowMs >= endMs);
    }

    if (needsRepaint && mounted) {
      setState(() {});
    }
  }

  Offset _evalBezierPos(FlyingItemAnim anim, double t) {
    final p0 = anim.startGlobal;
    final p2 = anim.endGlobal;
    // Playful high arc curving gracefully outward
    final midX = (p0.dx + p2.dx) * 0.5 + (p0.dx > p2.dx ? -36.0 : 36.0);
    final midY = math.min(p0.dy, p2.dy) - (anim.toBasket ? 92.0 : 54.0);
    final p1 = Offset(midX, midY);
    final u = 1.0 - t;
    return Offset(
      u * u * p0.dx + 2 * u * t * p1.dx + t * t * p2.dx,
      u * u * p0.dy + 2 * u * t * p1.dy + t * t * p2.dy,
    );
  }

  static const List<Color> _trailColors = [
    Color(0xFF39D7FF), // Cyan
    Color(0xFFFFD54F), // Sun yellow
    Color(0xFF5AE87A), // Mint green
    Color(0xFFFF7BAC), // Coral pink
    Color(0xFFFF9F43), // Warm orange
  ];

  void _spawnTrailDot(Offset pos) {
    _particles.add(_SparkleParticle(
      x: pos.dx + (_rng.nextDouble() - 0.5) * 16,
      y: pos.dy + (_rng.nextDouble() - 0.5) * 16,
      vx: (_rng.nextDouble() - 0.5) * 44,
      vy: (_rng.nextDouble() - 0.2) * 42,
      gravity: 65,
      size: 4.5 + _rng.nextDouble() * 5.0,
      color: _trailColors[_rng.nextInt(_trailColors.length)],
      life: 0.36 + _rng.nextDouble() * 0.22,
      isStar: _rng.nextBool(),
      rotation: _rng.nextDouble() * math.pi,
      spin: (_rng.nextDouble() - 0.5) * 6,
    ));
  }

  void _spawnCelebrationBurst(Offset center, {int count = 20, double spread = 170}) {
    for (int i = 0; i < count; i++) {
      final angle = _rng.nextDouble() * math.pi * 2;
      final speed = 40 + _rng.nextDouble() * spread;
      _particles.add(_SparkleParticle(
        x: center.dx,
        y: center.dy,
        vx: math.cos(angle) * speed,
        vy: math.sin(angle) * speed - 55,
        gravity: 220,
        size: 5.5 + _rng.nextDouble() * 6.0,
        color: _trailColors[_rng.nextInt(_trailColors.length)],
        life: 0.55 + _rng.nextDouble() * 0.45,
        isStar: i % 2 == 0,
        rotation: _rng.nextDouble() * math.pi,
        spin: (_rng.nextDouble() - 0.5) * 9,
      ));
    }
  }

  Offset? _centerOfKey(GlobalKey key) {
    final rootBox = _stackRootKey.currentContext?.findRenderObject() as RenderBox?;
    final box = key.currentContext?.findRenderObject() as RenderBox?;
    if (rootBox == null || box == null || !box.hasSize) return null;
    final global = box.localToGlobal(box.size.center(Offset.zero));
    return rootBox.globalToLocal(global);
  }

  /// Checks if a higher-layer item heavily overlaps the center of [target].
  List<PlacedItem> _findBlockers(PlacedItem target) {
    final blockers = <PlacedItem>[];
    for (final other in _items) {
      if (other.state != PlacedItemState.inRoom) continue;
      if (other.layer <= target.layer) continue;
      final dx = (other.normX - target.normX).abs();
      final dy = (other.normY - target.normY).abs();
      // Tight center-overlap radius so poking exposed corners feels fair & responsive!
      if (dx < 0.048 && dy < 0.032) {
        blockers.add(other);
      }
    }
    return blockers;
  }

  int _findMatchingBasketIndex(String categoryKey) {
    for (int i = 0; i < 3; i++) {
      final b = _activeBaskets[i];
      if (b != null && !b.isCompleting && !b.isCompleted && b.categoryKey == categoryKey) {
        if (_effectiveCountForBasket(b) < b.requiredCount) {
          return i;
        }
      }
    }
    return -1;
  }

  int _effectiveCountForBasket(BasketOrder b) {
    final inFlight = _flyingItems
        .where((f) => f.toBasket && f.basketId == b.id)
        .length;
    return b.collectedCount + inFlight;
  }

  int _firstFreeTraySlot() {
    for (int i = 0; i < _unlockedTraySlots; i++) {
      final occupied = _traySlots[i] != null ||
          _flyingItems.any((f) => !f.toBasket && f.targetIndex == i);
      if (!occupied) return i;
    }
    return -1;
  }

  void _onRoomItemTap(PlacedItem item) {
    if (_victoryTriggered || item.state != PlacedItemState.inRoom) return;

    // 1. Check occlusion blockers
    final blockers = _findBlockers(item);
    if (blockers.isNotEmpty) {
      widget.appState.audio.playBlocked();
      for (final b in blockers) {
        _wiggleEndMs[b.uid] = _nowMs + 340;
      }
      setState(() {});
      return;
    }

    // Clear hint if tapped
    if (_hintedUid == item.uid) {
      _hintedUid = null;
    }

    final startPos = _centerOfKey(_itemKeys[item.uid]!) ?? const Offset(180, 420);

    // 2. Does it match an active basket?
    final basketIdx = _findMatchingBasketIndex(item.categoryKey);
    if (basketIdx != -1) {
      _launchItemToBasket(item, basketIdx, startPos, fromTray: false);
      return;
    }

    // 3. Otherwise move into Holding Tray (digging through piles!)
    final freeSlot = _firstFreeTraySlot();
    if (freeSlot == -1) {
      _hadTrayOverflow = true;
      widget.appState.audio.playBlocked();
      _showTrayFullDialog();
      return;
    }

    // Using tray resets rapid direct-match combo
    _comboStreak = 0;
    widget.appState.audio.playPick();
    item.state = PlacedItemState.flyingToTray;

    final endPos = _centerOfKey(_traySlotKeys[freeSlot]) ?? Offset(60.0 + freeSlot * 48, 210);
    _flyingItems.add(FlyingItemAnim(
      id: 'fly_${item.uid}_$_nowMs',
      itemId: item.itemId,
      startGlobal: startPos,
      endGlobal: endPos,
      startScale: 1.0,
      endScale: 0.52,
      startRotationDeg: item.rotationDeg,
      toBasket: false,
      targetIndex: freeSlot,
      placedUid: item.uid,
      startTimeMs: _nowMs,
      durationMs: 320,
    ));
    setState(() {});
  }

  void _launchItemToBasket(
    PlacedItem item,
    int basketIdx,
    Offset startPos, {
    required bool fromTray,
  }) {
    final basket = _activeBaskets[basketIdx];
    if (basket == null) return;

    widget.appState.audio.playPick();
    item.state = PlacedItemState.flyingToBasket;

    final endPos = _centerOfKey(_basketKeys[basketIdx]) ?? Offset(90.0 + basketIdx * 105, 110);
    _flyingItems.add(FlyingItemAnim(
      id: 'fly_${item.uid}_$_nowMs',
      itemId: item.itemId,
      startGlobal: startPos,
      endGlobal: endPos,
      startScale: fromTray ? 0.58 : 1.0,
      endScale: 0.45,
      startRotationDeg: fromTray ? 0 : item.rotationDeg,
      toBasket: true,
      targetIndex: basketIdx,
      basketId: basket.id,
      placedUid: item.uid,
      startTimeMs: _nowMs,
      durationMs: fromTray ? 340 : 410,
    ));

    if (!fromTray) {
      // Track streak callouts ("Nice!", "Tidy!", "On Fire!", "Spotless!")
      if (_nowMs - _lastMatchMs <= 3400) {
        _comboStreak++;
      } else {
        _comboStreak = 1;
      }
      _lastMatchMs = _nowMs;
      if (_comboStreak > _maxCombo) _maxCombo = _comboStreak;

      if (_comboStreak == 3) {
        _triggerCallout('Nice!');
      } else if (_comboStreak == 5) {
        _triggerCallout('On Fire!');
      } else if (_comboStreak == 8) {
        _triggerCallout('Spotless!');
      } else if (_comboStreak >= 11 && _comboStreak % 4 == 0) {
        _triggerCallout('Unstoppable!');
      }
    }

    setState(() {});
  }

  void _triggerCallout(String text) {
    _calloutText = text;
    _calloutNonce++;
    Future.delayed(const Duration(milliseconds: 1150), () {
      if (mounted && _calloutText == text) {
        setState(() => _calloutText = null);
      }
    });
  }

  void _onFlightArrived(FlyingItemAnim anim) {
    final item = _items.firstWhere((e) => e.uid == anim.placedUid);

    if (!anim.toBasket) {
      item.state = PlacedItemState.inTray;
      _traySlots[anim.targetIndex] = item;
      widget.appState.audio.playTrayDrop();
      // Check if tray is now full with zero matches -> prompt rescue smoothly
      _checkTrayOverflowAfterLand();
      return;
    }

    // Arrived at basket!
    item.state = PlacedItemState.collected;
    final bIdx = anim.targetIndex;
    final basket = _activeBaskets[bIdx];
    if (basket == null || basket.id != anim.basketId) return;

    basket.collectedCount++;
    basket.collectedItemIds.add(item.itemId);
    _basketBounceNonces[bIdx]++;
    widget.appState.audio.playBasketLand();
    _spawnCelebrationBurst(anim.endGlobal, count: 9, spread: 95);

    if (basket.isFull && !basket.isCompleting) {
      _completeBasket(bIdx);
    } else {
      _checkLevelVictory();
    }
  }

  void _completeBasket(int bIdx) {
    final basket = _activeBaskets[bIdx];
    if (basket == null) return;
    basket.isCompleting = true;
    widget.appState.audio.playBasketComplete();

    final pos = _centerOfKey(_basketKeys[bIdx]) ?? Offset(120.0 + bIdx * 100, 110);
    _spawnCelebrationBurst(pos, count: 24, spread: 160);
    _flashCleanlinessDonut();

    Future.delayed(const Duration(milliseconds: 560), () {
      if (!mounted) return;
      basket.isCompleted = true;
      setState(() {
        if (_queue.isNotEmpty) {
          _activeBaskets[bIdx] = _queue.removeAt(0);
          _basketBounceNonces[bIdx]++;
        } else {
          _activeBaskets[bIdx] = null;
        }
      });

      // Auto-pull any matching items already waiting in the holding tray!
      Future.delayed(const Duration(milliseconds: 180), () {
        if (mounted) _autoDrainMatchingTrayItems();
      });
      _checkLevelVictory();
    });
  }

  void _autoDrainMatchingTrayItems() {
    int staggerIndex = 0;
    for (int slot = 0; slot < _unlockedTraySlots; slot++) {
      final trayItem = _traySlots[slot];
      if (trayItem == null) continue;
      final bIdx = _findMatchingBasketIndex(trayItem.categoryKey);
      if (bIdx != -1) {
        final startPos =
            _centerOfKey(_traySlotKeys[slot]) ?? Offset(55.0 + slot * 48, 210);
        _traySlots[slot] = null;
        // Reserve immediately so basket doesn't over-fill
        trayItem.state = PlacedItemState.flyingToBasket;
        final delayMs = staggerIndex * 95;
        staggerIndex++;
        if (delayMs == 0) {
          _launchItemToBasket(trayItem, bIdx, startPos, fromTray: true);
        } else {
          Future.delayed(Duration(milliseconds: delayMs), () {
            if (mounted) {
              _launchItemToBasket(trayItem, bIdx, startPos, fromTray: true);
            }
          });
        }
      }
    }
    if (staggerIndex > 0) {
      setState(() {});
    }
  }

  void _checkTrayOverflowAfterLand() {
    if (_flyingItems.isNotEmpty) return;
    final hasFree = _firstFreeTraySlot() != -1;
    if (hasFree) return;

    // Check if any item currently in tray actually matches an active basket
    for (int i = 0; i < _unlockedTraySlots; i++) {
      final it = _traySlots[i];
      if (it != null && _findMatchingBasketIndex(it.categoryKey) != -1) {
        _autoDrainMatchingTrayItems();
        return;
      }
    }

    // Check if any accessible item in room matches an active basket
    final hasRoomMatch = _items.any((it) =>
        it.state == PlacedItemState.inRoom &&
        _findMatchingBasketIndex(it.categoryKey) != -1 &&
        _findBlockers(it).isEmpty);
    if (!hasRoomMatch) {
      _hadTrayOverflow = true;
      Future.delayed(const Duration(milliseconds: 220), () {
        if (mounted && !_victoryTriggered) {
          _showTrayFullDialog();
        }
      });
    }
  }

  void _flashCleanlinessDonut() {
    _donutTimer?.cancel();
    setState(() => _showCleanDonut = true);
    _donutTimer = Timer(const Duration(milliseconds: 2400), () {
      if (mounted) setState(() => _showCleanDonut = false);
    });
  }

  double get _cleanProgress {
    if (_items.isEmpty) return 1.0;
    final done = _items.where((i) => i.state == PlacedItemState.collected).length;
    return done / _items.length;
  }

  void _checkLevelVictory() {
    if (_victoryTriggered) return;
    final remaining = _items.where((i) => i.state != PlacedItemState.collected).length;
    if (remaining == 0) {
      _victoryTriggered = true;
      _showCleanDonut = true;
      widget.appState.audio.playLevelWin();

      // Celebrate over the spotless clean office!
      final size = MediaQuery.of(context).size;
      _spawnCelebrationBurst(Offset(size.width * 0.5, size.height * 0.42), count: 44, spread: 240);
      Future.delayed(const Duration(milliseconds: 350), () {
        if (mounted) {
          _spawnCelebrationBurst(Offset(size.width * 0.3, size.height * 0.35), count: 24, spread: 190);
          _spawnCelebrationBurst(Offset(size.width * 0.7, size.height * 0.35), count: 24, spread: 190);
        }
      });

      final comboBonus = math.min(20, _maxCombo * 2);
      _earnedCoins = _level.coinReward + comboBonus;
      widget.appState.recordLevelVictory(
        levelNumber: _level.levelNumber,
        itemsTidied: _items.length,
        maxComboInLevel: _maxCombo,
        noTrayOverflow: !_hadTrayOverflow,
        coinsEarned: _earnedCoins,
      );

      // Pause 1.15s so the player admires the gleaming clean room before victory card opens!
      Future.delayed(const Duration(milliseconds: 1150), () {
        if (mounted) {
          setState(() => _showVictoryModal = true);
        }
      });
    }
  }

  // --- Rewarded Ad Actions (Fill Basket, Unlock 3rd Basket, Extra Tray Slots) ---
  void _onFillBasketAd(int bIdx) {
    final basket = _activeBaskets[bIdx];
    if (basket == null || basket.isCompleting || _victoryTriggered) return;
    widget.appState.audio.playButton();

    widget.appState.ads.showRewardedAd(onRewardEarned: () {
      if (!mounted) return;
      _autoFillBasket(bIdx);
    });
  }

  void _autoFillBasket(int bIdx) {
    final basket = _activeBaskets[bIdx];
    if (basket == null || basket.isCompleting) return;

    int needed = basket.requiredCount - _effectiveCountForBasket(basket);
    if (needed <= 0) return;

    int stagger = 0;
    // First pull matching items from tray
    for (int s = 0; s < _unlockedTraySlots && needed > 0; s++) {
      final it = _traySlots[s];
      if (it != null && it.categoryKey == basket.categoryKey) {
        final pos = _centerOfKey(_traySlotKeys[s]) ?? Offset(60.0 + s * 45, 210);
        _traySlots[s] = null;
        it.state = PlacedItemState.flyingToBasket;
        needed--;
        final d = stagger * 85;
        stagger++;
        Future.delayed(Duration(milliseconds: d), () {
          if (mounted) _launchItemToBasket(it, bIdx, pos, fromTray: true);
        });
      }
    }

    // Then sweep remaining matching items directly from the room!
    final candidates = _items
        .where((i) => i.state == PlacedItemState.inRoom && i.categoryKey == basket.categoryKey)
        .toList();
    for (final it in candidates) {
      if (needed <= 0) break;
      final pos = _centerOfKey(_itemKeys[it.uid]!) ?? const Offset(190, 440);
      it.state = PlacedItemState.flyingToBasket;
      needed--;
      final d = stagger * 85;
      stagger++;
      Future.delayed(Duration(milliseconds: d), () {
        if (mounted) _launchItemToBasket(it, bIdx, pos, fromTray: false);
      });
    }
    setState(() {});
  }

  void _onUnlockThirdBasket() {
    if (_thirdBasketUnlocked || _victoryTriggered) return;
    widget.appState.audio.playButton();
    widget.appState.ads.showRewardedAd(onRewardEarned: () {
      if (!mounted) return;
      setState(() {
        _thirdBasketUnlocked = true;
        if (_queue.isNotEmpty) {
          _activeBaskets[2] = _queue.removeAt(0);
          _basketBounceNonces[2]++;
        }
      });
      widget.appState.audio.playBasketComplete();
      Future.delayed(const Duration(milliseconds: 160), () {
        if (mounted) _autoDrainMatchingTrayItems();
      });
    });
  }

  void _onUnlockExtraTraySlot() {
    if (_unlockedTraySlots >= 7 || _victoryTriggered) return;
    widget.appState.audio.playButton();
    widget.appState.ads.showRewardedAd(onRewardEarned: () {
      if (!mounted) return;
      setState(() {
        _unlockedTraySlots = math.min(7, _unlockedTraySlots + 1);
      });
      widget.appState.audio.playCoin();
    });
  }

  // --- Boosters: Hint Magnifying Glass & Tidy Glove ---
  Future<void> _onHintBoosterTap() async {
    if (_victoryTriggered) return;
    widget.appState.audio.playButton();

    if (widget.appState.data.hintBoosters <= 0) {
      _showGetBoosterDialog(isHint: true);
      return;
    }

    // Find an active matching item in the room (preferring accessible one first)
    PlacedItem? target;
    for (final it in _items.reversed) {
      if (it.state == PlacedItemState.inRoom &&
          _findMatchingBasketIndex(it.categoryKey) != -1 &&
          _findBlockers(it).isEmpty) {
        target = it;
        break;
      }
    }
    // If all matching items are buried, highlight the top blocker above one!
    if (target == null) {
      for (final it in _items.reversed) {
        if (it.state == PlacedItemState.inRoom &&
            _findMatchingBasketIndex(it.categoryKey) != -1) {
          final blockers = _findBlockers(it);
          target = blockers.isNotEmpty ? blockers.last : it;
          break;
        }
      }
    }
    if (target == null) return;

    await widget.appState.useHintBooster();
    _hintTimer?.cancel();
    setState(() {
      _hintedUid = target!.uid;
      // Reset zoom gently so hinted object is clearly visible
      _viewController.value = Matrix4.identity();
    });
    _hintTimer = Timer(const Duration(seconds: 4), () {
      if (mounted) setState(() => _hintedUid = null);
    });
  }

  Future<void> _onGloveBoosterTap() async {
    if (_victoryTriggered) return;
    widget.appState.audio.playButton();

    if (widget.appState.data.gloveBoosters <= 0) {
      _showGetBoosterDialog(isHint: false);
      return;
    }

    // Find leftmost active basket with remaining slots
    int targetBasketIdx = -1;
    for (int i = 0; i < 3; i++) {
      final b = _activeBaskets[i];
      if (b != null && !b.isCompleting && _effectiveCountForBasket(b) < b.requiredCount) {
        targetBasketIdx = i;
        break;
      }
    }
    if (targetBasketIdx == -1) return;

    await widget.appState.useGloveBooster();
    final basket = _activeBaskets[targetBasketIdx]!;
    int sweepCount = math.min(3, basket.requiredCount - _effectiveCountForBasket(basket));
    int stagger = 0;

    for (final it in _items.reversed) {
      if (sweepCount <= 0) break;
      if (it.state == PlacedItemState.inRoom && it.categoryKey == basket.categoryKey) {
        final pos = _centerOfKey(_itemKeys[it.uid]!) ?? const Offset(190, 440);
        it.state = PlacedItemState.flyingToBasket;
        sweepCount--;
        final d = stagger * 95;
        stagger++;
        Future.delayed(Duration(milliseconds: d), () {
          if (mounted) _launchItemToBasket(it, targetBasketIdx, pos, fromTray: false);
        });
      }
    }
    setState(() {});
  }

  void _showGetBoosterDialog({required bool isHint}) {
    final title = isHint ? 'Need More Hints?' : 'Need Tidy Gloves?';
    final cost = isHint ? 35 : 50;
    showDialog<void>(
      context: context,
      builder: (ctx) => _StyledPopupDialog(
        title: title,
        body: isHint
            ? 'Highlight the next matching office supply instantly with a golden beacon.'
            : 'Automatically sweep up to 3 matching supplies straight into an active basket.',
        actions: [
          GlossyPillButton(
            topColor: TidyPalette.amberLight,
            bottomColor: TidyPalette.amber,
            borderColor: TidyPalette.amberDark,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
            onTap: () {
              Navigator.pop(ctx);
              widget.appState.ads.showRewardedAd(onRewardEarned: () {
                widget.appState.addBoosters(
                  hints: isHint ? 1 : 0,
                  gloves: isHint ? 0 : 1,
                );
                if (mounted) setState(() {});
              });
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  widget.appState.data.removeAdsOwned
                      ? Icons.auto_awesome_rounded
                      : Icons.movie_creation_rounded,
                  color: Colors.white,
                  size: 18,
                ),
                const SizedBox(width: 6),
                Text('Free +1', style: TidyTextStyles.display(15)),
              ],
            ),
          ),
          const SizedBox(height: 10),
          GlossyPillButton(
            topColor: TidyPalette.royalBlueLight,
            bottomColor: TidyPalette.royalBlue,
            borderColor: TidyPalette.royalBlueDark,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
            onTap: widget.appState.data.coins >= cost
                ? () async {
                    Navigator.pop(ctx);
                    final ok = await widget.appState.spendCoins(cost);
                    if (ok) {
                      await widget.appState.addBoosters(
                        hints: isHint ? 2 : 0,
                        gloves: isHint ? 0 : 2,
                      );
                      if (mounted) setState(() {});
                    }
                  }
                : null,
            child: Text('Buy +2 ($cost Coins)', style: TidyTextStyles.display(15)),
          ),
        ],
      ),
    );
  }

  void _showTrayFullDialog() {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => _StyledPopupDialog(
        title: 'Holding Tray Full!',
        body:
            'Your organizer tray has no empty slots left. Clear 3 items back into the office or unlock an extra slot to keep tidying without losing progress.',
        actions: [
          GlossyPillButton(
            topColor: TidyPalette.emeraldLight,
            bottomColor: TidyPalette.emerald,
            borderColor: TidyPalette.emeraldDark,
            width: double.infinity,
            onTap: () {
              Navigator.pop(ctx);
              widget.appState.ads.showRewardedAd(onRewardEarned: () {
                if (!mounted) return;
                _rescueClearTray(3);
              });
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  widget.appState.data.removeAdsOwned
                      ? Icons.auto_awesome_rounded
                      : Icons.movie_creation_rounded,
                  color: Colors.white,
                  size: 19,
                ),
                const SizedBox(width: 8),
                Text('Clear 3 Slots (Free)', style: TidyTextStyles.display(15.5)),
              ],
            ),
          ),
          const SizedBox(height: 10),
          GlossyPillButton(
            topColor: TidyPalette.amberLight,
            bottomColor: TidyPalette.amber,
            borderColor: TidyPalette.amberDark,
            width: double.infinity,
            onTap: widget.appState.data.coins >= 40
                ? () async {
                    Navigator.pop(ctx);
                    final ok = await widget.appState.spendCoins(40);
                    if (ok && mounted) _rescueClearTray(3);
                  }
                : null,
            child: Text('Clear 3 Slots (40 Coins)', style: TidyTextStyles.display(15)),
          ),
          const SizedBox(height: 10),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              setState(() => _initLevel(_level.levelNumber));
            },
            child: Text(
              'Restart Level',
              style: TidyTextStyles.display(14, color: TidyPalette.coralRed),
            ),
          ),
        ],
      ),
    );
  }

  void _rescueClearTray(int count) {
    int cleared = 0;
    for (int i = _unlockedTraySlots - 1; i >= 0 && cleared < count; i--) {
      final it = _traySlots[i];
      if (it != null) {
        _traySlots[i] = null;
        it.state = PlacedItemState.inRoom;
        cleared++;
      }
    }
    if (_unlockedTraySlots < 7) {
      _unlockedTraySlots++;
    }
    widget.appState.audio.playBasketComplete();
    setState(() {});
  }

  void _showPauseSheet() {
    widget.appState.audio.playButton();
    showDialog<void>(
      context: context,
      builder: (ctx) => _StyledPopupDialog(
        title: 'Level ${_level.levelNumber} • ${_level.roomTitle}',
        body: _level.description,
        actions: [
          GlossyPillButton(
            topColor: TidyPalette.emeraldLight,
            bottomColor: TidyPalette.emerald,
            borderColor: TidyPalette.emeraldDark,
            width: double.infinity,
            onTap: () => Navigator.pop(ctx),
            child: Text('Resume Tidying', style: TidyTextStyles.display(16)),
          ),
          const SizedBox(height: 10),
          GlossyPillButton(
            topColor: TidyPalette.royalBlueLight,
            bottomColor: TidyPalette.royalBlue,
            borderColor: TidyPalette.royalBlueDark,
            width: double.infinity,
            onTap: () {
              Navigator.pop(ctx);
              setState(() => _initLevel(_level.levelNumber));
            },
            child: Text('Restart Office', style: TidyTextStyles.display(15.5)),
          ),
          const SizedBox(height: 10),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context);
            },
            child: Text(
              'Back to Home Hub',
              style: TidyTextStyles.display(14.5, color: TidyPalette.coralRed),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = TidyPalette.of(widget.appState.data.themeStyle);
    final adFree = widget.appState.data.removeAdsOwned;

    return Scaffold(
      backgroundColor: palette.roomBackdrop,
      body: Stack(
        key: _stackRootKey,
        fit: StackFit.expand,
        children: [
          // 1. FULL-BLEED Edge-to-Edge Zoomable & Pannable Corporate Office Canvas
          InteractiveViewer(
            transformationController: _viewController,
            minScale: 1.0,
            maxScale: 2.5,
            boundaryMargin: const EdgeInsets.all(50),
            child: SizedBox.expand(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final cw = constraints.maxWidth;
                  final ch = constraints.maxHeight;
                  // Realistic proportional base (~60px on 412px phone):
                  // mouse ~26px, mug ~29px, donut ~31px, folder ~43px, laptop ~62px, briefcase ~71px!
                  final itemBasePx = cw * 0.145;

                  return Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // Full-Bleed Corporate Office Interior (100% wall-to-wall, ZERO cream border!)
                      Positioned.fill(
                        child: Image.asset(
                          _level.roomAsset,
                          fit: BoxFit.cover,
                          alignment: Alignment.center,
                        ),
                      ),

                        // Subtle theme lighting tint (Night Shift / Warm Sunset)
                        if (palette.overlayTint.a > 0)
                          Positioned.fill(
                            child: IgnorePointer(
                              child: Container(color: palette.overlayTint),
                            ),
                          ),

                        // Layered Cluttered Office Sprites (surface-contoured, true-to-life scale, 48px min touch hitbox)
                        ..._items.where((i) => i.state == PlacedItemState.inRoom).map((item) {
                          final def = OfficeCatalog.items[item.itemId]!;
                          final sz = itemBasePx * item.scale;
                          final hitSz = math.max(sz, 46.0);
                          final left = item.normX * cw - hitSz * 0.5;
                          // Anchor upright objects solidly by their bottom base footprint
                          final top = def.isUpright
                              ? (item.normY * ch - hitSz * 0.5 - sz * 0.18)
                              : (item.normY * ch - hitSz * 0.5);
                          final isHinted = _hintedUid == item.uid;
                          final wiggleEnd = _wiggleEndMs[item.uid];
                          double wiggleDx = 0;
                          if (wiggleEnd != null) {
                            final remain = (wiggleEnd - _nowMs) / 340.0;
                            wiggleDx = math.sin(remain * math.pi * 6) * 7.5 * remain;
                          }

                          return Positioned(
                            key: ValueKey(item.uid),
                            left: left + wiggleDx,
                            top: top,
                            width: hitSz,
                            height: hitSz,
                            child: GestureDetector(
                              behavior: HitTestBehavior.translucent,
                              onTap: () => _onRoomItemTap(item),
                              child: Center(
                                child: SizedBox(
                                  width: sz,
                                  height: sz,
                                  child: Stack(
                                    alignment: Alignment.center,
                                    clipBehavior: Clip.none,
                                    children: [
                                      // Tight grounded warm-espresso elliptical contact shadow under base
                                      Positioned(
                                        bottom: sz * 0.04,
                                        width: sz * def.shadowWidthFactor,
                                        height: sz * 0.19,
                                        child: DecoratedBox(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.all(
                                              Radius.elliptical(sz * 0.5, sz * 0.13),
                                            ),
                                            gradient: RadialGradient(
                                              colors: [
                                                const Color(0xFF3D1D0A).withValues(alpha: 0.44),
                                                const Color(0xFF3D1D0A).withValues(alpha: 0.18),
                                                const Color(0xFF3D1D0A).withValues(alpha: 0.0),
                                              ],
                                              stops: const [0.0, 0.55, 1.0],
                                            ),
                                          ),
                                        ),
                                      ),
                                      // Gravity-locked sprite
                                      Transform.rotate(
                                        angle: item.rotationDeg * math.pi / 180.0,
                                        child: Container(
                                          key: _itemKeys[item.uid],
                                          child: Image.asset(
                                            def.assetPath,
                                            width: sz,
                                            height: sz,
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                      ),
                                      // Golden Hint Beacon Ring
                                      if (isHinted)
                                        _HintBeaconRing(size: math.max(sz * 1.25, 42.0)),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),

                        // Unified warm sunlit daylight wash across BOTH room and items
                        Positioned.fill(
                          child: IgnorePointer(
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topRight,
                                  end: Alignment.bottomLeft,
                                  colors: [
                                    const Color(0xFFFFF1CE).withValues(alpha: 0.10),
                                    const Color(0xFFFFE4AE).withValues(alpha: 0.03),
                                    const Color(0xFF4A2810).withValues(alpha: 0.05),
                                  ],
                                  stops: const [0.0, 0.50, 1.0],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),

          // 2. Top HUD: Level label, Settings gear, 3 Baskets Row, 7-Slot Holding Tray
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              bottom: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 6, 14, 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            OutlinedGameText(
                              'Level ${_level.levelNumber}',
                              fontSize: 22,
                              strokeColor: const Color(0xFF153B75),
                              strokeWidth: 4.5,
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.88),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: TidyPalette.royalBlue.withValues(alpha: 0.45),
                                ),
                              ),
                              child: Text(
                                _level.roomTitle,
                                style: TidyTextStyles.body(
                                  11.5,
                                  color: const Color(0xFF193C73),
                                  weight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),
                        // Glossy circular Settings gear button (exact Tidy Room top-right!)
                        GestureDetector(
                          onTap: _showPauseSheet,
                          child: Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: const LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [TidyPalette.royalBlueLight, TidyPalette.royalBlue],
                              ),
                              border: Border.all(color: Colors.white, width: 2.2),
                              boxShadow: [
                                const BoxShadow(
                                  color: TidyPalette.royalBlueDark,
                                  offset: Offset(0, 3),
                                  blurRadius: 0,
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.settings_rounded,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // 3 Storage Baskets Row
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        StorageBasketWidget(
                          key: _basketKeys[0],
                          order: _activeBaskets[0],
                          adFree: adFree,
                          bounceNonce: _basketBounceNonces[0],
                          onFillAdTap: _activeBaskets[0] != null
                              ? () => _onFillBasketAd(0)
                              : null,
                        ),
                        StorageBasketWidget(
                          key: _basketKeys[1],
                          order: _activeBaskets[1],
                          adFree: adFree,
                          bounceNonce: _basketBounceNonces[1],
                          onFillAdTap: _activeBaskets[1] != null
                              ? () => _onFillBasketAd(1)
                              : null,
                        ),
                        StorageBasketWidget(
                          key: _basketKeys[2],
                          order: _activeBaskets[2],
                          isLocked: !_thirdBasketUnlocked,
                          adFree: adFree,
                          bounceNonce: _basketBounceNonces[2],
                          onFillAdTap: _thirdBasketUnlocked && _activeBaskets[2] != null
                              ? () => _onFillBasketAd(2)
                              : null,
                          onUnlockAdTap: !_thirdBasketUnlocked
                              ? _onUnlockThirdBasket
                              : null,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 6),

                  // 7-Slot Holding Tray (5 open + 2 ad-locked)
                  HoldingTrayWidget(
                    slots: _traySlots,
                    unlockedSlots: _unlockedTraySlots,
                    slotKeys: _traySlotKeys,
                    adFree: adFree,
                    onUnlockExtraSlot: _onUnlockExtraTraySlot,
                  ),
                ],
              ),
            ),
          ),

          // 3. Dynamic Right-Side Cleanliness Progress Donut ("75% Clean")
          Positioned(
            right: 12,
            top: MediaQuery.of(context).size.height * 0.43,
            child: IgnorePointer(
              child: CleanlinessDonutWidget(
                progress: _cleanProgress,
                visible: _showCleanDonut,
              ),
            ),
          ),

          // 4. Center Arcade Combo Streak Callout ("On Fire!", "Spotless!")
          if (_calloutText != null)
            Center(
              child: IgnorePointer(
                child: TweenAnimationBuilder<double>(
                  key: ValueKey('callout_$_calloutNonce'),
                  tween: Tween(begin: 0.35, end: 1.0),
                  duration: const Duration(milliseconds: 360),
                  curve: Curves.elasticOut,
                  builder: (context, val, child) => Transform.scale(scale: val, child: child),
                  child: OutlinedGameText(
                    _calloutText!,
                    fontSize: 38,
                    strokeColor: const Color(0xFF6B2400),
                    strokeWidth: 6.5,
                    gradientColors: const [
                      Color(0xFFFFF59D),
                      Color(0xFFFFB74D),
                      Color(0xFFFF6D00),
                    ],
                  ),
                ),
              ),
            ),

          // 5. Bottom Corner Boosters (SafeArea padded so Android nav bar is never overlapped!)
          Positioned(
            left: 16,
            right: 16,
            bottom: 12,
            child: SafeArea(
              top: false,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleBoosterButton(
                    icon: Icons.search_rounded,
                    iconColor: Colors.white,
                    count: widget.appState.data.hintBoosters,
                    label: 'Hint',
                    onTap: _onHintBoosterTap,
                  ),
                  // Subtle pinch/zoom reset pill when zoomed in
                  GestureDetector(
                    onTap: () {
                      widget.appState.audio.playButton();
                      _viewController.value = Matrix4.identity();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.82),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: TidyPalette.royalBlue.withValues(alpha: 0.4)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.zoom_out_map_rounded,
                              size: 15, color: Color(0xFF1A4B91)),
                          const SizedBox(width: 4),
                          Text(
                            'Pinch to Zoom',
                            style: TidyTextStyles.body(
                              11.5,
                              color: const Color(0xFF1A4B91),
                              weight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  CircleBoosterButton(
                    icon: Icons.cleaning_services_rounded,
                    iconColor: const Color(0xFFFFE082),
                    count: widget.appState.data.gloveBoosters,
                    label: 'Auto-Pick',
                    onTap: _onGloveBoosterTap,
                  ),
                ],
              ),
            ),
          ),

          // 6. Flying Items Bézier Overlay + Multi-Color Confetti/Sparkle Trail Canvas
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(
                painter: _ParticlesPainter(particles: _particles),
              ),
            ),
          ),
          ..._flyingItems.map((anim) {
            final t = ((_nowMs - anim.startTimeMs) / anim.durationMs).clamp(0.0, 1.0);
            final eased = Curves.easeInOutCubic.transform(t);
            final pos = _evalBezierPos(anim, eased);
            // Elastic pop up mid-arc, then tuck cleanly into basket/tray
            final midLift = math.sin(eased * math.pi) * 0.36;
            final scale = anim.startScale + (anim.endScale - anim.startScale) * eased + midLift;
            final rot = (anim.startRotationDeg * (1 - eased) + math.sin(eased * math.pi) * 16.0) *
                math.pi /
                180.0;
            final def = OfficeCatalog.items[anim.itemId]!;

            return Positioned(
              left: pos.dx - 34,
              top: pos.dy - 34,
              width: 68,
              height: 68,
              child: IgnorePointer(
                child: Transform.rotate(
                  angle: rot,
                  child: Transform.scale(
                    scale: scale,
                    child: Image.asset(def.assetPath, fit: BoxFit.contain),
                  ),
                ),
              ),
            );
          }),

          // 7. Spotless Office Victory Modal Overlay
          if (_showVictoryModal)
            Container(
              color: Colors.black.withValues(alpha: 0.45),
              alignment: Alignment.center,
              padding: const EdgeInsets.all(24),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.65, end: 1.0),
                duration: const Duration(milliseconds: 360),
                curve: Curves.easeOutBack,
                builder: (context, val, child) => Transform.scale(scale: val, child: child),
                child: _buildVictoryCard(),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildVictoryCard() {
    final totalEarned = _doubledCoins ? _earnedCoins * 2 : _earnedCoins;
    return Container(
      constraints: const BoxConstraints(maxWidth: 350),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBF2),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: TidyPalette.royalBlue, width: 4),
        boxShadow: [
          const BoxShadow(
            color: TidyPalette.royalBlueDark,
            offset: Offset(0, 6),
            blurRadius: 0,
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.star_rounded, color: TidyPalette.amber, size: 36),
              Padding(
                padding: EdgeInsets.only(bottom: 10),
                child: Icon(Icons.star_rounded, color: TidyPalette.amber, size: 48),
              ),
              Icon(Icons.star_rounded, color: TidyPalette.amber, size: 36),
            ],
          ),
          const SizedBox(height: 6),
          const OutlinedGameText(
            'OFFICE SPOTLESS!',
            fontSize: 26,
            strokeColor: Color(0xFF144C9E),
            strokeWidth: 5,
            gradientColors: [Color(0xFFFFF59D), Color(0xFFFFB74D)],
          ),
          const SizedBox(height: 8),
          Text(
            'Level ${_level.levelNumber} • ${_level.roomTitle} is completely organized and ready for a productive day.',
            textAlign: TextAlign.justify,
            style: TidyTextStyles.body(14, color: const Color(0xFF4C403A)),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF1CE),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: TidyPalette.amber, width: 2),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.monetization_on_rounded,
                    color: TidyPalette.amberDark, size: 28),
                const SizedBox(width: 8),
                Text(
                  '+$totalEarned Coins',
                  style: TidyTextStyles.display(20, color: const Color(0xFF6B3E00)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (!_doubledCoins)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: GlossyPillButton(
                topColor: TidyPalette.amberLight,
                bottomColor: TidyPalette.amber,
                borderColor: TidyPalette.amberDark,
                width: double.infinity,
                onTap: () {
                  widget.appState.audio.playButton();
                  widget.appState.ads.showRewardedAd(onRewardEarned: () async {
                    await widget.appState.addCoins(_earnedCoins);
                    widget.appState.audio.playCoin();
                    if (mounted) {
                      setState(() => _doubledCoins = true);
                    }
                  });
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      widget.appState.data.removeAdsOwned
                          ? Icons.auto_awesome_rounded
                          : Icons.movie_creation_rounded,
                      color: Colors.white,
                      size: 19,
                    ),
                    const SizedBox(width: 8),
                    Text('Claim 2x (+$_earnedCoins)', style: TidyTextStyles.display(16)),
                  ],
                ),
              ),
            ),
          GlossyPillButton(
            topColor: TidyPalette.emeraldLight,
            bottomColor: TidyPalette.emerald,
            borderColor: TidyPalette.emeraldDark,
            width: double.infinity,
            onTap: () async {
              widget.appState.audio.playButton();
              await widget.appState.ads.maybeShowInterstitialAfterLevel();
              if (!mounted) return;
              Navigator.pop(context, true);
            },
            child: Text('Continue to Hub', style: TidyTextStyles.display(17)),
          ),
        ],
      ),
    );
  }
}

class _HintBeaconRing extends StatefulWidget {
  final double size;
  const _HintBeaconRing({required this.size});

  @override
  State<_HintBeaconRing> createState() => _HintBeaconRingState();
}

class _HintBeaconRingState extends State<_HintBeaconRing>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (context, _) {
        final s = 0.92 + _ctrl.value * 0.24;
        return Transform.scale(
          scale: s,
          child: Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFFFD54F), width: 4),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFFC107).withValues(alpha: 0.7),
                  blurRadius: 14,
                  spreadRadius: 2,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SparkleParticle {
  double x;
  double y;
  double vx;
  double vy;
  double gravity;
  double size;
  Color color;
  double life;
  double age = 0;
  bool isStar;
  double rotation;
  double spin;

  _SparkleParticle({
    required this.x,
    required this.y,
    required this.vx,
    required this.vy,
    required this.gravity,
    required this.size,
    required this.color,
    required this.life,
    required this.isStar,
    required this.rotation,
    required this.spin,
  });
}

class _ParticlesPainter extends CustomPainter {
  final List<_SparkleParticle> particles;
  _ParticlesPainter({required this.particles});

  @override
  void paint(Canvas canvas, Size size) {
    for (final p in particles) {
      final alpha = (1.0 - (p.age / p.life)).clamp(0.0, 1.0);
      final paint = Paint()..color = p.color.withValues(alpha: alpha);
      canvas.save();
      canvas.translate(p.x, p.y);
      canvas.rotate(p.rotation);
      if (p.isStar) {
        final r = p.size * 0.7;
        final path = Path()
          ..moveTo(0, -r)
          ..lineTo(r * 0.35, -r * 0.35)
          ..lineTo(r, 0)
          ..lineTo(r * 0.35, r * 0.35)
          ..lineTo(0, r)
          ..lineTo(-r * 0.35, r * 0.35)
          ..lineTo(-r, 0)
          ..lineTo(-r * 0.35, -r * 0.35)
          ..close();
        canvas.drawPath(path, paint);
      } else {
        canvas.drawCircle(Offset.zero, p.size * 0.48, paint);
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ParticlesPainter oldDelegate) => true;
}

class _StyledPopupDialog extends StatelessWidget {
  final String title;
  final String body;
  final List<Widget> actions;

  const _StyledPopupDialog({
    required this.title,
    required this.body,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 340),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFFFFFBF2),
          borderRadius: BorderRadius.circular(26),
          border: Border.all(color: TidyPalette.royalBlue, width: 3.5),
          boxShadow: [
            const BoxShadow(
              color: TidyPalette.royalBlueDark,
              offset: Offset(0, 5),
              blurRadius: 0,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              style: TidyTextStyles.display(20, color: const Color(0xFF174487)),
            ),
            const SizedBox(height: 10),
            Text(
              body,
              textAlign: TextAlign.justify,
              style: TidyTextStyles.body(14, color: const Color(0xFF53453E)),
            ),
            const SizedBox(height: 18),
            ...actions,
          ],
        ),
      ),
    );
  }
}
