import 'package:falling_dot/game/falling_dot_game.dart';
import 'package:falling_dot/widgets/lives_card.dart';
import 'package:falling_dot/widgets/overlay_screen.dart';
import 'package:falling_dot/widgets/score_card.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(GameApp());
}

class GameApp extends StatefulWidget {
  const GameApp({super.key});

  @override
  State<GameApp> createState() => _GameAppState();
}

class _GameAppState extends State<GameApp> {
  late final FallingDotGame game;

  @override
  void initState() {
    super.initState();
    game = FallingDotGame();
  }
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.pressStart2pTextTheme().apply(
          bodyColor: const Color(0xff184e77),
          displayColor: const Color(0xff184e77),
        ),
      ),
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xffa9d6e5), Color(0xfff2e8cf)],
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ScoreCard(score: game.score, highScore: game.highScore),
                    LivesCard(lives: game.lives),
                  ],
                ),
                Expanded(
                  child: GameWidget(
                    game: game,
                    overlayBuilderMap: {
                      PlayState.ready.name: (context, game) =>
                          const OverlayScreen(
                            title: 'TAP TO START',
                            subtitle: 'Catch the dots',
                          ),
                      PlayState.gameOver.name: (context, game) =>
                          const OverlayScreen(
                            title: 'GAME OVER',
                            subtitle: 'Tap to try again',
                          ),
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
