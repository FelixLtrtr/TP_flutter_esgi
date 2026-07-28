import 'package:flutter/material.dart';

class JeuVideo extends StatefulWidget {
  const JeuVideo({super.key, required this.title});
  final String title;

  @override
  State<JeuVideo> createState() => _JeuVideo();
}

class _JeuVideo extends State<JeuVideo> {

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: Card(
          clipBehavior: Clip.antiAlias,
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: Stack(
            children: [
              // 1. Fond coloré (simulation d'image)
              Container(
                color: Colors.deepOrangeAccent,
              ),
              // 2. Dégradé pour la lisibilité du texte en bas
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black87],
                    stops: [0.6, 1.0],
                  ),
                ),
              ),
              // 3. Badge "NEW" en haut à droite
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'NEW',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
              // 4. Nom du jeu en bas à gauche
              const Positioned(
                bottom: 12,
                left: 12,
                child: Text(
                  'Super Adventure World',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}