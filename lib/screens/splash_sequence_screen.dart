import 'dart:async';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../state/game_app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/tidy_chrome.dart';
import 'home_hub_screen.dart';
import 'onboarding_screen.dart';

/// Sequential Dual Splash Screen (F7 Developer Standard):
/// 1) Tidy Office Game Splash (2.2s, tap to skip)
/// 2) F7 Developer Brand Splash using silent MP4 from F7 Brand assets (tap to skip, 5s timeout)
class SplashSequenceScreen extends StatefulWidget {
  final GameAppState appState;

  const SplashSequenceScreen({super.key, required this.appState});

  @override
  State<SplashSequenceScreen> createState() => _SplashSequenceScreenState();
}

class _SplashSequenceScreenState extends State<SplashSequenceScreen>
    with SingleTickerProviderStateMixin {
  int _phase = 1; // 1 = Tidy Office Splash, 2 = F7 Developer Brand Splash
  bool _navigated = false;
  Timer? _phaseTimer;
  Timer? _f7SafetyTimer;
  VideoPlayerController? _videoController;
  bool _videoReady = false;

  late final AnimationController _gameSplashCtrl;

  @override
  void initState() {
    super.initState();
    _gameSplashCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..forward();

    _preloadF7Video();

    _phaseTimer = Timer(const Duration(milliseconds: 2300), () {
      if (mounted && _phase == 1) {
        _enterF7Splash();
      }
    });
  }

  Future<void> _preloadF7Video() async {
    try {
      final ctrl = VideoPlayerController.asset('assets/video/f7_splash_silent.mp4');
      await ctrl.initialize();
      await ctrl.setVolume(0.0); // Strictly silent per Prinsip Salaf
      await ctrl.setLooping(false);
      ctrl.addListener(() {
        if (!mounted || _phase != 2) return;
        final v = ctrl.value;
        if (v.isInitialized && v.duration > Duration.zero && v.position >= v.duration - const Duration(milliseconds: 80)) {
          _finishSplashSequence();
        }
      });
      if (mounted) {
        setState(() {
          _videoController = ctrl;
          _videoReady = true;
        });
      }
    } catch (_) {
      _videoReady = false;
    }
  }

  void _enterF7Splash() {
    if (_phase != 1) return;
    _phaseTimer?.cancel();
    setState(() => _phase = 2);

    if (_videoReady && _videoController != null) {
      _videoController!.play();
    } else {
      // Static fallback hold when video decoder isn't available (e.g. unit tests)
      Future.delayed(const Duration(milliseconds: 1800), () {
        if (mounted) _finishSplashSequence();
      });
    }

    // 5-second safety timeout per F7 Developer Splash README
    _f7SafetyTimer = Timer(const Duration(seconds: 5), () {
      if (mounted) _finishSplashSequence();
    });
  }

  void _finishSplashSequence() {
    if (_navigated || !mounted) return;
    _navigated = true;
    _phaseTimer?.cancel();
    _f7SafetyTimer?.cancel();
    _videoController?.pause();

    final Widget destination = widget.appState.data.onboardingDone
        ? HomeHubScreen(appState: widget.appState)
        : OnboardingScreen(appState: widget.appState);

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 420),
        pageBuilder: (_, _, _) => destination,
        transitionsBuilder: (_, anim, _, child) =>
            FadeTransition(opacity: anim, child: child),
      ),
    );
  }

  @override
  void dispose() {
    _phaseTimer?.cancel();
    _f7SafetyTimer?.cancel();
    _gameSplashCtrl.dispose();
    _videoController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (_phase == 1) {
          _enterF7Splash();
        } else {
          _finishSplashSequence();
        }
      },
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 320),
        child: _phase == 1 ? _buildGameSplash() : _buildF7BrandSplash(),
      ),
    );
  }

  Widget _buildGameSplash() {
    return Scaffold(
      key: const ValueKey('splash_game'),
      backgroundColor: const Color(0xFFFFF6EA),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Subtle Ken Burns zoom on Nano Banana cozy office splash key art
          AnimatedBuilder(
            animation: _gameSplashCtrl,
            builder: (context, child) => Transform.scale(
              scale: 1.0 + _gameSplashCtrl.value * 0.06,
              child: child,
            ),
            child: Image.asset(
              'assets/images/splash_key_art.jpg',
              fit: BoxFit.cover,
            ),
          ),

          // Upper third logo entrance
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 46),
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.55, end: 1.0),
                  duration: const Duration(milliseconds: 680),
                  curve: Curves.elasticOut,
                  builder: (context, scale, child) =>
                      Transform.scale(scale: scale, child: child),
                  child: const TidyOfficeLogo(scale: 1.08),
                ),
                const Spacer(),
                // Clean Tidy Room loading pill at bottom
                Padding(
                  padding: const EdgeInsets.only(bottom: 34, left: 48, right: 48),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const OutlinedGameText(
                        'Preparing Your Office...',
                        fontSize: 16,
                        strokeColor: Color(0xFF3E291A),
                        strokeWidth: 3.5,
                      ),
                      const SizedBox(height: 10),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          height: 12,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.78),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: TidyPalette.royalBlue,
                              width: 2,
                            ),
                          ),
                          child: AnimatedBuilder(
                            animation: _gameSplashCtrl,
                            builder: (context, _) => FractionallySizedBox(
                              alignment: Alignment.centerLeft,
                              widthFactor: _gameSplashCtrl.value.clamp(0.08, 1.0),
                              child: Container(
                                decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      TidyPalette.emeraldLight,
                                      TidyPalette.emerald,
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildF7BrandSplash() {
    return Scaffold(
      key: const ValueKey('splash_f7'),
      backgroundColor: TidyPalette.f7SplashBg,
      body: Stack(
        fit: StackFit.expand,
        children: [
          if (_videoReady && _videoController != null && _videoController!.value.isInitialized)
            FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(
                width: _videoController!.value.size.width,
                height: _videoController!.value.size.height,
                child: VideoPlayer(_videoController!),
              ),
            )
          else
            Image.asset(
              'assets/images/f7_splash_fallback.png',
              fit: BoxFit.cover,
            ),
        ],
      ),
    );
  }
}
