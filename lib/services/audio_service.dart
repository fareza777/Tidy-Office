import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';

/// Purely non-musical tactile office Foley SFX & optional natural window rain ambient.
/// Strictly zero musical instruments or melodic BGM.
class AudioService {
  static final AudioService _instance = AudioService._internal();
  factory AudioService() => _instance;
  AudioService._internal();

  final List<AudioPlayer> _sfxPool = [];
  int _poolIndex = 0;
  AudioPlayer? _rainPlayer;

  bool sfxEnabled = true;
  bool rainEnabled = false;
  bool hapticsEnabled = true;
  bool _initialized = false;

  Future<void> init({
    required bool sfx,
    required bool rain,
    required bool haptics,
  }) async {
    sfxEnabled = sfx;
    rainEnabled = rain;
    hapticsEnabled = haptics;

    if (!_initialized) {
      _initialized = true;
      try {
        for (int i = 0; i < 6; i++) {
          final p = AudioPlayer();
          await p.setReleaseMode(ReleaseMode.stop);
          _sfxPool.add(p);
        }
        _rainPlayer = AudioPlayer();
        await _rainPlayer!.setReleaseMode(ReleaseMode.loop);
        await _rainPlayer!.setVolume(0.28);
      } catch (_) {
        // Headless test / unavailable audio channel fallback
        _sfxPool.clear();
        _rainPlayer = null;
      }
    }
    await syncRainAmbient();
  }

  Future<void> syncRainAmbient() async {
    if (_rainPlayer == null) return;
    try {
      if (rainEnabled) {
        await _rainPlayer!.play(AssetSource('audio/ambient_rain.wav'));
      } else {
        await _rainPlayer!.stop();
      }
    } catch (_) {
      // Ignore audio errors on headless/test environments
    }
  }

  Future<void> _play(String asset, {double volume = 0.85}) async {
    if (!sfxEnabled || _sfxPool.isEmpty) return;
    try {
      final player = _sfxPool[_poolIndex];
      _poolIndex = (_poolIndex + 1) % _sfxPool.length;
      await player.stop();
      await player.setVolume(volume);
      await player.play(AssetSource(asset));
    } catch (_) {
      // Safe fallback
    }
  }

  void playPick() {
    _play('audio/sfx_pick.wav', volume: 0.85);
    if (hapticsEnabled) HapticFeedback.lightImpact();
  }

  void playTrayDrop() {
    _play('audio/sfx_tray.wav', volume: 0.8);
    if (hapticsEnabled) HapticFeedback.selectionClick();
  }

  void playBasketLand() {
    _play('audio/sfx_basket_land.wav', volume: 0.9);
    if (hapticsEnabled) HapticFeedback.lightImpact();
  }

  void playBasketComplete() {
    _play('audio/sfx_basket_complete.wav', volume: 0.95);
    if (hapticsEnabled) HapticFeedback.mediumImpact();
  }

  void playBlocked() {
    _play('audio/sfx_blocked.wav', volume: 0.78);
    if (hapticsEnabled) HapticFeedback.vibrate();
  }

  void playButton() {
    _play('audio/sfx_button.wav', volume: 0.72);
    if (hapticsEnabled) HapticFeedback.selectionClick();
  }

  void playCoin() {
    _play('audio/sfx_coin.wav', volume: 0.78);
    if (hapticsEnabled) HapticFeedback.selectionClick();
  }

  void playLevelWin() {
    _play('audio/sfx_level_win.wav', volume: 0.95);
    if (hapticsEnabled) HapticFeedback.heavyImpact();
  }

  void dispose() {
    for (final p in _sfxPool) {
      p.dispose();
    }
    _rainPlayer?.dispose();
  }
}
