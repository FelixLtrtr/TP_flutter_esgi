# Ajout de photos et de nouveaux articles à la liste de courses

L'objectif est d'enrichir la liste de courses en ajoutant des images pour chaque article et en complétant la liste avec les nouveaux produits demandés.

## Changements proposés

### [Widget] ArticleCourse
#### [MODIFY] [article_course.dart](file:///home/letertre/Bureau/ESGI/M1 AL/T3/Introduction%20%C3%A0%20Flutter/click_app/lib/liste_courses/widgets/article_course.dart)
- Ajouter un champ `imageUrl` à la classe `ArticleCourse`.
- Modifier le `Row` pour inclure un widget `Image.network` affichant la photo de l'article.
- Passer l'`imageUrl` au widget `DetailArticle` lors de la navigation.

### [Widget] DetailArticle
#### [MODIFY] [detail_article.dart](file:///home/letertre/Bureau/ESGI/M1 AL/T3/Introduction%20%C3%A0%20Flutter/click_app/lib/liste_courses/widgets/detail_article.dart)
- Ajouter un champ `imageUrl` à la classe `DetailArticle`.
- Afficher l'image dans la vue de détail pour une meilleure présentation.

### [Page] PageListeCourses
#### [MODIFY] [page_liste_courses.dart](file:///home/letertre/Bureau/ESGI/M1 AL/T3/Introduction%20%C3%A0%20Flutter/click_app/lib/liste_courses/pages/page_liste_courses.dart)
- Mettre à jour les articles existants avec des URLs d'images.
- Ajouter les nouveaux articles demandés :
    - Parfum
    - Aspirateur
    - Beurre
    - Oeufs
    - Liquide vaisselle
    - Chaussures
    - T-shirts
    - Télévision
    - Casque audio
- Mettre à jour `_listeDeCourses` pour inclure tous ces nouveaux articles.

## Plan de vérification

### Manuel
- Lancer l'application et vérifier que chaque article de la liste possède une icône/image.
- Cliquer sur un article pour vérifier que l'image s'affiche également dans la page de détail.
- Faire défiler la liste pour s'assurer que tous les nouveaux articles sont présents.
