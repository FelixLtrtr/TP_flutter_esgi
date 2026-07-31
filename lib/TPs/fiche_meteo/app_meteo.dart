import 'package:click_app/TPs/fiche_meteo/pages/page_meteo.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const Meteo());
}

class Meteo extends StatelessWidget {
  const Meteo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Carte profil',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const PageMeteo(title: 'Flutter Demo Home Page'),
    );
  }
}