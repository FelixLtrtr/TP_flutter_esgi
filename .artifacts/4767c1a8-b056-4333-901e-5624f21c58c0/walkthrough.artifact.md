# Animation de gravité en cascade sur la liste de courses

La liste de courses dispose désormais d'un effet d'entrée dynamique : les articles tombent du haut de l'écran avec une simulation physique de gravité, créant une cascade visuelle élégante.

## Modifications apportées

### [gravity_style.dart](file:///home/letertre/Bureau/ESGI/M1 AL/T3/Introduction%20%C3%A0%20Flutter/click_app/lib/liste_courses/widgets/gravity_style.dart)

- **Composant d'Animation** : Le widget a été transformé pour être utilisé comme un conteneur d'animation (`wrapper`).
- **Physique Réelle** : Utilisation de `GravitySimulation` de Flutter pour calculer une trajectoire de chute naturelle (accélération constante).
- **Positionnement Dynamique** : Les articles commencent à -500 pixels (hors écran) et tombent jusqu'à leur position finale (`offset 0`) via un `Transform.translate`.
- **Gestion du Délai** : Ajout d'une propriété `delay` pour permettre l'effet de cascade.

### [page_liste_courses.dart](file:///home/letertre/Bureau/ESGI/M1 AL/T3/Introduction%20%C3%A0%20Flutter/click_app/lib/liste_courses/pages/page_liste_courses.dart)

- **Refactorisation** : Les données des articles sont maintenant stockées dans une liste d'objets simple pour faciliter la génération des widgets.
- **Effet Cascade** : Chaque article reçoit un délai de `index * 100ms`, ce qui fait que le premier tombe immédiatement, le second 100ms plus tard, et ainsi de loin.
- **Optimisation** : Utilisation de `ValueKey` pour s'assurer que Flutter gère correctement l'état des animations lors du défilement.

```dart
// Exemple de l'effet dans la liste
CourseGravity(
  nomArticle: data['nom'],
  delay: Duration(milliseconds: index * 100), // L'astuce pour la cascade
  child: ...
)
```

## Vérification

1. Au chargement de la page, les articles ne sont pas visibles.
2. Ils apparaissent en tombant du haut de l'écran les uns après les autres.
3. L'animation est fluide et respecte les lois de la physique (accélération progressive).

> [!NOTE]
> La simulation de gravité donne un aspect plus "organique" qu'une simple animation linéaire ou courbe standard.
