# Réorganisation de la Page Profil et Test Unsplash

Le fichier `contenu_page_profil.dart` a été intégralement réécrit pour corriger les erreurs de structure et tester efficacement le `loadingBuilder`.

## Changements effectués

### [contenu_page_profil.dart](file:///home/letertre/Bureau/ESGI/M1 AL/T3/Introduction%20%C3%A0%20Flutter/click_app/lib/page/contenu_page_profil.dart)

- **Correction de la Structure** : Rétablissement de la hiérarchie correcte des widgets `Column` et `Scaffold`. Les erreurs de crochets orphelins ont été supprimées.
- **Image Haute Définition** : Utilisation d'une image Unsplash de 2000px de large. Sa taille importante garantit un temps de téléchargement visible, ce qui permet au `CircularProgressIndicator` de s'afficher.
- **loadingBuilder Optimisé** : L'indicateur de progression utilise désormais `loadingProgress.expectedTotalBytes` pour afficher une barre de progression réelle (ou indéterminée si la taille est inconnue).
- **Stylisation et Nettoyage** :
    - Ajout de `const` pour améliorer les performances.
    - Utilisation de `Theme.of(context).colorScheme.inversePrimary` pour l'AppBar.
    - Espacements harmonisés avec `SizedBox`.

> [!TIP]
> Si l'image se charge toujours trop vite, vous pouvez changer le paramètre `w=2000` dans l'URL par `w=5000` (attention à la consommation de données).

## Résultat attendu

1. Au lancement, un cercle de chargement violet apparaît au centre de l'emplacement de l'image.
2. La progression se remplit au fur et à mesure du téléchargement.
3. L'image finale apparaît avec des bords arrondis (cercle).
