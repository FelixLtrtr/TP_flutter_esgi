import 'package:click_app/liste_courses/widgets/gravity_style.dart';
import 'package:flutter/material.dart';

class PageListeCourses extends StatefulWidget {
  const PageListeCourses({super.key, required this.title});
  final String title;

  @override
  State<PageListeCourses> createState() => _PageListeCoursesState();
}

class _PageListeCoursesState extends State<PageListeCourses> {
  // Modèle de données simplifié pour les articles
  final List<Map<String, dynamic>> _articlesData = [
    {'nom': 'Pâtes', 'prix': 3.99, 'img': 'https://images.unsplash.com/photo-1551183053-bf91a1d81141?q=80&w=500'},
    {'nom': 'Pizza', 'prix': 11.99, 'img': 'https://images.unsplash.com/photo-1513104890138-7c749659a591?q=80&w=500'},
    {'nom': 'Emmental', 'prix': 2.99, 'img': 'https://images.unsplash.com/photo-1552767059-ce182ead6c1b?q=80&w=500'},
    {'nom': 'Parfum', 'prix': 75.00, 'img': 'https://images.unsplash.com/photo-1541643600914-78b084683601?q=80&w=500'},
    {'nom': 'Aspirateur', 'prix': 199.99, 'img': 'https://images.unsplash.com/photo-1558317374-067fb5f30001?q=80&w=500'},
    {'nom': 'Beurre', 'prix': 2.50, 'img': 'https://images.unsplash.com/photo-1589985270826-4b7bb135bc9d?q=80&w=500'},
    {'nom': 'Oeufs', 'prix': 3.20, 'img': 'https://images.unsplash.com/photo-1506976785307-8732e854ad03?q=80&w=500'},
    {'nom': 'Liquide vaisselle', 'prix': 1.80, 'img': 'https://images.unsplash.com/photo-1584622781564-1d9876a1dee1?q=80&w=500'},
    {'nom': 'Chaussures', 'prix': 89.90, 'img': 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?q=80&w=500'},
    {'nom': 'T-shirts', 'prix': 15.00, 'img': 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?q=80&w=500'},
    {'nom': 'Télévision', 'prix': 499.00, 'img': 'https://images.unsplash.com/photo-1593359677879-a4bb92f829d1?q=80&w=500'},
    {'nom': 'Casque audio', 'prix': 129.99, 'img': 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?q=80&w=500'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(8.0),
        itemCount: _articlesData.length,
        itemBuilder: (context, index) {
          final data = _articlesData[index];
          return CourseGravity(
            key: ValueKey(data['nom']), 
            nomArticle: data['nom'],
            prix: data['prix'],
            imageUrl: data['img'],
            index: index, // On passe l'index ici
            delay: Duration(milliseconds: index * 150), // Délai légèrement augmenté pour l'effet de pile
          );
        },
        separatorBuilder: (context, index) => const SizedBox(height: 5),
      ),
    );
  }
}
