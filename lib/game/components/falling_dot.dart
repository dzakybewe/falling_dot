import 'package:falling_dot/config.dart';
import 'package:falling_dot/game/components/player.dart';
import 'package:falling_dot/game/falling_dot_game.dart';
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class FallingDot extends PositionComponent
    with CollisionCallbacks, HasGameReference<FallingDotGame> {
  FallingDot({required Vector2 startPosition})
    : super(
        position: startPosition,
        size: Vector2.all(dotRadius * 2),
        anchor: Anchor.center,
        children: [CircleHitbox()],
      );

  final Paint _paint = Paint()
    ..color = Colors.red
    ..style = PaintingStyle.fill;

  final double _speed = dotFallSpeed;

  @override
  void onCollisionStart(
    Set<Vector2> intersectionPoints,
    PositionComponent other,
  ) {
    super.onCollisionStart(intersectionPoints, other);
    if (other is Player && game.playState == PlayState.playing) {
      game.score.value++;
      removeFromParent();
    }
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (game.playState != PlayState.playing) return;

    position.y += _speed * dt;

    if (position.y - size.y / 2 > game.height) {
      game.gameOver();
      removeFromParent();
    }
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    canvas.drawCircle(size.toOffset() / 2, size.x / 2, _paint);
  }
}
