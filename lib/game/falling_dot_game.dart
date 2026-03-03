import 'dart:async';
import 'dart:math';
import 'package:falling_dot/config.dart';
import 'package:falling_dot/game/components/falling_dot.dart';
import 'package:falling_dot/game/components/player.dart';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';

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
    if (lives.value <= 0) gameOver();
  }

  void _spawnDot() {
    if (playState != PlayState.playing) return;

    final x = _rand.nextDouble() * width;
    world.add(FallingDot(startPosition: Vector2(x, -dotRadius)));
  }

  @override
  FutureOr<void> onLoad() {
    super.onLoad();
    camera.viewfinder.anchor = Anchor.topLeft;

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

    // stop spawn
    _spawnTimer.timer.stop();

    // tampilkan overlay
    overlays.add(PlayState.gameOver.name);
  }

  @override
  Color backgroundColor() {
    return Color(bgColor);
  }
}
