# Enrichissement de la Liste de Courses

La liste de courses est désormais beaucoup plus visuelle avec l'ajout d'images pour chaque produit et une liste considérablement étendue.

## Changements effectués

### [article_course.dart](file:///home/letertre/Bureau/ESGI/M1 AL/T3/Introduction%20%C3%A0%20Flutter/click_app/lib/liste_courses/widgets/article_course.dart)
- **Support des images** : Le widget accepte maintenant une `imageUrl`.
- **Nouveau Design** : Ajout d'une vignette ronde à gauche de chaque article et d'un effet d'ombre pour un rendu plus moderne.

### [detail_article.dart](file:///home/letertre/Bureau/ESGI/M1 AL/T3/Introduction%20%C3%A0%20Flutter/click_app/lib/liste_courses/widgets/detail_article.dart)
- **Affichage grand format** : La photo de l'article est affichée en haut de la page de détail pour une meilleure visibilité.
- **Mise en page épurée** : Les informations sont présentées dans une carte centrale.

### [page_liste_courses.dart](file:///home/letertre/Bureau/ESGI/M1 AL/T3/Introduction%20%C3%A0%20Flutter/click_app/lib/liste_courses/pages/page_liste_courses.dart)
- **Extension de la liste** : 9 nouveaux articles ont été ajoutés (Parfum, Aspirateur, Chaussures, etc.).
- **Utilisation de ListView** : Pour gérer la longue liste d'articles de manière fluide, j'ai remplacé la `Column` par un `ListView.builder`.
- **Photos Unsplash** : Chaque article dispose d'une photo d'illustration haute qualité.

> [!TIP]
> Vous pouvez maintenant cliquer sur n'importe quel nouvel article (comme la Télévision ou le Casque audio) pour voir sa photo en grand dans la page de détail.

## Articles ajoutés
| Article | Prix |
| :--- | :--- |
| Parfum | 75.00 € |
| Aspirateur | 199.99 € |
| Chaussures | 89.90 € |
| Télévision | 499.00 € |
| ... et plus | |
