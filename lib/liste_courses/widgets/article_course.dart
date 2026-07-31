import 'package:flutter/material.dart';
import 'detail_article.dart';

class ArticleCourse extends StatefulWidget {
  const ArticleCourse({
    super.key,
    required this.nomArticle,
    required this.prix,
    required this.imageUrl,
  });

  final String nomArticle;
  final double prix;
  final String imageUrl;

  @override
  State<ArticleCourse> createState() => _ArticleCourseState();
}

class _ArticleCourseState extends State<ArticleCourse> {

  bool _touched = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        setState(() {
          _touched = true; // déclenche l'animation du borderRadius
        });

        // On attend la fin de l'animation avant de changer de page
        await Future.delayed(const Duration(milliseconds: 300));

        if (!mounted) return; // sécurité si le widget a été détruit entre temps

        Navigator.of(context).push(
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 800),
            reverseTransitionDuration: const Duration(milliseconds: 800),
            pageBuilder: (context, animation, secondaryAnimation) {
              return DetailArticle(
                nomArticle: widget.nomArticle,
                prix: widget.prix,
                imageUrl: widget.imageUrl,
              );
            },
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              final rotateAnim = Tween(begin: 0.0, end: 1.0).animate(animation);
              return AnimatedBuilder(
                animation: rotateAnim,
                child: child,
                builder: (context, child) {
                  final angle = rotateAnim.value * 3 * 3.14159;
                  final isSecondHalf = rotateAnim.value > 0.5;
                  return Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()
                      ..setEntry(3, 2, 0.001)
                      ..rotateY(isSecondHalf ? angle - 3.14159 : angle),
                    child: isSecondHalf ? child : Container(color: Colors.transparent),
                  );
                },
              );
            },
          ),
        );

        // Remet _touched à false pour que la carte reprenne sa forme initiale
        // au retour sur cette page
        setState(() {
          _touched = false;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Color(0xFF752103),
          border: Border.all(color: Colors.orange),
          borderRadius: BorderRadius.circular(_touched ? 30.0 : 8.0),
        ),
        height: _touched ? 100 : 80,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Image de l'article
              ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.network(
                  widget.imageUrl,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.shopping_cart, size: 40, color: Colors.grey),
                ),
              ),
              const SizedBox(width: 15),
              // Nom de l'article
              Expanded(
                child: Text(
                  widget.nomArticle,
                  style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                  ),
                ),
              ),
              // Prix
              Text(
                '${widget.prix.toStringAsFixed(2)} €',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ]
        ),
      ),
    );
  }
}