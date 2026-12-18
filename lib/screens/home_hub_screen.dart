import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/office_catalog.dart';
import '../state/game_app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/tidy_chrome.dart';
import 'gameplay_screen.dart';
import 'onboarding_screen.dart';

class HomeHubScreen extends StatefulWidget {
  final GameAppState appState;

  const HomeHubScreen({super.key, required this.appState});

  @override
  State<HomeHubScreen> createState() => _HomeHubScreenState();
}

class _HomeHubScreenState extends State<HomeHubScreen>
    with SingleTickerProviderStateMixin {
  int _tabIndex = 1; // 0: Shop, 1: Home (Default), 2: Rewards, 3: Settings
  BannerAd? _bannerAd;
  bool _bannerLoaded = false;
  late final AnimationController _pulseCtrl;

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat(reverse: true);

    widget.appState.addListener(_onAppStateChanged);
    _initBanner();
  }

  void _initBanner() {
    if (widget.appState.data.removeAdsOwned) return;
    _bannerAd = widget.appState.ads.createBanner(
      onLoaded: () {
        if (mounted) setState(() => _bannerLoaded = true);
      },
    );
  }

  void _onAppStateChanged() {
    if (widget.appState.data.removeAdsOwned && _bannerAd != null) {
      _bannerAd?.dispose();
      _bannerAd = null;
      _bannerLoaded = false;
    }
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    widget.appState.removeListener(_onAppStateChanged);
    _pulseCtrl.dispose();
    _bannerAd?.dispose();
    super.dispose();
  }

  Future<void> _launchLevel(int levelNum) async {
    widget.appState.audio.playButton();
    final won = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => GameplayScreen(
          appState: widget.appState,
          levelNumber: levelNum,
        ),
      ),
    );
    if (won == true && mounted) {
      final earned = widget.appState.pendingCelebrationCoins;
      widget.appState.clearCelebrationCoins();
      if (earned > 0) {
        widget.appState.audio.playCoin();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            backgroundColor: TidyPalette.emerald,
            content: Text(
              'Office Cleared! +$earned Coins added to your balance.',
              style: TidyTextStyles.body(14, color: Colors.white, weight: FontWeight.w800),
            ),
          ),
        );
      }
      setState(() {});
    }
  }

  void _openOfflineRewardSheet() {
    widget.appState.audio.playButton();
    final pending = widget.appState.offlinePendingCoins;
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          constraints: const BoxConstraints(maxWidth: 340),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFBF2),
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: TidyPalette.royalBlue, width: 3.5),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.inventory_2_rounded, color: TidyPalette.amber, size: 46),
              const SizedBox(height: 8),
              Text(
                'Offline Desk Bonus',
                style: TidyTextStyles.display(22, color: const Color(0xFF174487)),
              ),
              const SizedBox(height: 8),
              Text(
                pending > 0
                    ? 'Your spotless offices kept generating productivity coins while you were away. Collect your offline bonus now or double it instantly.'
                    : 'Your spotless offices passively earn productivity coins while you are away (up to 8 hours). Check back after a short break to collect!',
                textAlign: TextAlign.justify,
                style: TidyTextStyles.body(14, color: const Color(0xFF53453E)),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF1CE),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: TidyPalette.amber, width: 2),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.monetization_on_rounded,
                        color: TidyPalette.amberDark, size: 26),
                    const SizedBox(width: 8),
                    Text(
                      '+$pending Coins',
                      style: TidyTextStyles.display(20, color: const Color(0xFF6B3E00)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              if (pending > 0) ...[
                GlossyPillButton(
                  width: double.infinity,
                  topColor: TidyPalette.amberLight,
                  bottomColor: TidyPalette.amber,
                  borderColor: TidyPalette.amberDark,
                  onTap: () {
                    Navigator.pop(ctx);
                    widget.appState.ads.showRewardedAd(onRewardEarned: () async {
                      await widget.appState.claimOfflineReward(multiplier: 2);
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
                        size: 18,
                      ),
                      const SizedBox(width: 6),
                      Text('Claim 2x (+${pending * 2})', style: TidyTextStyles.display(16)),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                GlossyPillButton(
                  width: double.infinity,
                  onTap: () async {
                    Navigator.pop(ctx);
                    await widget.appState.claimOfflineReward(multiplier: 1);
                  },
                  child: Text('Collect +$pending', style: TidyTextStyles.display(16)),
                ),
              ] else
                GlossyPillButton(
                  width: double.infinity,
                  topColor: TidyPalette.royalBlueLight,
                  bottomColor: TidyPalette.royalBlue,
                  borderColor: TidyPalette.royalBlueDark,
                  onTap: () => Navigator.pop(ctx),
                  child: Text('Got It', style: TidyTextStyles.display(16)),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _handleRemoveAdsPurchase() async {
    widget.appState.audio.playButton();
    if (widget.appState.data.removeAdsOwned) return;

    if (widget.appState.iap.isStoreProductLoaded) {
      await widget.appState.iap.purchaseRemoveAds();
      return;
    }

    // Clear confirmation dialog when testing sideloaded APK outside Google Play Store
    if (!mounted) return;
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          constraints: const BoxConstraints(maxWidth: 340),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFBF2),
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: TidyPalette.royalBlue, width: 3.5),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.verified_rounded, color: TidyPalette.emerald, size: 44),
              const SizedBox(height: 8),
              Text(
                'Remove Ads (${widget.appState.iap.priceLabel})',
                textAlign: TextAlign.center,
                style: TidyTextStyles.display(20, color: const Color(0xFF174487)),
              ),
              const SizedBox(height: 10),
              Text(
                'Permanently removes all banner and interstitial ads across Tidy Office and unlocks instant ad-free basket fills and bonus rewards. Google Play Billing product ID: remove_ads_499.',
                textAlign: TextAlign.justify,
                style: TidyTextStyles.body(13.5, color: const Color(0xFF53453E)),
              ),
              const SizedBox(height: 16),
              GlossyPillButton(
                width: double.infinity,
                onTap: () async {
                  Navigator.pop(ctx);
                  await widget.appState.activateRemoveAds();
                  widget.appState.audio.playCoin();
                  if (!mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      behavior: SnackBarBehavior.floating,
                      backgroundColor: TidyPalette.emerald,
                      content: Text(
                        'Remove Ads enabled! Enjoy Tidy Office completely ad-free.',
                        style: TidyTextStyles.body(14, color: Colors.white),
                      ),
                    ),
                  );
                },
                child: Text('Confirm ${widget.appState.iap.priceLabel}',
                    style: TidyTextStyles.display(16)),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text('Cancel',
                    style: TidyTextStyles.display(14, color: TidyPalette.coralRed)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _rateApp() async {
    widget.appState.audio.playButton();
    await widget.appState.markRated();
    final uri = Uri.parse(
        'https://play.google.com/store/apps/details?id=com.f7developer.tidy_office');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text(
            'Thank you for rating Tidy Office by F7 Developer!',
            style: TidyTextStyles.body(13.5, color: Colors.white),
          ),
        ),
      );
    }
  }

  Future<void> _shareApp() async {
    widget.appState.audio.playButton();
    await Share.share(
      'Restore calm from office chaos in Tidy Office by F7 Developer! Sort cozy isometric workspaces at your own pace: https://play.google.com/store/apps/details?id=com.f7developer.tidy_office',
      subject: 'Tidy Office — Cozy Workspace Sorting Game',
    );
  }

  void _openAboutDialog() {
    widget.appState.audio.playButton();
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          constraints: const BoxConstraints(maxWidth: 340),
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFBF2),
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: TidyPalette.royalBlue, width: 3.5),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.asset('assets/images/app_icon.png', width: 72, height: 72),
              ),
              const SizedBox(height: 10),
              Text(
                'Tidy Office',
                style: TidyTextStyles.display(22, color: const Color(0xFF174487)),
              ),
              Text(
                'Version 1.0.0 • F7 Developer',
                style: TidyTextStyles.body(12.5,
                    color: TidyPalette.royalBlue, weight: FontWeight.w800),
              ),
              const SizedBox(height: 12),
              Text(
                'Tidy Office is a cozy isometric office-organizing puzzle game crafted by F7 Developer. Clear layered stacks of everyday workplace items at your own unhurried pace with crisp tactile feedback, gentle window rain ambiance, and zero countdown pressure.',
                textAlign: TextAlign.justify,
                style: TidyTextStyles.body(13.5, color: const Color(0xFF50423B)),
              ),
              const SizedBox(height: 16),
              GlossyPillButton(
                width: double.infinity,
                topColor: TidyPalette.royalBlueLight,
                bottomColor: TidyPalette.royalBlue,
                borderColor: TidyPalette.royalBlueDark,
                onTap: () => Navigator.pop(ctx),
                child: Text('Close', style: TidyTextStyles.display(16)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = TidyPalette.of(widget.appState.data.themeStyle);
    final showBanner =
        !widget.appState.data.removeAdsOwned && _bannerLoaded && _bannerAd != null;

    return Scaffold(
      backgroundColor: palette.scaffoldBg,
      body: Column(
        children: [
          Expanded(
            child: IndexedStack(
              index: _tabIndex,
              children: [
                _buildShopTab(palette),
                _buildHomeTab(palette),
                _buildRewardsTab(palette),
                _buildSettingsTab(palette),
              ],
            ),
          ),

          // Policy-compliant AdMob Banner anchored cleanly ABOVE bottom navigation (never over gameplay or system nav!)
          if (showBanner)
            Container(
              color: palette.scaffoldBg,
              alignment: Alignment.center,
              width: double.infinity,
              height: _bannerAd!.size.height.toDouble(),
              child: AdWidget(ad: _bannerAd!),
            ),

          // Tidy Room Signature Royal-Blue 3D Bottom Navigation Bar inside SafeArea
          _buildBottomNavBar(palette),
        ],
      ),
    );
  }

  Widget _buildBottomNavBar(TidyPalette palette) {
    final rewardsBadge = widget.appState.canClaimDailyReward ||
        widget.appState.claimableAchievementsCount > 0;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [palette.navBarTop, palette.navBarBottom],
        ),
        border: const Border(top: BorderSide(color: Colors.white, width: 2.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: [
              _navTabItem(0, Icons.shopping_cart_rounded, 'Shop', palette),
              _navTabItem(1, Icons.home_rounded, 'Home', palette),
              _navTabItem(2, Icons.emoji_events_rounded, 'Rewards', palette,
                  hasDot: rewardsBadge),
              _navTabItem(3, Icons.settings_rounded, 'Settings', palette),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navTabItem(
    int idx,
    IconData icon,
    String label,
    TidyPalette palette, {
    bool hasDot = false,
  }) {
    final active = _tabIndex == idx;
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          widget.appState.audio.playButton();
          setState(() => _tabIndex = idx);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: EdgeInsets.symmetric(horizontal: 5, vertical: active ? 5 : 8),
          decoration: BoxDecoration(
            color: active ? palette.navActiveTab : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
            border: active
                ? Border.all(color: Colors.white.withValues(alpha: 0.75), width: 1.8)
                : null,
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    icon,
                    color: Colors.white.withValues(alpha: active ? 1.0 : 0.78),
                    size: active ? 26 : 23,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    label,
                    style: TidyTextStyles.display(
                      11,
                      color: Colors.white.withValues(alpha: active ? 1.0 : 0.8),
                    ),
                  ),
                ],
              ),
              if (hasDot)
                Positioned(
                  top: 6,
                  right: 16,
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: TidyPalette.coralRed,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 1.5),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // ==================== TAB 1: HOME HUB (Exact Tidy Room Hub Feel) ====================
  Widget _buildHomeTab(TidyPalette palette) {
    final currentLevelDef = OfficeCatalog.getLevel(widget.appState.data.currentLevel);
    final hasOffline = widget.appState.hasOfflineRewardReady;

    return Stack(
      fit: StackFit.expand,
      children: [
        // Next Office Room Full-Bleed Preview Backdrop
        Image.asset(
          currentLevelDef.roomAsset,
          fit: BoxFit.cover,
        ),
        // Subtle sunlit scrim so HUD & Play button pop effortlessly
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                palette.scaffoldBg.withValues(alpha: 0.65),
                palette.overlayTint.withValues(alpha: 0.12),
                palette.scaffoldBg.withValues(alpha: 0.85),
              ],
            ),
          ),
        ),

        SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
            child: Column(
              children: [
                // Top HUD Row: Profile Badge (Briefcase emblem, non-living), Coins, Daily & Offline Bonus
                Row(
                  children: [
                    // Profile / Cleared Rooms Badge
                    GestureDetector(
                      onTap: () {
                        widget.appState.audio.playButton();
                        setState(() => _tabIndex = 2);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: palette.cardBg.withValues(alpha: 0.94),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: TidyPalette.royalBlue, width: 2.2),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.work_rounded,
                                color: TidyPalette.royalBlue, size: 20),
                            const SizedBox(width: 6),
                            Text(
                              'Cleared: ${widget.appState.data.highestCompletedLevel}',
                              style: TidyTextStyles.display(13, color: palette.textPrimary),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Spacer(),
                    // Offline Desk Bonus Chest Button
                    GestureDetector(
                      onTap: _openOfflineRewardSheet,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: hasOffline
                                ? const [TidyPalette.amberLight, TidyPalette.amber]
                                : [palette.cardBg, palette.cardBg],
                          ),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: hasOffline ? TidyPalette.amberDark : TidyPalette.royalBlue,
                            width: 2,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.inventory_2_rounded,
                              size: 18,
                              color: hasOffline ? Colors.white : TidyPalette.royalBlue,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              hasOffline ? '+${widget.appState.offlinePendingCoins}' : 'Bonus',
                              style: TidyTextStyles.display(
                                12.5,
                                color: hasOffline ? Colors.white : palette.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Coins Pill
                    GestureDetector(
                      onTap: () {
                        widget.appState.audio.playButton();
                        setState(() => _tabIndex = 0);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: palette.cardBg.withValues(alpha: 0.95),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: TidyPalette.amber, width: 2.2),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.monetization_on_rounded,
                                color: TidyPalette.amber, size: 20),
                            const SizedBox(width: 5),
                            Text(
                              '${widget.appState.data.coins}',
                              style: TidyTextStyles.display(14, color: palette.textPrimary),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // Signature TIDY OFFICE Logo
                const TidyOfficeLogo(scale: 0.92),

                const Spacer(),

                // Compact Frosted Current Office Card (No unnecessary scrolling!)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: palette.cardBg.withValues(alpha: 0.94),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: TidyPalette.royalBlue, width: 2.8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.16),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: TidyPalette.royalBlue.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              currentLevelDef.departmentTag,
                              style: TidyTextStyles.body(11.5,
                                  color: TidyPalette.royalBlue, weight: FontWeight.w800),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '${currentLevelDef.totalItems} Items',
                            style: TidyTextStyles.body(12,
                                color: palette.textSecondary, weight: FontWeight.w800),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          currentLevelDef.roomTitle,
                          style: TidyTextStyles.display(21, color: palette.textPrimary),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        currentLevelDef.description,
                        textAlign: TextAlign.justify,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: TidyTextStyles.body(13, color: palette.textSecondary),
                      ),
                      const SizedBox(height: 14),

                      // Signature Emerald Green Pulsing "Level N" Play Button (Exact Tidy Room CTA!)
                      AnimatedBuilder(
                        animation: _pulseCtrl,
                        builder: (context, child) => Transform.scale(
                          scale: 1.0 + _pulseCtrl.value * 0.028,
                          child: child,
                        ),
                        child: GlossyPillButton(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          topColor: TidyPalette.emeraldLight,
                          bottomColor: TidyPalette.emerald,
                          borderColor: TidyPalette.emeraldDark,
                          onTap: () => _launchLevel(widget.appState.data.currentLevel),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.play_arrow_rounded,
                                  color: Colors.white, size: 28),
                              const SizedBox(width: 6),
                              Text(
                                'Level ${widget.appState.data.currentLevel}',
                                style: TidyTextStyles.display(22),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Compact Horizontal Unlocked Floors Selector (Replay any completed office)
                      if (widget.appState.data.highestCompletedLevel > 0) ...[
                        const SizedBox(height: 12),
                        SizedBox(
                          height: 34,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: widget.appState.data.highestCompletedLevel + 1,
                            separatorBuilder: (_, _) => const SizedBox(width: 6),
                            itemBuilder: (context, idx) {
                              final lv = idx + 1;
                              final isCurrent = lv == widget.appState.data.currentLevel;
                              return GestureDetector(
                                onTap: () => _launchLevel(lv),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: isCurrent
                                        ? TidyPalette.royalBlue
                                        : palette.scaffoldBg,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: TidyPalette.royalBlue.withValues(alpha: 0.45),
                                    ),
                                  ),
                                  child: Text(
                                    'Lv.$lv',
                                    style: TidyTextStyles.display(
                                      12.5,
                                      color: isCurrent ? Colors.white : palette.textPrimary,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ==================== TAB 0: SHOP & REMOVE ADS IAP (USD 4.99) ====================
  Widget _buildShopTab(TidyPalette palette) {
    final owned = widget.appState.data.removeAdsOwned;
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Office Shop', style: TidyTextStyles.display(26, color: palette.textPrimary)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: palette.cardBg,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: TidyPalette.amber, width: 2),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.monetization_on_rounded, color: TidyPalette.amber, size: 20),
                      const SizedBox(width: 6),
                      Text('${widget.appState.data.coins}',
                          style: TidyTextStyles.display(15, color: palette.textPrimary)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Featured Remove Ads IAP Card (USD 4.99 — F7 Developer Mandatory Standard)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF288BF5), Color(0xFF1452B8)],
                ),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color(0xFFFFD54F), width: 3),
                boxShadow: [
                  BoxShadow(
                    color: TidyPalette.royalBlueDark.withValues(alpha: 0.3),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.workspace_premium_rounded,
                          color: TidyPalette.amberLight, size: 32),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          owned ? 'Ad-Free Active!' : 'Remove Ads Forever',
                          style: TidyTextStyles.display(21),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: owned ? TidyPalette.emerald : TidyPalette.amber,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          owned ? 'OWNED' : widget.appState.iap.priceLabel,
                          style: TidyTextStyles.display(13, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Enjoy uninterrupted focus with zero banner or interstitial ads, plus instant one-tap basket fills, extra tray slots, and doubled rewards.',
                    textAlign: TextAlign.justify,
                    style: TidyTextStyles.body(13.5, color: Colors.white.withValues(alpha: 0.94)),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: GlossyPillButton(
                          topColor: owned ? TidyPalette.emeraldLight : TidyPalette.amberLight,
                          bottomColor: owned ? TidyPalette.emerald : TidyPalette.amber,
                          borderColor: owned ? TidyPalette.emeraldDark : TidyPalette.amberDark,
                          padding: const EdgeInsets.symmetric(vertical: 11),
                          onTap: owned ? null : _handleRemoveAdsPurchase,
                          child: Text(
                            owned ? 'Thank You!' : 'Upgrade • ${widget.appState.iap.priceLabel}',
                            style: TidyTextStyles.display(15.5),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      TextButton(
                        onPressed: () {
                          widget.appState.audio.playButton();
                          widget.appState.iap.restorePurchases();
                        },
                        child: Text(
                          'Restore',
                          style: TidyTextStyles.display(13.5, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),
            Text('Desk Boosters', style: TidyTextStyles.display(18, color: palette.textPrimary)),
            const SizedBox(height: 10),

            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _shopBoosterCard(
                    palette: palette,
                    icon: Icons.search_rounded,
                    title: 'Hint Magnifier (+3)',
                    subtitle: 'Owned: ${widget.appState.data.hintBoosters} • Spot hidden supplies fast',
                    coinCost: 50,
                    onBuyCoins: () async {
                      final ok = await widget.appState.spendCoins(50);
                      if (ok) {
                        await widget.appState.addBoosters(hints: 3);
                        widget.appState.audio.playCoin();
                      }
                    },
                    onWatchAd: () {
                      widget.appState.ads.showRewardedAd(onRewardEarned: () async {
                        await widget.appState.addBoosters(hints: 1);
                        widget.appState.audio.playCoin();
                      });
                    },
                  ),
                  const SizedBox(height: 10),
                  _shopBoosterCard(
                    palette: palette,
                    icon: Icons.cleaning_services_rounded,
                    title: 'Auto-Pick Glove (+3)',
                    subtitle: 'Owned: ${widget.appState.data.gloveBoosters} • Sweeps 3 matching items instantly',
                    coinCost: 75,
                    onBuyCoins: () async {
                      final ok = await widget.appState.spendCoins(75);
                      if (ok) {
                        await widget.appState.addBoosters(gloves: 3);
                        widget.appState.audio.playCoin();
                      }
                    },
                    onWatchAd: () {
                      widget.appState.ads.showRewardedAd(onRewardEarned: () async {
                        await widget.appState.addBoosters(gloves: 1);
                        widget.appState.audio.playCoin();
                      });
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _shopBoosterCard({
    required TidyPalette palette,
    required IconData icon,
    required String title,
    required String subtitle,
    required int coinCost,
    required VoidCallback onBuyCoins,
    required VoidCallback onWatchAd,
  }) {
    final canAfford = widget.appState.data.coins >= coinCost;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: palette.cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: palette.cardBorder, width: 2),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: TidyPalette.royalBlue.withValues(alpha: 0.14),
            ),
            child: Icon(icon, color: TidyPalette.royalBlue, size: 28),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TidyTextStyles.display(16, color: palette.textPrimary)),
                Text(subtitle, style: TidyTextStyles.body(12, color: palette.textSecondary)),
              ],
            ),
          ),
          Column(
            children: [
              GlossyPillButton(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                borderRadius: 14,
                topColor: TidyPalette.royalBlueLight,
                bottomColor: TidyPalette.royalBlue,
                borderColor: TidyPalette.royalBlueDark,
                onTap: canAfford ? onBuyCoins : null,
                child: Text('$coinCost Coins', style: TidyTextStyles.display(12.5)),
              ),
              const SizedBox(height: 6),
              RewardedActionTag(
                label: 'Free +1',
                adFree: widget.appState.data.removeAdsOwned,
                onTap: onWatchAd,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ==================== TAB 2: DAILY REWARDS & ACHIEVEMENTS ====================
  Widget _buildRewardsTab(TidyPalette palette) {
    final canClaimDaily = widget.appState.canClaimDailyReward;
    final nextDayIdx = widget.appState.nextDailyDayIndex;

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Daily Rewards', style: TidyTextStyles.display(22, color: palette.textPrimary)),
                if (canClaimDaily)
                  GlossyPillButton(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                    borderRadius: 16,
                    onTap: () async {
                      final r = await widget.appState.claimDailyReward();
                      if (r != null && mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            behavior: SnackBarBehavior.floating,
                            backgroundColor: TidyPalette.emerald,
                            content: Text(
                              '${r.title} claimed! +${r.coins} Coins${r.hints > 0 ? ", +${r.hints} Hint" : ""}${r.gloves > 0 ? ", +${r.gloves} Glove" : ""}',
                              style: TidyTextStyles.body(13.5, color: Colors.white),
                            ),
                          ),
                        );
                      }
                    },
                    child: Text('Claim Today!', style: TidyTextStyles.display(13.5)),
                  )
                else
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: TidyPalette.emerald.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text('Claimed Today',
                        style: TidyTextStyles.display(12, color: TidyPalette.emeraldDark)),
                  ),
              ],
            ),
            const SizedBox(height: 10),

            // Compact 7-day horizontal strip (Zero scrolling bloat!)
            SizedBox(
              height: 82,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: OfficeCatalog.dailyRewards.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, idx) {
                  final def = OfficeCatalog.dailyRewards[idx];
                  final isCurrent = idx == nextDayIdx && canClaimDaily;
                  final isDone = idx < nextDayIdx || (!canClaimDaily && idx <= nextDayIdx);
                  return Container(
                    width: 72,
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: isCurrent
                          ? const Color(0xFFFFF2C6)
                          : palette.cardBg,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isCurrent
                            ? TidyPalette.amber
                            : (isDone ? TidyPalette.emerald : palette.cardBorder),
                        width: isCurrent ? 2.6 : 1.6,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(def.title,
                            style: TidyTextStyles.display(11.5, color: palette.textPrimary)),
                        const SizedBox(height: 3),
                        Icon(
                          isDone ? Icons.check_circle_rounded : Icons.monetization_on_rounded,
                          size: 20,
                          color: isDone ? TidyPalette.emerald : TidyPalette.amber,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '+${def.coins}',
                          style: TidyTextStyles.display(12, color: palette.textSecondary),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 14),
            Text('Office Achievements',
                style: TidyTextStyles.display(20, color: palette.textPrimary)),
            const SizedBox(height: 8),

            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.only(bottom: 10),
                itemCount: OfficeCatalog.achievements.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, idx) {
                  final ach = OfficeCatalog.achievements[idx];
                  final progress = widget.appState.achievementProgress(ach);
                  final ratio = (progress / ach.target).clamp(0.0, 1.0);
                  final claimed = widget.appState.data.claimedAchievements.contains(ach.id);
                  final claimable = widget.appState.isAchievementClaimable(ach);
                  final spriteDef = OfficeCatalog.items[ach.iconKey];

                  return Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: palette.cardBg,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: claimable ? TidyPalette.emerald : palette.cardBorder,
                        width: claimable ? 2.4 : 1.6,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 46,
                          height: 46,
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: palette.scaffoldBg,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: spriteDef != null
                              ? Image.asset(spriteDef.assetPath, fit: BoxFit.contain)
                              : const Icon(Icons.star_rounded, color: TidyPalette.amber),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(ach.title,
                                  style: TidyTextStyles.display(15, color: palette.textPrimary)),
                              Text(ach.description,
                                  style: TidyTextStyles.body(12, color: palette.textSecondary)),
                              const SizedBox(height: 6),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: LinearProgressIndicator(
                                  value: ratio,
                                  minHeight: 7,
                                  backgroundColor: palette.cardBorder.withValues(alpha: 0.45),
                                  valueColor: AlwaysStoppedAnimation(
                                      claimed ? TidyPalette.emerald : TidyPalette.royalBlue),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        if (claimed)
                          const Icon(Icons.check_circle_rounded,
                              color: TidyPalette.emerald, size: 28)
                        else if (claimable)
                          GlossyPillButton(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                            borderRadius: 12,
                            onTap: () => widget.appState.claimAchievement(ach),
                            child: Text('+${ach.coinReward}', style: TidyTextStyles.display(13)),
                          )
                        else
                          Text(
                            '${progress.clamp(0, ach.target)}/${ach.target}',
                            style: TidyTextStyles.display(12.5, color: palette.textSecondary),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==================== TAB 3: SETTINGS, THEME, RATE, SHARE, ABOUT ====================
  Widget _buildSettingsTab(TidyPalette palette) {
    final currentTheme = widget.appState.data.themeStyle;

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Text('Settings', style: TidyTextStyles.display(26, color: palette.textPrimary)),
            const SizedBox(height: 12),

            // Theme Settings (Default Light Mode + Warm Sunset + Night Shift)
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: palette.cardBg,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: palette.cardBorder, width: 1.8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Appearance Theme',
                      style: TidyTextStyles.display(16, color: palette.textPrimary)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _themeChoiceChip(
                          AppThemeStyle.daylight, 'Daylight', Icons.wb_sunny_rounded, currentTheme, palette),
                      const SizedBox(width: 8),
                      _themeChoiceChip(
                          AppThemeStyle.sunset, 'Warm', Icons.wb_twilight_rounded, currentTheme, palette),
                      const SizedBox(width: 8),
                      _themeChoiceChip(
                          AppThemeStyle.night, 'Night', Icons.nightlight_round, currentTheme, palette),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Audio & Haptics Card (Strictly Non-Musical Tactile SFX & Window Rain Ambient)
            Material(
              color: palette.cardBg,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(color: palette.cardBorder, width: 1.8),
              ),
              child: Column(
                children: [
                  SwitchListTile(
                    title: Text('Tactile Office SFX',
                        style: TidyTextStyles.display(15, color: palette.textPrimary)),
                    subtitle: Text('Crisp paper, basket, and tray clicks',
                        style: TidyTextStyles.body(12, color: palette.textSecondary)),
                    value: widget.appState.data.sfxEnabled,
                    activeThumbColor: TidyPalette.emerald,
                    onChanged: (v) => widget.appState.setSfxEnabled(v),
                  ),
                  Divider(height: 1, color: palette.cardBorder),
                  SwitchListTile(
                    title: Text('Window Rain Ambient',
                        style: TidyTextStyles.display(15, color: palette.textPrimary)),
                    subtitle: Text('Gentle natural rain sound (no music)',
                        style: TidyTextStyles.body(12, color: palette.textSecondary)),
                    value: widget.appState.data.rainEnabled,
                    activeThumbColor: TidyPalette.emerald,
                    onChanged: (v) => widget.appState.setRainEnabled(v),
                  ),
                  Divider(height: 1, color: palette.cardBorder),
                  SwitchListTile(
                    title: Text('Haptic Feedback',
                        style: TidyTextStyles.display(15, color: palette.textPrimary)),
                    subtitle: Text('Soft vibration on picks and basket stamps',
                        style: TidyTextStyles.body(12, color: palette.textSecondary)),
                    value: widget.appState.data.hapticsEnabled,
                    activeThumbColor: TidyPalette.emerald,
                    onChanged: (v) => widget.appState.setHapticsEnabled(v),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Community & Info Actions (Rate, Share, Onboarding, About)
            Material(
              color: palette.cardBg,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(color: palette.cardBorder, width: 1.8),
              ),
              child: Column(
                children: [
                  _settingsActionTile(
                    palette,
                    Icons.star_rate_rounded,
                    TidyPalette.amber,
                    'Rate Tidy Office',
                    'Support F7 Developer on Google Play',
                    _rateApp,
                  ),
                  Divider(height: 1, color: palette.cardBorder),
                  _settingsActionTile(
                    palette,
                    Icons.share_rounded,
                    TidyPalette.royalBlue,
                    'Share with Friends',
                    'Invite coworkers to tidy up together',
                    _shareApp,
                  ),
                  Divider(height: 1, color: palette.cardBorder),
                  _settingsActionTile(
                    palette,
                    Icons.menu_book_rounded,
                    TidyPalette.emerald,
                    'Replay Guide',
                    'View the 3-step office sorting onboarding',
                    () async {
                      widget.appState.audio.playButton();
                      await widget.appState.resetOnboardingForReplay();
                      if (!mounted) return;
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                            builder: (_) => OnboardingScreen(appState: widget.appState)),
                      );
                    },
                  ),
                  Divider(height: 1, color: palette.cardBorder),
                  _settingsActionTile(
                    palette,
                    Icons.info_outline_rounded,
                    TidyPalette.royalBlueDark,
                    'About Tidy Office',
                    'F7 Developer • Version 1.0.0',
                    _openAboutDialog,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _themeChoiceChip(
    AppThemeStyle style,
    String label,
    IconData icon,
    AppThemeStyle selected,
    TidyPalette palette,
  ) {
    final active = style == selected;
    return Expanded(
      child: GestureDetector(
        onTap: () => widget.appState.setTheme(style),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: active ? TidyPalette.royalBlue : palette.scaffoldBg,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: active ? TidyPalette.royalBlueDark : palette.cardBorder,
              width: 1.8,
            ),
          ),
          child: Column(
            children: [
              Icon(icon, size: 20, color: active ? Colors.white : palette.textPrimary),
              const SizedBox(height: 3),
              Text(
                label,
                style: TidyTextStyles.display(
                  12.5,
                  color: active ? Colors.white : palette.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _settingsActionTile(
    TidyPalette palette,
    IconData icon,
    Color iconColor,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return ListTile(
      leading: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: iconColor.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: iconColor, size: 22),
      ),
      title: Text(title, style: TidyTextStyles.display(15, color: palette.textPrimary)),
      subtitle: Text(subtitle, style: TidyTextStyles.body(12, color: palette.textSecondary)),
      trailing: Icon(Icons.chevron_right_rounded, color: palette.textSecondary),
      onTap: onTap,
    );
  }
}
