import 'package:flutter/material.dart';


class Article1 extends StatefulWidget {
  const Article1({super.key, required this.title});
  final String title;

  @override
  State<Article1> createState() => _Article1();
}

class _Article1 extends State<Article1> {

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
              // 4. Nom de l'article en bas à gauche
              const Positioned(
                bottom: 12,
                left: 12,
                child: Text(
                  'Tondeuse à gazon',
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
