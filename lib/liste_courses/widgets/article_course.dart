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
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(context).push(
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 600),
            pageBuilder: (context, animation, secondaryAnimation) {
              return DetailArticle(
                nomArticle: widget.nomArticle,
                prix: widget.prix,
                imageUrl: widget.imageUrl,
              );
            },
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              // Rotation de 0 à 180° (π radians) sur l'axe Y
              final rotateAnim = Tween(begin: 0.0, end: 1.0).animate(animation);

              return AnimatedBuilder(
                animation: rotateAnim,
                child: child,
                builder: (context, child) {
                  final angle = rotateAnim.value * 3.14159; // 0 → π

                  // Pendant la 2e moitié de l'animation, on affiche déjà
                  // le contenu final "à l'endroit" (sinon le texte apparaît en miroir)
                  final isSecondHalf = rotateAnim.value > 0.5;

                  return Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()
                      ..setEntry(3, 2, 0.001) // effet de perspective
                      ..rotateY(isSecondHalf ? angle - 3.14159 : angle),
                    child: isSecondHalf ? child : Container(color: Colors.transparent),
                  );
                },
              );
            },
          ),
        );
      },
      borderRadius: BorderRadius.circular(15),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 10.0),
        child: Container(
          padding: const EdgeInsets.all(12.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15.0),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                spreadRadius: 1,
                blurRadius: 5,
                offset: const Offset(0, 3),
              ),
            ],
            border: Border.all(color: Colors.green.shade200),
          ),
          child: Row(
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
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              // Prix
              Text(
                '${widget.prix.toStringAsFixed(2)} €',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.green,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
