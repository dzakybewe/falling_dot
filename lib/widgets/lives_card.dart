import 'package:flutter/material.dart';

class LivesCard extends StatelessWidget {
  const LivesCard({super.key, required this.lives});

  final ValueNotifier<int> lives;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: lives,
      builder: (context, lives, _) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(
              3,
              (i) => Icon(
                i < lives ? Icons.favorite : Icons.favorite_border,
                color: const Color(0xff184e77),
                size: 24,
              ),
            ),
          ),
        );
      },
    );
  }
}
