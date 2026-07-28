# Réarrangement et intégration d'Unsplash dans ContenuPageProfil

Ce plan vise à corriger les erreurs de syntaxe dans `contenu_page_profil.dart`, à réorganiser le code pour une meilleure lisibilité, et à intégrer une image haute résolution d'Unsplash pour tester le `loadingBuilder`.

## Changements proposés

### [Widget] ContenuPageProfil

#### [MODIFY] [contenu_page_profil.dart](file:///home/letertre/Bureau/ESGI/M1 AL/T3/Introduction%20%C3%A0%20Flutter/click_app/lib/page/contenu_page_profil.dart)

- **Correction de la syntaxe** : Le fichier actuel présente des crochets mal placés dans la liste des `children` de la `Column`.
- **Intégration d'Unsplash** : Utilisation d'une URL Unsplash (`https://images.unsplash.com/photo-...`) avec des paramètres de taille élevée pour forcer un temps de téléchargement et ainsi voir le `CircularProgressIndicator`.
- **Réorganisation** : Séparation logique des sections (Photo, Infos, Icônes, Badge de vérification) avec des commentaires clairs.
- **Stylisation** : Utilisation de constantes `const` là où c'est possible pour optimiser les performances.

## Détails de l'URL Unsplash pour le test

J'utiliserai l'URL suivante qui pointe vers une image de nature haute résolution :
`https://images.unsplash.com/photo-1470071459604-3b5ec3a7fe05?q=80&w=2000`

## Plan de vérification

### Vérification Manuelle
- Vérifier que le code compile sans erreur.
- Observer le `CircularProgressIndicator` lors du premier chargement de l'image.
- Vérifier que l'image s'affiche bien dans un cercle parfait.
