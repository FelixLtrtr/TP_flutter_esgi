import 'package:flutter/material.dart';

class ContenuPageProfil extends StatefulWidget {
  const ContenuPageProfil({super.key, required this.title});
  final String title;

  @override
  State<ContenuPageProfil> createState() => _ContenuPageProfilState();
}

class _ContenuPageProfilState extends State<ContenuPageProfil> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 1. Photo de profil avec Unsplash et loadingBuilder
              ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: Image.network(
                  "https://media.licdn.com/dms/image/v2/D4E03AQFidyurUDYCuA/profile-displayphoto-shrink_800_800/B4EZdADCjSH0Ag-/0/1749126229098?e=1786579200&v=beta&t=XsHFoZR7HZKuYYrjoFYoniRSMG85N-MfymwP36GAGm4",
                  width: 150,
                  height: 150,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;

                    return SizedBox(
                      width: 150,
                      height: 150,
                      child: Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                                  loadingProgress.expectedTotalBytes!
                              : null,
                          color: Colors.deepPurple,
                        ),
                      ),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.broken_image,
                    size: 80,
                    color: Colors.grey,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // 2. Informations textuelles
              const Text(
                "Félix LETERTRE",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const Text(
                "Développeur fullstack Java/Angular",
                style: TextStyle(
                  fontSize: 16,
                  fontStyle: FontStyle.italic,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 24),

              // 3. Rangée d'icônes
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Icon(Icons.favorite, size: 28, color: Colors.red),
                  Icon(Icons.star, size: 36, color: Colors.amber),
                  Icon(Icons.thumb_up, size: 44, color: Colors.blue),
                  Icon(Icons.emoji_emotions, size: 32, color: Colors.orange),
                ],
              ),

              const SizedBox(height: 32),

              // 4. Badge de statut
              const CircleAvatar(
                radius: 35,
                backgroundColor: Colors.deepPurple,
                child: Icon(
                  Icons.verified_user,
                  size: 40,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                "Membre vérifié",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.blueGrey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
