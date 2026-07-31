import 'package:click_app/TPs/carte_jeu_video/widgets/page_jeu_video.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const VideoGame());
}

class VideoGame extends StatelessWidget {
  const VideoGame({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Carte profil',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const JeuVideo(title: 'Flutter Demo Home Page'),
    );
  }
}