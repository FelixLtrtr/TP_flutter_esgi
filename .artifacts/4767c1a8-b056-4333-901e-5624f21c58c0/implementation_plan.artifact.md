# Implémentation de l'effet de gravité sur la liste de courses

L'objectif est de faire "tomber" les articles de la liste de courses depuis le haut de l'écran vers leur position finale lorsqu'ils apparaissent, en utilisant une simulation physique de gravité.

## Changements proposés

### [Widget] CourseGravity
#### [MODIFY] [gravity_style.dart](file:///home/letertre/Bureau/ESGI/M1 AL/T3/Introduction%20%C3%A0%20Flutter/click_app/lib/liste_courses/widgets/gravity_style.dart)
- Supprimer le `Scaffold` et la `Stack` qui empêchent le widget d'être utilisé correctement dans une liste.
- Ajouter un paramètre `delay` pour décaler l'entrée de chaque article.
- Utiliser `Transform.translate` pour animer la position verticale.
- Lancer l'animation automatiquement après le délai spécifié dans `initState`.
- Utiliser `GravitySimulation` pour calculer la trajectoire de "chute".

### [Page] PageListeCourses
#### [MODIFY] [page_liste_courses.dart](file:///home/letertre/Bureau/ESGI/M1 AL/T3/Introduction%20%C3%A0%20Flutter/click_app/lib/liste_courses/pages/page_liste_courses.dart)
- Modifier la création de la liste pour passer un délai croissant basé sur l'index de l'article (ex: `index * 100ms`).
- S'assurer que les articles sont bien rendus via le widget `CourseGravity`.

## Détails de l'animation
- Chaque article commencera à une position `Y` négative (hors écran ou au-dessus de sa position cible).
- La simulation de gravité l'amènera à sa position finale (`offset: 0`).
- L'effet sera déclenché séquentiellement pour créer une cascade visuelle.

## Plan de vérification
### Manuel
- Ouvrir la liste de courses.
- Observer les articles tomber un par un depuis le haut vers leur place dans la liste.
