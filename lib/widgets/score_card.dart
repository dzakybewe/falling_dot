import 'package:flutter/material.dart';

class ScoreCard extends StatelessWidget {
  const ScoreCard({super.key, required this.score, required this.highScore});

  final ValueNotifier<int> score;
  final ValueNotifier<int> highScore;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ValueListenableBuilder(
          valueListenable: score,
          builder: (context, score, _) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 2),
              child: Text(
                'Score: $score'.toUpperCase(),
                style: Theme.of(context).textTheme.titleLarge,
              ),
            );
          },
        ),
        ValueListenableBuilder(
          valueListenable: highScore,
          builder: (context, highScore, _) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
              child: Text(
                'Best: $highScore'.toUpperCase(),
                style: Theme.of(context).textTheme.titleSmall,
              ),
            );
          },
        ),
      ],
    );
  }
}
