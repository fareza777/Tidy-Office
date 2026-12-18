import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../data/office_catalog.dart';
import '../models/office_models.dart';
import '../theme/app_theme.dart';

/// Outlined bold casual game text (exact Tidy Room crisp stroke + fill look).
class OutlinedGameText extends StatelessWidget {
  final String text;
  final double fontSize;
  final Color fillColor;
  final Color strokeColor;
  final double strokeWidth;
  final List<Color>? gradientColors;
  final TextAlign textAlign;

  const OutlinedGameText(
    this.text, {
    super.key,
    required this.fontSize,
    this.fillColor = Colors.white,
    this.strokeColor = TidyPalette.inkOutline,
    this.strokeWidth = 3.5,
    this.gradientColors,
    this.textAlign = TextAlign.center,
  });

  @override
  Widget build(BuildContext context) {
    final baseStyle = TidyTextStyles.display(fontSize, weight: FontWeight.w700);
    return Stack(
      alignment: Alignment.center,
      children: [
        // Drop shadow
        Transform.translate(
          offset: Offset(0, strokeWidth * 0.55),
          child: Text(
            text,
            textAlign: textAlign,
            style: baseStyle.copyWith(
              foreground: Paint()
                ..style = PaintingStyle.stroke
                ..strokeWidth = strokeWidth
                ..strokeJoin = StrokeJoin.round
                ..color = Colors.black.withValues(alpha: 0.28),
            ),
          ),
        ),
        // Crisp outline stroke
        Text(
          text,
          textAlign: textAlign,
          style: baseStyle.copyWith(
            foreground: Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = strokeWidth
              ..strokeJoin = StrokeJoin.round
              ..color = strokeColor,
          ),
        ),
        // Fill or gradient fill
        if (gradientColors != null)
          ShaderMask(
            shaderCallback: (bounds) => LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: gradientColors!,
            ).createShader(bounds),
            child: Text(
              text,
              textAlign: textAlign,
              style: baseStyle.copyWith(color: Colors.white),
            ),
          )
        else
          Text(
            text,
            textAlign: textAlign,
            style: baseStyle.copyWith(color: fillColor),
          ),
      ],
    );
  }
}

/// Exact Tidy Room logo aesthetic adapted to TIDY OFFICE:
/// Glossy yellow bubble "TIDY" above white "OFFICE" set inside a bright coral-red tray badge.
class TidyOfficeLogo extends StatelessWidget {
  final double scale;

  const TidyOfficeLogo({super.key, this.scale = 1.0});

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: scale,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Transform.translate(
            offset: const Offset(0, 8),
            child: const OutlinedGameText(
              'TIDY',
              fontSize: 52,
              strokeColor: Color(0xFF144B9E),
              strokeWidth: 7.5,
              gradientColors: [
                Color(0xFFFFF494),
                Color(0xFFFFCA28),
                Color(0xFFFF9800),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 5),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFFF6659), Color(0xFFE53935), Color(0xFFC62828)],
              ),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white, width: 3.5),
              boxShadow: [
                const BoxShadow(
                  color: Color(0xFF144B9E),
                  offset: Offset(0, 4),
                  blurRadius: 0,
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.24),
                  offset: const Offset(0, 7),
                  blurRadius: 10,
                ),
              ],
            ),
            child: const OutlinedGameText(
              'OFFICE',
              fontSize: 32,
              fillColor: Colors.white,
              strokeColor: Color(0xFF8E1818),
              strokeWidth: 4.5,
            ),
          ),
        ],
      ),
    );
  }
}

/// Spring-press glossy 3D pill button (emerald green, royal blue, amber gold, coral).
class GlossyPillButton extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final Color topColor;
  final Color bottomColor;
  final Color borderColor;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final double? width;
  final double? height;

  const GlossyPillButton({
    super.key,
    required this.child,
    this.onTap,
    this.topColor = TidyPalette.emeraldLight,
    this.bottomColor = TidyPalette.emerald,
    this.borderColor = TidyPalette.emeraldDark,
    this.borderRadius = 24,
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 13),
    this.width,
    this.height,
  });

  @override
  State<GlossyPillButton> createState() => _GlossyPillButtonState();
}

class _GlossyPillButtonState extends State<GlossyPillButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null;
    return GestureDetector(
      onTapDown: enabled ? (_) => setState(() => _pressed = true) : null,
      onTapUp: enabled
          ? (_) {
              setState(() => _pressed = false);
              widget.onTap?.call();
            }
          : null,
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.93 : 1.0,
        duration: const Duration(milliseconds: 110),
        curve: Curves.easeOutBack,
        child: Opacity(
          opacity: enabled ? 1.0 : 0.55,
          child: Container(
            width: widget.width,
            height: widget.height,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [widget.topColor, widget.bottomColor],
              ),
              borderRadius: BorderRadius.circular(widget.borderRadius),
              border: Border.all(color: Colors.white, width: 2.4),
              boxShadow: [
                BoxShadow(
                  color: widget.borderColor,
                  offset: Offset(0, _pressed ? 1.5 : 4.5),
                  blurRadius: 0,
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  offset: const Offset(0, 6),
                  blurRadius: 10,
                ),
              ],
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Glossy top specular bar
                Positioned(
                  top: 3,
                  left: 12,
                  right: 12,
                  height: 8,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.34),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                Padding(
                  padding: widget.padding,
                  child: widget.child,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Rewarded-ad amber-gold pill button with movie clapperboard icon ("Fill", "Unlock").
class RewardedActionTag extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool adFree;

  const RewardedActionTag({
    super.key,
    required this.label,
    required this.onTap,
    this.adFree = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFDE59), Color(0xFFFF9F0A)],
          ),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFF7D3C00), width: 1.6),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.22),
              offset: const Offset(0, 2),
              blurRadius: 3,
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TidyTextStyles.display(10.5, color: const Color(0xFF5A2A00)),
            ),
            const SizedBox(width: 3),
            Icon(
              adFree ? Icons.auto_awesome_rounded : Icons.movie_creation_rounded,
              size: 12,
              color: const Color(0xFF1F3B6D),
            ),
          ],
        ),
      ),
    );
  }
}

/// Authentic Tidy Room blue plastic storage basket with front white label plaque,
/// progress counter pill, top-left "Fill" ad button, squash bounce, and completion glow/checkmark!
class StorageBasketWidget extends StatefulWidget {
  final BasketOrder? order;
  final bool isLocked;
  final bool adFree;
  final int bounceNonce;
  final VoidCallback? onFillAdTap;
  final VoidCallback? onUnlockAdTap;

  const StorageBasketWidget({
    super.key,
    this.order,
    this.isLocked = false,
    this.adFree = false,
    this.bounceNonce = 0,
    this.onFillAdTap,
    this.onUnlockAdTap,
  });

  @override
  State<StorageBasketWidget> createState() => _StorageBasketWidgetState();
}

class _StorageBasketWidgetState extends State<StorageBasketWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _bounceCtrl;
  late final Animation<double> _scaleX;
  late final Animation<double> _scaleY;

  @override
  void initState() {
    super.initState();
    _bounceCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    );
    _scaleX = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.13), weight: 35),
      TweenSequenceItem(tween: Tween(begin: 1.13, end: 0.95), weight: 35),
      TweenSequenceItem(tween: Tween(begin: 0.95, end: 1.0), weight: 30),
    ]).animate(CurvedAnimation(parent: _bounceCtrl, curve: Curves.easeOut));

    _scaleY = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.88), weight: 35),
      TweenSequenceItem(tween: Tween(begin: 0.88, end: 1.07), weight: 35),
      TweenSequenceItem(tween: Tween(begin: 1.07, end: 1.0), weight: 30),
    ]).animate(CurvedAnimation(parent: _bounceCtrl, curve: Curves.easeOut));
  }

  @override
  void didUpdateWidget(covariant StorageBasketWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.bounceNonce != oldWidget.bounceNonce && widget.bounceNonce > 0) {
      _bounceCtrl.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _bounceCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isLocked) {
      return _buildLockedBasket();
    }
    final order = widget.order;
    if (order == null) {
      return const SizedBox(width: 98, height: 86);
    }

    final sampleDef = OfficeCatalog.items[order.sampleItemId];
    final completing = order.isCompleting;

    return AnimatedBuilder(
      animation: _bounceCtrl,
      builder: (context, child) => Transform(
        alignment: Alignment.bottomCenter,
        transform: Matrix4.diagonal3Values(_scaleX.value, _scaleY.value, 1.0),
        child: child,
      ),
      child: SizedBox(
        width: 104,
        height: 92,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            // Cyan-white completion aura glow
            if (completing)
              Container(
                width: 112,
                height: 84,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: TidyPalette.cyanGlow.withValues(alpha: 0.85),
                      blurRadius: 18,
                      spreadRadius: 4,
                    ),
                  ],
                ),
              ),

            // Royal-blue plastic organizer bin body
            Positioned(
              top: 12,
              left: 2,
              right: 2,
              bottom: 6,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: completing
                        ? const [Color(0xFF7BE8FF), Color(0xFF28A4FF)]
                        : const [Color(0xFF3FA3FF), Color(0xFF1F7CE8), Color(0xFF1355B8)],
                  ),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(10),
                    topRight: Radius.circular(10),
                    bottomLeft: Radius.circular(14),
                    bottomRight: Radius.circular(14),
                  ),
                  border: Border.all(color: const Color(0xFF0E3E8C), width: 2.2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.24),
                      offset: const Offset(0, 4),
                      blurRadius: 6,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Plastic bin top lip rim
                    Container(
                      height: 8,
                      margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.28),
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    // Front recessed white label plaque
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.fromLTRB(6, 1, 6, 12),
                        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF3F9FF),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: const Color(0xFF8BC4FA), width: 1.4),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (sampleDef != null)
                              Padding(
                                padding: const EdgeInsets.only(right: 3),
                                child: Image.asset(
                                  sampleDef.assetPath,
                                  width: 24,
                                  height: 24,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            Expanded(
                              child: Text(
                                order.label,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                                style: TidyTextStyles.display(
                                  10.5,
                                  color: const Color(0xFF183868),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom counter pill ("2/5")
            Positioned(
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFDF7),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFF124EA8), width: 1.8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.16),
                      offset: const Offset(0, 2),
                      blurRadius: 2,
                    ),
                  ],
                ),
                child: Text(
                  '${order.collectedCount}/${order.requiredCount}',
                  style: TidyTextStyles.display(
                    11.5,
                    color: const Color(0xFF1E3254),
                  ),
                ),
              ),
            ),

            // Top-left amber-gold "Fill [clapperboard]" rewarded-ad button
            if (!completing && widget.onFillAdTap != null)
              Positioned(
                top: 0,
                left: 0,
                child: RewardedActionTag(
                  label: 'Fill',
                  adFree: widget.adFree,
                  onTap: widget.onFillAdTap!,
                ),
              ),

            // Green circular completion checkmark badge (exact Tidy Room FX!)
            if (completing)
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.2, end: 1.0),
                duration: const Duration(milliseconds: 280),
                curve: Curves.elasticOut,
                builder: (context, val, child) => Transform.scale(scale: val, child: child),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0xFF66F08A), Color(0xFF1BB846)],
                    ),
                    border: Border.all(color: Colors.white, width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.25),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.check_rounded, color: Colors.white, size: 26),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildLockedBasket() {
    return GestureDetector(
      onTap: widget.onUnlockAdTap,
      child: SizedBox(
        width: 100,
        height: 92,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Positioned(
              top: 12,
              left: 2,
              right: 2,
              bottom: 6,
              child: Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFF8AA5C4), Color(0xFF6480A3), Color(0xFF4A6485)],
                  ),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(10),
                    topRight: Radius.circular(10),
                    bottomLeft: Radius.circular(14),
                    bottomRight: Radius.circular(14),
                  ),
                  border: Border.all(color: const Color(0xFF334966), width: 2.2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.22),
                      offset: const Offset(0, 4),
                      blurRadius: 6,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Closed lid top bar
                    Container(
                      height: 11,
                      decoration: const BoxDecoration(
                        color: Color(0xFFA7C1DE),
                        borderRadius: BorderRadius.vertical(top: Radius.circular(7)),
                        border: Border(
                          bottom: BorderSide(color: Color(0xFF435E80), width: 1.6),
                        ),
                      ),
                    ),
                    const Expanded(
                      child: Center(
                        child: Icon(
                          Icons.lock_rounded,
                          color: Color(0xFFDCE9F7),
                          size: 28,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (widget.onUnlockAdTap != null)
              Positioned(
                bottom: 0,
                child: RewardedActionTag(
                  label: 'Unlock',
                  adFree: widget.adFree,
                  onTap: widget.onUnlockAdTap!,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Authentic Tidy Room 7-slot Holding Tray (5 active warm-beige slots + 2 ad-locked slots).
class HoldingTrayWidget extends StatelessWidget {
  final List<PlacedItem?> slots;
  final int unlockedSlots;
  final List<GlobalKey> slotKeys;
  final bool adFree;
  final VoidCallback onUnlockExtraSlot;
  final void Function(int slotIndex)? onSlotTap;

  const HoldingTrayWidget({
    super.key,
    required this.slots,
    required this.unlockedSlots,
    required this.slotKeys,
    required this.adFree,
    required this.onUnlockExtraSlot,
    this.onSlotTap,
  });

  @override
  Widget build(BuildContext context) {
    final filledCount = slots.take(unlockedSlots).where((e) => e != null).length;
    final nearFull = filledCount >= unlockedSlots - 1 && unlockedSlots > 0;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      margin: const EdgeInsets.symmetric(horizontal: 14),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
      decoration: BoxDecoration(
        color: TidyPalette.trayCream,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: nearFull ? TidyPalette.coralRed : TidyPalette.royalBlue,
          width: 3.2,
        ),
        boxShadow: [
          BoxShadow(
            color: nearFull
                ? TidyPalette.coralDark.withValues(alpha: 0.7)
                : TidyPalette.royalBlueDark,
            offset: const Offset(0, 4),
            blurRadius: 0,
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            offset: const Offset(0, 7),
            blurRadius: 10,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(7, (idx) {
          final isLocked = idx >= unlockedSlots;
          final item = idx < slots.length ? slots[idx] : null;
          final def = item != null ? OfficeCatalog.items[item.itemId] : null;

          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2.5),
              child: AspectRatio(
                aspectRatio: 1.0,
                child: GestureDetector(
                  onTap: isLocked
                      ? onUnlockExtraSlot
                      : (item != null ? () => onSlotTap?.call(idx) : null),
                  child: Container(
                    key: slotKeys[idx],
                    decoration: BoxDecoration(
                      gradient: isLocked
                          ? const LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Color(0xFFFFE066), Color(0xFFFFA914)],
                            )
                          : null,
                      color: isLocked ? null : TidyPalette.traySlotBeige,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: isLocked
                            ? const Color(0xFF9C5400)
                            : const Color(0xFFCBB69B),
                        width: 1.5,
                      ),
                    ),
                    child: isLocked
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                adFree
                                    ? Icons.add_circle_rounded
                                    : Icons.movie_creation_rounded,
                                size: 20,
                                color: const Color(0xFF1A3A6E),
                              ),
                            ],
                          )
                        : (def != null
                            ? TweenAnimationBuilder<double>(
                                key: ValueKey(item!.uid),
                                tween: Tween(begin: 0.35, end: 1.0),
                                duration: const Duration(milliseconds: 260),
                                curve: Curves.easeOutBack,
                                builder: (context, scale, child) =>
                                    Transform.scale(scale: scale, child: child),
                                child: Padding(
                                  padding: const EdgeInsets.all(4),
                                  child: Image.asset(
                                    def.assetPath,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              )
                            : const SizedBox.shrink()),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

/// Circular royal-blue / gold-rimmed booster button (Hint Magnifying Glass & Tidy Glove).
class CircleBoosterButton extends StatefulWidget {
  final IconData icon;
  final Color iconColor;
  final int count;
  final String label;
  final VoidCallback onTap;

  const CircleBoosterButton({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.count,
    required this.label,
    required this.onTap,
  });

  @override
  State<CircleBoosterButton> createState() => _CircleBoosterButtonState();
}

class _CircleBoosterButtonState extends State<CircleBoosterButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.90 : 1.0,
        duration: const Duration(milliseconds: 110),
        curve: Curves.easeOutBack,
        child: SizedBox(
          width: 66,
          height: 70,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF4FB2FF), Color(0xFF1F7CE8), Color(0xFF1252B0)],
                  ),
                  border: Border.all(color: const Color(0xFFFFD54F), width: 3.2),
                  boxShadow: [
                    const BoxShadow(
                      color: Color(0xFF0E3E8C),
                      offset: Offset(0, 4),
                      blurRadius: 0,
                    ),
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.25),
                      offset: const Offset(0, 6),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Icon(widget.icon, color: widget.iconColor, size: 30),
              ),
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: widget.count > 0 ? TidyPalette.emerald : TidyPalette.amber,
                    borderRadius: BorderRadius.circular(11),
                    border: Border.all(color: Colors.white, width: 1.8),
                  ),
                  child: Text(
                    widget.count > 0 ? '${widget.count}' : '+',
                    style: TidyTextStyles.display(11.5, color: Colors.white),
                  ),
                ),
              ),
              Positioned(
                bottom: -2,
                child: OutlinedGameText(
                  widget.label,
                  fontSize: 10.5,
                  strokeWidth: 2.8,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Floating right-side circular radial cleanliness indicator ("75% Clean" — exact Tidy Room milestone!).
class CleanlinessDonutWidget extends StatelessWidget {
  final double progress; // 0.0 .. 1.0
  final bool visible;

  const CleanlinessDonutWidget({
    super.key,
    required this.progress,
    required this.visible,
  });

  @override
  Widget build(BuildContext context) {
    final pct = (progress * 100).round().clamp(0, 100);
    return AnimatedSlide(
      offset: visible ? Offset.zero : const Offset(1.4, 0),
      duration: const Duration(milliseconds: 340),
      curve: Curves.easeOutBack,
      child: AnimatedOpacity(
        opacity: visible ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 240),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 60,
              height: 60,
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: TidyPalette.royalBlue, width: 2.5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: CustomPaint(
                painter: _DonutPainter(progress: progress),
                child: Center(
                  child: Text(
                    '$pct%',
                    style: TidyTextStyles.display(13, color: const Color(0xFF174487)),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 3),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 2),
              decoration: BoxDecoration(
                color: TidyPalette.emerald,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.white, width: 1.6),
              ),
              child: Text(
                'Clean',
                style: TidyTextStyles.display(10.5, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DonutPainter extends CustomPainter {
  final double progress;
  _DonutPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width / 2) - 4;
    final bgPaint = Paint()
      ..color = const Color(0xFFE1EEFF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6.5;
    final fgPaint = Paint()
      ..shader = const SweepGradient(
        startAngle: -math.pi / 2,
        colors: [Color(0xFF39D964), Color(0xFF28B5FF), Color(0xFF39D964)],
      ).createShader(Rect.fromCircle(center: center, radius: radius))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6.5
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, bgPaint);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      math.pi * 2 * progress.clamp(0.0, 1.0),
      false,
      fgPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _DonutPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
