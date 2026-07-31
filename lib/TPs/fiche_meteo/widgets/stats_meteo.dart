import 'package:flutter/material.dart';

class Statistics extends StatefulWidget {
  const Statistics({super.key});

  @override
  State<Statistics> createState() => _Statistics();
}

class _Statistics extends State<Statistics> {

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          children: [
            Icon(Icons.water_drop, color: Colors.blue),
            Text('Humidité', style: TextStyle(
              fontSize: 20
            )),
            Text('40%', style: TextStyle(
                fontSize: 20
            )),
          ],
        ),
        Column(
          children: [
            Icon(Icons.air, color: Colors.grey),
            Text('Vent', style: TextStyle(
                fontSize: 20
            )),
            Text('12 km/h', style: TextStyle(
                fontSize: 20
            )),
          ],
        ),
        Column(
          children: [
            Icon(Icons.sunny, color: Colors.red),
            Text('UV', style: TextStyle(
                fontSize: 20
            )),
            Text('8/10', style: TextStyle(
                fontSize: 20
            )),
          ],
        ),
      ],
    );
  }
}