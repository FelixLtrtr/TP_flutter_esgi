import 'package:click_app/page/page_meteo.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const ListeCourses());
}

class ListeCourses extends StatelessWidget {
  const ListeCourses({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Carte profil',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const PageListeCourses(title: 'Liste des courses'),
    );
  }
}