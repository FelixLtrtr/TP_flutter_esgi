import 'package:flutter/material.dart';

class ArticleCourse1 extends StatefulWidget{
  const ArticleCourse1 ({super.key});

  @override
  State<ArticleCourse1> createState() => _ArticleCourse1;
}

class _ArticleCourse1 extends State<ArticleCourse1> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Container(
            color: Colors.green,
            child:,
          ),
        ),
      )

    )
  }

}