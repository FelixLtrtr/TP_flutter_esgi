import 'package:click_app/widget/stats_meteo.dart';
import 'package:flutter/material.dart';

class PageListeCourses extends StatefulWidget {
  const PageListeCourses({super.key, required this.title});
  final String title;

  @override
  State<PageListeCourses> createState() => _PageListeCourses();
}

class _PageListeCourses extends State<PageListeCourses> {

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.all(12.0),
        child: Card(
            child: Container(
                child: const Column(
                    spacing: 10,
                    children: [
                      Text('Nantes : 32°C',
                          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
                      Text('Temps ensoleillé, pensez à vous hydrater',
                          style: TextStyle(fontSize: 20)),
                      Statistics()
                    ]
                )
            )
        )
    );
  }
}