import 'package:flutter/material.dart';

class ProfileCard extends StatelessWidget{
  const ProfileCard({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Card(
        child: Container(
            child: const Column(
            spacing: 10,
            children: [
              Text("Félix LETERTRE",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              Text("Développeur fullstack Java/Angular - DSI France Travail",
                  style: TextStyle(fontStyle: FontStyle.italic, color: Colors.blueAccent))
            ],
          )
        )
      )
    );
  }
}