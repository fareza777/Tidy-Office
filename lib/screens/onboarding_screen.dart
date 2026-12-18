import 'package:flutter/material.dart';
import '../state/game_app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/tidy_chrome.dart';
import 'home_hub_screen.dart';

class OnboardingScreen extends StatefulWidget {
  final GameAppState appState;

  const OnboardingScreen({super.key, required this.appState});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _page = 0;

  static const List<_OnboardSlide> _slides = [
    _OnboardSlide(
      title: 'Sort Every Cluttered Office',
      body:
          'Each blue organizer basket names the office supply it needs. Spot matching mugs, folders, stationery, and tech gear around the room and tap to send them flying cleanly into place.',
      roomAsset: 'assets/images/rooms/room_cubicle.jpg',
      previewItems: ['coffee_mug', 'folder', 'stapler'],
    ),
    _OnboardSlide(
      title: 'Dig Through Layered Piles',
      body:
          'Supplies hide beneath overlapping stacks. Tap top items into your five-slot holding tray to uncover hidden treasures underneath, and plan each move so your tray stays clear.',
      roomAsset: 'assets/images/rooms/room_executive.jpg',
      previewItems: ['briefcase', 'clipboard', 'desk_clock'],
    ),
    _OnboardSlide(
      title: 'Relax at Your Own Pace',
      body:
          'There is no countdown timer or rush. Pinch to zoom into cozy corners, enjoy crisp tactile office sounds, unlock new departments, and watch every messy room turn spotless.',
      roomAsset: 'assets/images/rooms/room_breakroom.jpg',
      previewItems: ['donut', 'takeaway_cup', 'succulent'],
    ),
  ];

  Future<void> _finish() async {
    widget.appState.audio.playButton();
    await widget.appState.completeOnboarding();
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => HomeHubScreen(appState: widget.appState)),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = TidyPalette.of(widget.appState.data.themeStyle);
    final isLast = _page == _slides.length - 1;

    return Scaffold(
      backgroundColor: palette.scaffoldBg,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar with subtle Skip
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset('assets/images/app_icon.png', width: 32, height: 32),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Tidy Office',
                        style: TidyTextStyles.display(18, color: palette.textPrimary),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: _finish,
                    child: Text(
                      'Skip',
                      style: TidyTextStyles.display(15, color: TidyPalette.royalBlue),
                    ),
                  ),
                ],
              ),
            ),

            // Zero-scroll PageView
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _slides.length,
                onPageChanged: (idx) => setState(() => _page = idx),
                itemBuilder: (context, index) {
                  final slide = _slides[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Visual diorama card with floating sprites
                        Expanded(
                          flex: 5,
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(28),
                              border: Border.all(color: TidyPalette.royalBlue, width: 3.5),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.14),
                                  blurRadius: 16,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(24.5),
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  Image.asset(slide.roomAsset, fit: BoxFit.cover),
                                  Positioned(
                                    left: 14,
                                    right: 14,
                                    bottom: 14,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 14, vertical: 10),
                                      decoration: BoxDecoration(
                                        color: TidyPalette.trayCream.withValues(alpha: 0.94),
                                        borderRadius: BorderRadius.circular(18),
                                        border: Border.all(
                                            color: TidyPalette.royalBlue, width: 2.4),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                        children: slide.previewItems.map((id) {
                                          return Image.asset(
                                            'assets/images/items/$id.png',
                                            width: 48,
                                            height: 48,
                                            fit: BoxFit.contain,
                                          );
                                        }).toList(),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 22),
                        Text(
                          slide.title,
                          textAlign: TextAlign.center,
                          style: TidyTextStyles.display(24, color: palette.textPrimary),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          slide.body,
                          textAlign: TextAlign.justify,
                          style: TidyTextStyles.body(14.5, color: palette.textSecondary),
                        ),
                        const SizedBox(height: 12),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Dots + Primary CTA
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 6, 24, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(_slides.length, (idx) {
                      final active = idx == _page;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: active ? 26 : 9,
                        height: 9,
                        decoration: BoxDecoration(
                          color: active
                              ? TidyPalette.royalBlue
                              : TidyPalette.royalBlue.withValues(alpha: 0.25),
                          borderRadius: BorderRadius.circular(6),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 18),
                  GlossyPillButton(
                    width: double.infinity,
                    topColor: TidyPalette.emeraldLight,
                    bottomColor: TidyPalette.emerald,
                    borderColor: TidyPalette.emeraldDark,
                    onTap: () {
                      widget.appState.audio.playButton();
                      if (isLast) {
                        _finish();
                      } else {
                        _controller.nextPage(
                          duration: const Duration(milliseconds: 320),
                          curve: Curves.easeOutCubic,
                        );
                      }
                    },
                    child: Text(
                      isLast ? 'Start Tidying!' : 'Next',
                      style: TidyTextStyles.display(18),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardSlide {
  final String title;
  final String body;
  final String roomAsset;
  final List<String> previewItems;

  const _OnboardSlide({
    required this.title,
    required this.body,
    required this.roomAsset,
    required this.previewItems,
  });
}
