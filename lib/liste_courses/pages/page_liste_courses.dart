import 'package:flutter/material.dart';
import '../widgets/article_course.dart';

class PageListeCourses extends StatefulWidget {
  const PageListeCourses({super.key, required this.title});
  final String title;

  @override
  State<PageListeCourses> createState() => _PageListeCoursesState();
}

class _PageListeCoursesState extends State<PageListeCourses> {
  // Liste des articles
  final List<ArticleCourse> _listeDeCourses = [
    const ArticleCourse(
      nomArticle: 'Pâtes',
      prix: 3.99,
      imageUrl: 'https://images.unsplash.com/photo-1551183053-bf91a1d81141?q=80&w=500',
    ),
    const ArticleCourse(
      nomArticle: 'Pizza',
      prix: 11.99,
      imageUrl: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?q=80&w=500',
    ),
    const ArticleCourse(
      nomArticle: 'Emmental',
      prix: 2.99,
      imageUrl: 'https://images.unsplash.com/photo-1552767059-ce182ead6c1b?q=80&w=500',
    ),
    const ArticleCourse(
      nomArticle: 'Parfum',
      prix: 75.00,
      imageUrl: 'https://images.unsplash.com/photo-1541643600914-78b084683601?q=80&w=500',
    ),
    const ArticleCourse(
      nomArticle: 'Aspirateur',
      prix: 199.99,
      imageUrl: 'https://images.unsplash.com/photo-1558317374-067fb5f30001?q=80&w=500',
    ),
    const ArticleCourse(
      nomArticle: 'Beurre',
      prix: 2.50,
      imageUrl: 'https://images.unsplash.com/photo-1589985270826-4b7bb135bc9d?q=80&w=500',
    ),
    const ArticleCourse(
      nomArticle: 'Oeufs',
      prix: 3.20,
      imageUrl: 'https://images.unsplash.com/photo-1506976785307-8732e854ad03?q=80&w=500',
    ),
    const ArticleCourse(
      nomArticle: 'Liquide vaisselle',
      prix: 1.80,
      imageUrl: 'https://images.unsplash.com/photo-1584622781564-1d9876a1dee1?q=80&w=500',
    ),
    const ArticleCourse(
      nomArticle: 'Chaussures',
      prix: 89.90,
      imageUrl: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?q=80&w=500',
    ),
    const ArticleCourse(
      nomArticle: 'T-shirts',
      prix: 15.00,
      imageUrl: 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?q=80&w=500',
    ),
    const ArticleCourse(
      nomArticle: 'Télévision',
      prix: 499.00,
      imageUrl: 'https://images.unsplash.com/photo-1593359677879-a4bb92f829d1?q=80&w=500',
    ),
    const ArticleCourse(
      nomArticle: 'Casque audio',
      prix: 129.99,
      imageUrl: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?q=80&w=500',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: _listeDeCourses.length,
        itemBuilder: (context, index) {
          return _listeDeCourses[index];
        },
      ),
    );
  }
}
