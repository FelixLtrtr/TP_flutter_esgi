import 'package:flutter/material.dart';


class Article2 extends StatefulWidget {
  const Article2({super.key, required this.title});
  final String title;

  @override
  State<Article2> createState() => _Article2();
}

class _Article2 extends State<Article2> {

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
                color: Colors.green,
              ),
              // 2. Dégradé pour la lisibilité du texte en bas
              Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.deepPurple,
                  )
                ),
              ),
              // 4. Nom du jeu en bas à gauche
              const Positioned(
                bottom: 12,
                left: 12,
                child: Text(
                  'Voiture Toyota',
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
