import 'package:click_app/TPs/app_3_carte_produit/widgets/article_1.dart';
import 'package:click_app/TPs/app_3_carte_produit/widgets/article_2.dart';
import 'package:click_app/TPs/app_3_carte_produit/widgets/article_3.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const ListeArticles());
}

class ListeArticles extends StatelessWidget {
  const ListeArticles({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Liste des Articles',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ArticleNavigator(),
    );
  }
}

class ArticleNavigator extends StatefulWidget {
  const ArticleNavigator({super.key});

  @override
  State<ArticleNavigator> createState() => _ArticleNavigatorState();
}

class _ArticleNavigatorState extends State<ArticleNavigator> {
  int _currentIndex = 0;
  
  // Liste des articles à afficher
  final List<Widget> _listeArticles = [
    const Article1(title: 'article 1'),
    const Article2(title: 'article 2'),
    const Article3(title: 'article 3'),
  ];

  // Fonction pour passer à l'article suivant
  void _nextArticle() {
    setState(() {
      _currentIndex = (_currentIndex + 1) % _listeArticles.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Visionneuse d\'Articles'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: _listeArticles[_currentIndex],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 20.0),
            child: ElevatedButton.icon(
              onPressed: _nextArticle,
              icon: const Icon(Icons.navigate_next),
              label: const Text('Article suivant'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
