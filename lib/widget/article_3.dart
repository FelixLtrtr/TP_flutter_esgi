import 'package:flutter/material.dart';


class Article3 extends StatefulWidget {
  const Article3({super.key, required this.title});
  final String title;

  @override
  State<Article3> createState() => _Article3();
}

class _Article3 extends State<Article3> {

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
                color: Colors.amber,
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
              // 4. Nom du jeu en bas à gauche
              const Positioned(
                bottom: 12,
                left: 12,
                child: Text(
                  'PC Samsung',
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
