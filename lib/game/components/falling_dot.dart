import 'package:falling_dot/config.dart';
import 'package:falling_dot/game/components/player.dart';
import 'package:falling_dot/game/falling_dot_game.dart';
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flutter/material.dart';

class FallingDot extends PositionComponent
    with CollisionCallbacks, HasGameReference<FallingDotGame> {
  FallingDot({required Vector2 startPosition, required Color color})
    : _color = color,
      super(
        position: startPosition,
        size: Vector2.all(dotRadius * 2),
        anchor: Anchor.center,
        children: [CircleHitbox()],
      );

  final Color _color;
  late final Paint _paint = Paint()
    ..color = _color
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
      game.world.add(
        CircleComponent(
          radius: dotRadius,
          position: position.clone(),
          anchor: Anchor.center,
          paint: Paint()
            ..color = _color.withValues(alpha: 0.7)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 4,
        )..addAll([
          ScaleEffect.to(
            Vector2.all(3.0),
            EffectController(duration: 0.3),
          ),
          RemoveEffect(delay: 0.3),
        ]),
      );
      removeFromParent();
    }
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (game.playState != PlayState.playing) return;

    position.y += _speed * dt;

    if (position.y - size.y / 2 > game.height) {
      game.loseLife();
      removeFromParent();
    }
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    canvas.drawCircle(size.toOffset() / 2, size.x / 2, _paint);
  }
}
