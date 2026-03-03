import 'dart:async';
import 'dart:math';
import 'package:falling_dot/config.dart';
import 'package:falling_dot/game/components/falling_dot.dart';
import 'package:falling_dot/game/components/player.dart';
import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum PlayState { ready, playing, gameOver }

class FallingDotGame extends FlameGame
    with HasCollisionDetection, TapCallbacks {
  FallingDotGame()
    : super(
        camera: CameraComponent.withFixedResolution(
          width: gameWidth,
          height: gameHeight,
        ),
      );

  PlayState playState = PlayState.ready;

  final ValueNotifier<int> score = ValueNotifier(0);
  final ValueNotifier<int> lives = ValueNotifier(3);
  final ValueNotifier<int> highScore = ValueNotifier(0);

  static const _highScoreKey = 'high_score';

  double get width => size.x;

  double get height => size.y;

  final _rand = Random();
  late final TimerComponent _spawnTimer;

  void startGame() {
    playState = PlayState.playing;
    score.value = 0;
    lives.value = 3;

    world.removeAll(world.children.query<FallingDot>());
    _spawnTimer.timer.start();
  }

  void loseLife() {
    if (playState != PlayState.playing) return;
    lives.value--;
    _shakeCamera();
    if (lives.value <= 0) gameOver();
  }

  void _shakeCamera() {
    camera.viewfinder.add(
      MoveEffect.by(
        Vector2(12, 0),
        EffectController(duration: 0.05, reverseDuration: 0.05, repeatCount: 3),
      ),
    );
  }

  void _spawnDot() {
    if (playState != PlayState.playing) return;

    final x = dotRadius + _rand.nextDouble() * (gameWidth - dotRadius * 2);
    final color = dotColors[_rand.nextInt(dotColors.length)];
    world.add(FallingDot(startPosition: Vector2(x, -dotRadius), color: color));
  }

  @override
  FutureOr<void> onLoad() async {
    super.onLoad();
    camera.viewfinder.anchor = Anchor.topLeft;

    final prefs = await SharedPreferences.getInstance();
    highScore.value = prefs.getInt(_highScoreKey) ?? 0;

    world.add(Player());
    _spawnTimer = TimerComponent(
      period: dotSpawnInterval,
      repeat: true,
      onTick: _spawnDot,
    );
    world.add(_spawnTimer);

    playState = PlayState.ready;
    overlays.add(PlayState.ready.name);
  }

  @override
  void onTapDown(TapDownEvent event) {
    super.onTapDown(event);
    if (playState == PlayState.ready || playState == PlayState.gameOver) {
      overlays.remove(PlayState.ready.name);
      overlays.remove(PlayState.gameOver.name);
      startGame();
    }
  }

  void gameOver() {
    if (playState == PlayState.gameOver) return;

    playState = PlayState.gameOver;
    _spawnTimer.timer.stop();

    if (score.value > highScore.value) {
      highScore.value = score.value;
      _saveHighScore();
    }

    overlays.add(PlayState.gameOver.name);
  }

  Future<void> _saveHighScore() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_highScoreKey, highScore.value);
  }

  @override
  Color backgroundColor() {
    return Color(bgColor);
  }
}
