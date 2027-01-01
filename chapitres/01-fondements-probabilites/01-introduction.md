# Chapitre 1 — Fondements du calcul des probabilités

## Introduction générale

### Du déterminisme à l’incertitude

Une grande partie des sciences cherche à décrire les phénomènes observés, à en comprendre les mécanismes et, lorsque cela est possible, à prévoir leur évolution. Certains phénomènes peuvent être représentés par des lois déterministes : lorsque les conditions initiales sont connues, leur résultat est théoriquement fixé. D’autres, en revanche, présentent une variabilité telle qu’il est impossible de prévoir avec certitude l’issue d’une observation particulière.

Le résultat d’un lancer de dé, le nombre de clients qui se présenteront dans un magasin au cours d’une journée, la durée de vie d’un composant électronique ou encore le rendement futur d’un investissement ne peuvent généralement pas être déterminés à l’avance avec exactitude. Pourtant, cette incertitude ne signifie pas que toute analyse est impossible. Même lorsque les résultats individuels sont imprévisibles, des régularités peuvent apparaître lorsqu’un phénomène est observé ou répété un grand nombre de fois.

C’est précisément à l’étude mathématique de ces situations incertaines que s’intéresse la théorie des probabilités.

### Pourquoi quantifier le hasard

Dans le langage courant, les mots *hasard*, *chance*, *risque* ou *incertitude* sont souvent employés de manière intuitive. La théorie des probabilités leur donne un contenu mathématique précis. Elle permet d’identifier les résultats possibles d’une expérience, de représenter les événements qui peuvent se produire et d’attribuer à chacun d’eux un nombre exprimant son degré de possibilité.

Ce nombre, appelé **probabilité**, est compris entre 0 et 1. Une probabilité proche de 0 caractérise un événement peu probable, tandis qu’une probabilité proche de 1 caractérise un événement très probable. Les valeurs extrêmes 0 et 1 correspondent respectivement, dans les modèles discrets élémentaires, à l’impossibilité et à la certitude. Cette interprétation devra toutefois être nuancée lorsque nous étudierons les modèles continus.

La théorie des probabilités ne supprime donc pas l’incertitude. Elle fournit plutôt un langage et des méthodes permettant de la mesurer, de la comparer et d’en tirer des conclusions rationnelles.

### Quelques domaines d’application

Les probabilités interviennent dans de très nombreux domaines. En médecine, elles contribuent à l’évaluation de l’efficacité d’un traitement et à l’interprétation des résultats d’un test diagnostique. Dans l’industrie, elles permettent d’étudier la fiabilité des équipements et de contrôler la qualité de la production. En économie et en finance, elles servent à modéliser les risques et les fluctuations des marchés. Elles sont également présentes en démographie, en météorologie, en biologie, en informatique, en assurance et dans les sciences sociales.

Dans chacune de ces situations, le problème fondamental est semblable : plusieurs résultats sont possibles, mais on ignore lequel sera effectivement observé. La théorie des probabilités permet alors de construire un modèle simplifié du phénomène et d’évaluer la vraisemblance des différents événements susceptibles de se produire.

### Probabilité classique, fréquentiste et bayésienne

La notion de probabilité peut être abordée de plusieurs manières complémentaires.

Dans les situations où les résultats possibles sont en nombre fini et considérés comme équiprobables, la **définition classique**, souvent associée à Laplace, consiste à comparer le nombre de cas favorables au nombre total de cas possibles. Cette approche convient notamment à de nombreux jeux de hasard, mais elle suppose que l’équiprobabilité soit justifiée.

L’**interprétation fréquentiste** relie la probabilité à la fréquence d’apparition d’un événement au cours d’un grand nombre de répétitions effectuées dans des conditions comparables. La probabilité est alors envisagée comme la valeur autour de laquelle la fréquence observée tend à se stabiliser.

L’**approche bayésienne** considère plutôt la probabilité comme une mesure du degré de crédibilité accordé à une proposition compte tenu des informations disponibles. Cette probabilité peut être révisée lorsque de nouvelles données sont obtenues.

Ces différentes conceptions ne doivent pas être confondues avec la définition mathématique générale de la probabilité. Celle-ci repose sur un système d’axiomes qui fixe les règles auxquelles toute probabilité doit satisfaire, quelle que soit l’interprétation adoptée.

### Objet et organisation du chapitre

Ce chapitre a pour objectif d’introduire les notions fondamentales sur lesquelles reposera la suite de l’ouvrage. Nous commencerons par définir les expériences aléatoires, les issues, les univers et les événements. Les opérations ensemblistes permettront ensuite de traduire rigoureusement des expressions telles que « l’un ou l’autre événement », « les deux événements » ou « aucun des deux ».

Nous étudierons ensuite le calcul des probabilités dans les univers finis équiprobables. Cette démarche conduira naturellement aux principales méthodes de dénombrement : principes additif et multiplicatif, arrangements, permutations et combinaisons.

La définition axiomatique de la probabilité sera alors présentée. Nous en déduirons les règles fondamentales du calcul probabiliste, notamment celles relatives au complémentaire, à la réunion et à la différence de deux événements. Enfin, nous introduirons les premiers modèles probabilistes discrets et continus, tout en mettant en évidence les différences essentielles entre ces deux cadres.

L’ensemble de ces notions préparera l’étude de la probabilité conditionnelle, de l’indépendance et des variables aléatoires, qui constituent les étapes suivantes de la construction de la théorie.

---

[← Objectifs du chapitre](00-objectifs.md) | [Retour au sommaire du chapitre](README.md)
