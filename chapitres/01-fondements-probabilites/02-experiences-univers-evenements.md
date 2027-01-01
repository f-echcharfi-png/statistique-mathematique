# Chapitre 1 — Fondements du calcul des probabilités

## 1. Expériences aléatoires, univers et événements

Avant de calculer une probabilité, il faut commencer par représenter précisément la situation étudiée. Toute analyse probabiliste repose en effet sur une expérience dont le résultat ne peut être connu avec certitude avant sa réalisation, bien que l’on puisse généralement en décrire les différents résultats possibles. Une telle expérience est appelée **expérience aléatoire**.

La construction d’un modèle probabiliste exige alors d’identifier l’ensemble de toutes les issues possibles, appelé **univers**, puis de décrire les **événements** auxquels on s’intéresse. Un événement peut correspondre à une seule issue ou réunir plusieurs issues présentant une caractéristique commune. Ainsi, dans le lancer d’un dé, « obtenir 4 » et « obtenir un nombre pair » constituent deux événements de nature différente, mais tous deux définis à partir du même univers.

Cette section introduit le vocabulaire et les notations indispensables à cette représentation. Elle montre également comment les opérations ensemblistes permettent de traduire rigoureusement des expressions courantes telles que « $A$ et $B$ », « $A$ ou $B$ », « $A$, mais pas $B$ » ou « aucun des deux événements ». Cette première formalisation constitue le langage de base sur lequel reposera l’ensemble du calcul des probabilités.
### 1.1 La notion d’expérience aléatoire

Certaines expériences conduisent à un résultat parfaitement prévisible. Si l’on dépose une somme donnée sur un compte rémunéré à un taux fixé, le montant obtenu au terme d’une année peut être calculé avec certitude. De même, lorsque toutes les données d’un problème mécanique sont connues, les lois de la physique permettent, au moins en principe, d’en déterminer le résultat. On parle alors d’un **phénomène déterministe**.

D’autres expériences présentent une situation différente. Avant de lancer un dé, nous savons que celui-ci retombera sur l’une de ses six faces, mais nous ne pouvons pas prévoir avec certitude laquelle apparaîtra. De même, une entreprise peut connaître les différents niveaux possibles de la demande pour son produit sans être capable de déterminer exactement le nombre de clients qui se présenteront le lendemain. Le résultat demeure incertain, même lorsque l’expérience et ses conditions sont clairement définies.

> [!NOTE]
> **Définition 1.1 — Expérience aléatoire**
>
> On appelle **expérience aléatoire** toute opération, observation ou épreuve dont le résultat ne peut pas être prévu avec certitude avant sa réalisation, alors même que les différents résultats possibles peuvent être décrits.

Une expérience aléatoire possède ainsi trois caractéristiques essentielles :

- ses conditions de réalisation sont suffisamment précisées ;
- les résultats susceptibles de se produire peuvent être identifiés avant sa réalisation ;
- le résultat effectivement obtenu demeure incertain.

Le lancer d’une pièce de monnaie constitue un exemple élémentaire. Nous savons que le résultat sera « pile » ou « face », mais nous ignorons lequel de ces deux résultats sera observé lors d’un lancer particulier. Le caractère aléatoire ne provient donc pas d’une ignorance totale : les possibilités sont connues, mais la possibilité qui se réalisera ne l’est pas.

D’autres exemples peuvent être envisagés :

- lancer un dé et observer le numéro obtenu ;
- tirer une carte d’un jeu et relever sa couleur ;
- observer le nombre de clients entrant dans un magasin au cours d’une heure ;
- mesurer la durée de vie d’un équipement électronique ;
- sélectionner un ménage dans une enquête et observer son niveau de revenu ;
- relever le rendement d’un actif financier au cours de la prochaine période.

Ces expériences sont très différentes par leur nature, mais elles présentent toutes la même structure : plusieurs résultats sont possibles et l’un d’entre eux seulement sera observé à l’issue de l’expérience.

#### Une incertitude individuelle et des régularités collectives

Le résultat d’une réalisation particulière peut être imprévisible sans que le phénomène soit dépourvu de toute régularité. Considérons, par exemple, une pièce équilibrée. Il est impossible d’annoncer avec certitude le résultat du prochain lancer. En revanche, si la pièce est lancée un très grand nombre de fois, la proportion de « pile » tend généralement à se rapprocher d’une valeur stable.

Cette opposition entre l’incertitude du résultat individuel et la régularité observée sur un grand nombre de répétitions constitue l’une des idées fondamentales de la théorie des probabilités. Celle-ci ne cherche pas nécessairement à prévoir le résultat exact de chaque expérience. Elle vise plutôt à décrire la manière dont les différents résultats peuvent se produire et à mesurer leur degré de vraisemblance.

La répétition n’a pas toujours besoin d’être effectivement réalisée. Certaines expériences peuvent être répétées dans des conditions comparables, comme le lancer d’un dé ou le contrôle d’articles produits par une usine. D’autres ne sont observées qu’une seule fois, mais peuvent être replacées dans un ensemble de situations comparables. C’est le cas, par exemple, du rendement futur d’un investissement ou du résultat d’une élection. La théorie des probabilités permet également de modéliser ce type d’incertitude.

#### Expérience aléatoire et équiprobabilité

Il importe de ne pas confondre le caractère aléatoire d’une expérience avec l’équiprobabilité de ses résultats. Une expérience est aléatoire dès lors que son résultat ne peut pas être connu avec certitude à l’avance. Cela ne signifie nullement que tous les résultats possibles ont la même chance de se produire.

Une pièce truquée reste ainsi le support d’une expérience aléatoire, même si « pile » apparaît plus souvent que « face ». De même, la durée de vie d’une machine est aléatoire, bien que certaines durées soient beaucoup plus plausibles que d’autres. L’équiprobabilité constitue donc une hypothèse particulière, qui devra être justifiée avant d’être utilisée dans le calcul des probabilités.

Enfin, le caractère aléatoire d’une expérience dépend en partie de l’information disponible et du niveau de description retenu. Le mouvement d’une pièce lancée obéit à des lois physiques, mais les conditions initiales sont trop complexes pour que son résultat soit prédit dans la pratique. Il est alors pertinent de le représenter par un modèle probabiliste. L’objectif n’est pas de trancher la question philosophique de l’existence du hasard, mais de disposer d’un cadre mathématique adapté à l’étude des phénomènes incertains.

Pour construire ce cadre, il faut maintenant préciser quels sont les résultats possibles d’une expérience et les rassembler dans un ensemble clairement défini. Cela nous conduit aux notions d’issue et d’univers, qui font l’objet de la sous-section suivante.

---

[← Introduction générale](01-introduction.md) | [Retour au sommaire du chapitre](README.md)
