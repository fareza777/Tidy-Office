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
        width: 112,
        height: 100,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            // Cyan-white completion aura glow
            if (completing)
              Container(
                width: 118,
                height: 92,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: TidyPalette.cyanGlow.withValues(alpha: 0.88),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
              ),

            // 1. Back rim + hollow interior cavity of the 3D plastic storage basket
            Positioned(
              top: 10,
              left: 0,
              right: 0,
              bottom: 6,
              child: CustomPaint(
                painter: _PlasticBasketBackPainter(completing: completing),
              ),
            ),

            // 2. Collected items visibly peeking/tucking INSIDE the open basket mouth!
            if (order.collectedItemIds.isNotEmpty)
              Positioned(
                top: 4,
                left: 14,
                right: 14,
                height: 30,
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.bottomCenter,
                  children: List.generate(
                    math.min(3, order.collectedItemIds.length),
                    (i) {
                      final cid = order.collectedItemIds[
                          order.collectedItemIds.length - 1 - i];
                      final cDef = OfficeCatalog.items[cid];
                      if (cDef == null) return const SizedBox.shrink();
                      final dx = (i - 1) * 18.0;
                      return Transform.translate(
                        offset: Offset(dx, i == 0 ? 0 : 3),
                        child: Transform.rotate(
                          angle: (i - 1) * 0.16,
                          child: Image.asset(
                            cDef.assetPath,
                            width: 28,
                            height: 28,
                            fit: BoxFit.contain,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

            // 3. Front 3D tapered plastic basket wall, glossy rolled lip, side handles & ribs
            Positioned(
              top: 10,
              left: 0,
              right: 0,
              bottom: 6,
              child: CustomPaint(
                painter: _PlasticBasketFrontPainter(completing: completing),
              ),
            ),

            // 4. Front recessed white rounded label plaque
            Positioned(
              top: 34,
              left: 12,
              right: 12,
              bottom: 18,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFF6FBFF),
                  borderRadius: BorderRadius.circular(9),
                  border: Border.all(color: const Color(0xFF7BBDF7), width: 1.5),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF0E3E8C).withValues(alpha: 0.25),
                      offset: const Offset(0, 1.5),
                      blurRadius: 1,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (sampleDef != null)
                      Padding(
                        padding: const EdgeInsets.only(right: 3),
                        child: Image.asset(
                          sampleDef.assetPath,
                          width: 22,
                          height: 22,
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
                          10.2,
                          color: const Color(0xFF153463),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 5. Bottom overlapping white count pill ("2/5")
            Positioned(
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFDF8),
                  borderRadius: BorderRadius.circular(11),
                  border: Border.all(color: const Color(0xFF0E3E8C), width: 2.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.20),
                      offset: const Offset(0, 2),
                      blurRadius: 3,
                    ),
                  ],
                ),
                child: Text(
                  '${order.collectedCount}/${order.requiredCount}',
                  style: TidyTextStyles.display(
                    11.5,
                    color: const Color(0xFF1A2E52),
                  ),
                ),
              ),
            ),

            // 6. Top-left amber-gold "Fill [clapperboard]" rewarded-ad button
            if (!completing && widget.onFillAdTap != null)
              Positioned(
                top: 0,
                left: -2,
                child: RewardedActionTag(
                  label: 'Fill',
                  adFree: widget.adFree,
                  onTap: widget.onFillAdTap!,
                ),
              ),

            // 7. Green circular completion checkmark badge (exact Tidy Room FX!)
            if (completing)
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.2, end: 1.0),
                duration: const Duration(milliseconds: 280),
                curve: Curves.elasticOut,
                builder: (context, val, child) => Transform.scale(scale: val, child: child),
                child: Container(
                  width: 42,
                  height: 42,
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
                        color: Colors.black.withValues(alpha: 0.28),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.check_rounded, color: Colors.white, size: 28),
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
        width: 108,
        height: 100,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Positioned(
              top: 10,
              left: 0,
              right: 0,
              bottom: 6,
              child: CustomPaint(
                painter: _LockedStorageCratePainter(),
              ),
            ),
            // Metallic 3D padlock emblem on front of storage crate
            Positioned(
              top: 39,
              child: Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFFEAF3FF), Color(0xFFABC4E0)],
                  ),
                  border: Border.all(color: const Color(0xFF2B4261), width: 2.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.22),
                      offset: const Offset(0, 2),
                      blurRadius: 3,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.lock_rounded,
                  color: Color(0xFF2B466B),
                  size: 20,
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

/// Paints the back rim and deep hollow 3D cavity of the open blue plastic storage basket.
class _PlasticBasketBackPainter extends CustomPainter {
  final bool completing;
  _PlasticBasketBackPainter({required this.completing});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Soft drop shadow beneath basket base
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.10, h - 7, w * 0.80, 9),
        const Radius.circular(6),
      ),
      Paint()..color = Colors.black.withValues(alpha: 0.22),
    );

    // Back top rim lip (gives genuine 3D open-mouth perspective!)
    final backRim = RRect.fromRectAndRadius(
      Rect.fromLTWH(2, 0, w - 4, 22),
      const Radius.circular(9),
    );
    canvas.drawRRect(
      backRim,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: completing
              ? const [Color(0xFF9DF2FF), Color(0xFF2FA8FF)]
              : const [Color(0xFF5CB8FF), Color(0xFF1F7CE8)],
        ).createShader(Rect.fromLTWH(0, 0, w, 22)),
    );
    canvas.drawRRect(
      backRim,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..color = const Color(0xFF0E397E),
    );

    // Dark recessed hollow interior cavity where collected items sit
    final cavity = RRect.fromRectAndRadius(
      Rect.fromLTWH(8, 5, w - 16, 16),
      const Radius.circular(6),
    );
    canvas.drawRRect(
      cavity,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF0B2B61), Color(0xFF134491)],
        ).createShader(Rect.fromLTWH(8, 5, w - 16, 16)),
    );
  }

  @override
  bool shouldRepaint(covariant _PlasticBasketBackPainter old) =>
      old.completing != completing;
}

/// Paints the 3D tapered front plastic basket body, rolled front lip, carry handle cutouts & ribs.
class _PlasticBasketFrontPainter extends CustomPainter {
  final bool completing;
  _PlasticBasketFrontPainter({required this.completing});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Tapered trapezoid plastic basket body
    final bodyPath = Path()
      ..moveTo(4, 15)
      ..lineTo(w - 4, 15)
      ..lineTo(w - 11, h - 10)
      ..quadraticBezierTo(w - 12, h - 2, w - 20, h - 2)
      ..lineTo(20, h - 2)
      ..quadraticBezierTo(12, h - 2, 11, h - 10)
      ..close();

    canvas.drawPath(
      bodyPath,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: completing
              ? const [Color(0xFF7BE8FF), Color(0xFF28A4FF), Color(0xFF1673D6)]
              : const [Color(0xFF3FA4FF), Color(0xFF1F7CE8), Color(0xFF124EA8)],
        ).createShader(Rect.fromLTWH(0, 14, w, h - 14)),
    );

    // Subtle plastic basket side grip handle cutouts & ribbed slots
    final slotPaint = Paint()..color = const Color(0xFF0D3878).withValues(alpha: 0.55);
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(7, 25, 4, 16), const Radius.circular(2)),
      slotPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(w - 11, 25, 4, 16), const Radius.circular(2)),
      slotPaint,
    );
    // Lower ventilation slots
    for (int i = 0; i < 4; i++) {
      final sx = 22.0 + i * 17.0;
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromLTWH(sx, h - 13, 11, 4), const Radius.circular(2)),
        slotPaint,
      );
    }

    // Crisp cartoon outline on basket body
    canvas.drawPath(
      bodyPath,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..strokeJoin = StrokeJoin.round
        ..color = const Color(0xFF0E397E),
    );

    // Thick rolled glossy front lip rim
    final frontLip = RRect.fromRectAndRadius(
      Rect.fromLTWH(1, 12, w - 2, 10),
      const Radius.circular(5),
    );
    canvas.drawRRect(
      frontLip,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: completing
              ? const [Color(0xFFC2F7FF), Color(0xFF54C6FF)]
              : const [Color(0xFF72C5FF), Color(0xFF2C8CF2)],
        ).createShader(Rect.fromLTWH(1, 12, w - 2, 10)),
    );
    // Specular shine highlight along top rim
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(8, 13.5, w - 16, 3), const Radius.circular(2)),
      Paint()..color = Colors.white.withValues(alpha: 0.45),
    );
    canvas.drawRRect(
      frontLip,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..color = const Color(0xFF0E397E),
    );
  }

  @override
  bool shouldRepaint(covariant _PlasticBasketFrontPainter old) =>
      old.completing != completing;
}

/// Paints the 3D steel-blue lidded plastic storage chest (locked 3rd basket in Tidy Room!).
class _LockedStorageCratePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Shadow
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.10, h - 7, w * 0.80, 9),
        const Radius.circular(6),
      ),
      Paint()..color = Colors.black.withValues(alpha: 0.22),
    );

    // Tapered steel-blue crate body
    final body = Path()
      ..moveTo(5, 22)
      ..lineTo(w - 5, 22)
      ..lineTo(w - 11, h - 10)
      ..quadraticBezierTo(w - 12, h - 2, w - 20, h - 2)
      ..lineTo(20, h - 2)
      ..quadraticBezierTo(12, h - 2, 11, h - 10)
      ..close();
    canvas.drawPath(
      body,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF8AA4C2), Color(0xFF617D9E), Color(0xFF47607E)],
        ).createShader(Rect.fromLTWH(0, 20, w, h - 20)),
    );
    canvas.drawPath(
      body,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..color = const Color(0xFF2B4261),
    );

    // 3D bevelled overhanging plastic lid
    final lidTop = Path()
      ..moveTo(7, 4)
      ..lineTo(w - 7, 4)
      ..lineTo(w - 1, 14)
      ..lineTo(1, 14)
      ..close();
    canvas.drawPath(
      lidTop,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFC0D6ED), Color(0xFF9AB7D6)],
        ).createShader(Rect.fromLTWH(0, 4, w, 12)),
    );
    canvas.drawPath(
      lidTop,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..strokeJoin = StrokeJoin.round
        ..color = const Color(0xFF2B4261),
    );

    final lidEdge = RRect.fromRectAndRadius(
      Rect.fromLTWH(1, 13, w - 2, 10),
      const Radius.circular(4),
    );
    canvas.drawRRect(
      lidEdge,
      Paint()..color = const Color(0xFF7D99BA),
    );
    canvas.drawRRect(
      lidEdge,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..color = const Color(0xFF2B4261),
    );

    // Side plastic snap clasps
    final claspPaint = Paint()..color = const Color(0xFFB5CDE6);
    final claspStroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..color = const Color(0xFF2B4261);
    for (final cx in [10.0, w - 18.0]) {
      final r = RRect.fromRectAndRadius(Rect.fromLTWH(cx, 18, 8, 12), const Radius.circular(3));
      canvas.drawRRect(r, claspPaint);
      canvas.drawRRect(r, claspStroke);
    }
  }

  @override
  bool shouldRepaint(covariant _LockedStorageCratePainter old) => false;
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
