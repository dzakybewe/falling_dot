import 'dart:async';

import 'package:falling_dot/config.dart';
import 'package:falling_dot/game/falling_dot_game.dart';
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';

class Player extends PositionComponent
    with DragCallbacks, HasGameReference<FallingDotGame> {
  Player()
    : super(size: Vector2(playerWidth, playerHeight), anchor: Anchor.center, children: [RectangleHitbox()]);

  final Paint _paint = Paint()
    ..color = Colors.blue
    ..style = PaintingStyle.fill;

  @override
  FutureOr<void> onLoad() {
    super.onLoad();
    position = Vector2(game.width / 2, game.height - size.y *2);
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    canvas.drawRect(size.toRect(), _paint);
  }

  @override
  void onDragUpdate(DragUpdateEvent event) {
    super.onDragUpdate(event);
    position.x += event.localDelta.x;

    position.x = position.x.clamp(size.x / 2, game.width - size.x / 2);
  }
}
