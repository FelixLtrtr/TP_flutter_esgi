import 'package:click_app/projet_liste_courses/liste_courses/pages/page_liste_courses.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const ListeCourses());
}

class ListeCourses extends StatelessWidget {
  const ListeCourses({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Liste des courses',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const PageListeCourses(title: 'Liste des courses'),
    );
  }
}