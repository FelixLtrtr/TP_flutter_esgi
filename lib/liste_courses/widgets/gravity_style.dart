import 'package:click_app/liste_courses/widgets/article_course.dart';
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';

class CourseGravity extends StatefulWidget {
  const CourseGravity({
    super.key,
    required this.nomArticle,
    required this.prix,
    required this.imageUrl,
    required this.index,
    this.delay = Duration.zero,
  });

  final String nomArticle;
  final double prix;
  final String imageUrl;
  final int index;
  final Duration delay;

  @override
  State<CourseGravity> createState() => _CourseGravityState();
}

class _CourseGravityState extends State<CourseGravity>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  
  // On calcule un point de départ global pour que tous les articles
  // tombent du même endroit en haut de l'écran.
  // 500 est la base, et on ajoute la hauteur estimée des articles précédents (92px env.)
  late double _startPos;
  late double _offsetY;

  @override
  void initState() {
    super.initState();

    
    // Calcul de la position de départ relative à l'emplacement final de l'item
    _startPos = -(600.0 + widget.index * 95.0);
    _offsetY = _startPos;

    _controller = AnimationController(
      vsync: this,
      // La valeur maximale correspond à la distance à parcourir pour arriver à 0
      upperBound: _startPos.abs(), 
    )..addListener(() {
        setState(() {
          _offsetY = _startPos + _controller.value;
        });
      });

    _startFallWithDelay();
  }

  void _startFallWithDelay() async {
    await Future.delayed(widget.delay);
    if (!mounted) return;

    // Simulation de gravité : chute vers la position 0
    final simulation = GravitySimulation(
      1500.0, // accélération plus forte pour un effet d'impact
      0.0,    // position initiale (relative à _startPos)
      _startPos.abs(), // position finale
      0.0,    // vitesse initiale
    );

    _controller.animateWith(simulation);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(0, _offsetY),
      child: ArticleCourse(
        nomArticle: widget.nomArticle,
        prix: widget.prix,
        imageUrl: widget.imageUrl,
      ),
    );
  }
}
