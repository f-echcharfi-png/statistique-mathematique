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
### 1.2 Issues et univers

Une fois l’expérience aléatoire définie, la première étape de sa modélisation consiste à répondre à une question simple : **quels sont les résultats susceptibles d’être observés ?** Cette question conduit aux notions d’**issue** et d’**univers**, qui constituent le point de départ de toute représentation probabiliste.

#### La notion d’issue

On appelle **issue** tout résultat possible d’une expérience aléatoire. Une issue est généralement notée par la lettre grecque $\omega$. Lorsqu’on lance une fois un dé à six faces, les nombres $1$, $2$, $3$, $4$, $5$ et $6$ constituent les différentes issues possibles. Si le dé retombe sur la face portant le numéro $4$, l’issue observée est alors :

$$
\omega = 4
$$

Une issue n’est pas nécessairement un nombre. Elle peut être une catégorie, un couple de valeurs, une suite de résultats ou toute autre description correspondant à l’observation retenue. Ainsi :
- dans le lancer d’une pièce, « pile » constitue une issue ;
- dans deux lancers successifs d’une pièce, $(P,F)$ constitue une issue ;
- dans une enquête sur l’activité professionnelle, « en emploi » peut constituer une issue ;
- dans la mesure de la durée de vie d’une lampe, une durée de $850$ heures constitue une issue.

Une seule issue complète se réalise au terme de l’expérience. Cette issue peut toutefois contenir plusieurs informations. Dans deux lancers successifs d’une pièce, par exemple, l’issue $(P,F)$ indique simultanément que le premier lancer a donné pile et que le second a donné face.

#### L’univers des résultats possibles

L’ensemble de toutes les issues possibles d’une expérience aléatoire est appelé **univers** ou **espace des résultats possibles**. Il est généralement noté par la lettre grecque majuscule $\Omega$. Chaque issue appartient donc à l’univers :

$$
\omega \in \Omega
$$

Dans le cas du lancer d’un dé à six faces, l’univers est :

$$
\Omega = \left\{ 1,2,3,4,5,6 \right\}
$$

Si l’issue observée est 4, on écrit :

$$
4 \in \Omega
$$

L’univers doit être **exhaustif** : il doit contenir toutes les issues susceptibles de se produire. Une liste qui omettrait un résultat possible ne pourrait pas constituer un univers correctement défini.

Les issues qui composent l’univers doivent également être distinguées sans ambiguïté. Si l’expérience consiste à relever la situation d’activité d’une personne, les catégories retenues doivent être définies de manière qu’une personne ne puisse pas être classée simultanément dans plusieurs catégories. On pourrait, par exemple, adopter l’univers :

$$
\Omega = \{\text{emploi},\ \text{chômage},\ \text{inactivité}\}
$$

Ces catégories doivent alors être définies selon des critères précis et mutuellement exclusifs.

La figure 1.1 illustre cette construction dans le cas du lancer d’un dé. L’expérience aléatoire consiste à lancer le dé, l’univers rassemble les six issues possibles et le résultat effectivement observé correspond à l’une de ces issues. Le tableau 1.1 montre que cette démarche s’applique aussi bien aux jeux de hasard qu’aux phénomènes économiques, démographiques ou techniques.

**Figure 1.1 — De l’expérience aléatoire à l’événement**

![Figure 1.1 — Le lancer d’un dé, l’univers Ω, l’événement A et l’issue observée.](figures/figure-1-1.png)

[Ouvrir la version interactive (fichier HTML)](figures/figure-1-1.html) · [Script R complet](figures/figure-1-1.R)

Si vous consultez ce document dans le dépôt GitHub sans GitHub Pages, téléchargez le fichier HTML et ouvrez-le dans votre navigateur. Il fonctionne sans connexion et sans installation de R.

<details>
<summary>Afficher le code R — construction du modèle probabiliste</summary>

```r
# Définir l'univers et les événements
omega <- 1:6
evenements <- list(
  pair = omega[omega %% 2 == 0],
  impair = omega[omega %% 2 != 0],
  sup4 = omega[omega > 4],
  six = omega[omega == 6],
  all = omega,
  none = integer(0)
)

# Exemple initial (comme dans la figure du manuel)
issue <- 4L
A <- evenements$pair
issue %in% omega  # TRUE
issue %in% A      # TRUE

# Simuler un lancer d'un dé équilibré
issue <- sample(omega, size = 1L)
issue %in% A      # TRUE ou FALSE
```

</details>

#### L’univers dépend de l’observation retenue

Un même phénomène peut être représenté par plusieurs univers. Le choix de l’univers dépend de ce que l’on décide d’observer et de la question à laquelle on souhaite répondre. Considérons deux lancers successifs d’une pièce. Si l’on enregistre le résultat de chaque lancer en tenant compte de leur ordre, l’univers est :

$$
\Omega = \left\{ (P,P),(P,F),(F,P),(F,F) \right\}
$$

Les issues $(P,F)$ et $(F,P)$ sont différentes, car elles ne décrivent pas la même succession de résultats.

Supposons maintenant que l’on s’intéresse uniquement au **nombre de fois où pile apparaît** au cours des deux lancers. Les résultats possibles sont alors $0$, $1$ et $2$, et l’on peut retenir l’univers :

$$
\Omega' = \left\{ 0,1,2 \right\}
$$

L’expérience physique est la même, mais l’information enregistrée est différente. Dans le premier modèle, une issue décrit la succession complète des deux lancers. Dans le second, elle indique seulement le nombre de piles obtenus.

Le choix de l’univers n’est donc pas une opération purement mécanique. Il constitue une décision de modélisation. Un univers trop détaillé peut alourdir inutilement l’analyse, tandis qu’un univers trop sommaire peut éliminer une information nécessaire à la résolution du problème.

Cette observation conduit également à une première mise en garde : le simple fait d’énumérer les issues d’un univers ne permet pas d’affirmer qu’elles ont toutes la même probabilité. Dans l’univers $\Omega' = \left\{ 0,1,2 \right\}$, les trois nombres de piles possibles ne sont pas nécessairement équiprobables. L’équiprobabilité est une hypothèse particulière qui devra être justifiée.

**Tableau 1.1 — Expériences aléatoires, issues et univers associés**

Une expérience aléatoire se décrit en précisant l’observation effectuée, une issue susceptible d’être obtenue et l’univers rassemblant toutes les issues possibles.

| Expérience aléatoire | Exemple d’issue | Univers associé |
|---|---|---|
| Lancer une fois un dé à six faces | $4$ | $\Omega=\{1,2,3,4,5,6\}$ |
| Lancer successivement deux fois une pièce | $(P,F)$ | $\Omega=\{(P,P),(P,F),(F,P),(F,F)\}$ |
| Observer le nombre de clients entrant dans un magasin au cours d’une heure | $12$ | $\Omega=\{0,1,2,\ldots\}$ |
| Mesurer la durée de vie d’une lampe | $850$ heures | $\Omega=[0,+\infty[$ |
| Sélectionner une personne et observer sa situation d’emploi | En emploi | $\Omega=\{\text{en emploi},\text{au chômage},\text{inactive}\}$ |

**Note.** P désigne « pile » et F désigne « face ». L’univers dépend de l’observation retenue.

#### Les différentes formes d’univers

La nature de l’univers dépend du nombre et du type des issues possibles. On distingue principalement trois situations.

**Un univers fini**. Un univers est **fini** lorsqu’il contient un nombre limité d’issues. Il peut alors s’écrire sous la forme :

$$
\Omega = \left\{ \omega_{1},\omega_{2},\ldots,\omega_{n} \right\}
$$

Le lancer d’un dé, le tirage d’une carte ou les deux lancers successifs d’une pièce conduisent à des univers finis.

**Un univers infini dénombrable**. Un univers est **infini dénombrable** lorsque ses issues peuvent être rangées dans une suite. Si l’on observe le nombre de clients entrant dans un magasin au cours d’une heure, l’univers peut être représenté par :

$$
\Omega = \left\{ 0,1,2,3,\ldots \right\}
$$

Le nombre d’issues est infini, mais chacune d’elles correspond à un entier pouvant être identifié séparément.

**Un univers continu**. Un univers est dit **continu** lorsque les issues possibles parcourent un intervalle de valeurs. Si l’on mesure la durée de vie d’une lampe, exprimée en heures, l’univers peut être représenté par :

$$
\Omega = \left\lbrack 0, + \infty \right\lbrack
$$

Entre deux durées distinctes, il est toujours possible d’en envisager une autre. Un tel univers ne peut donc pas être énuméré de la même manière qu’un univers fini ou dénombrable.

Cette distinction entre univers fini, dénombrable et continu jouera un rôle important dans la construction des modèles probabilistes. Les méthodes de calcul adaptées aux univers discrets ne peuvent pas toujours être transposées directement aux univers continus.

#### Issue et événement élémentaire

Il convient enfin de distinguer rigoureusement une issue de l’événement qui affirme que cette issue s’est produite. Une issue $\omega$ est un **élément** de l’univers, tandis qu’un événement est un **ensemble d’issues**. Dans le lancer d’un dé, 4 est une issue, $4 \in \Omega$. L’événement « obtenir $4$ » est, quant à lui, représenté par l’ensemble ne contenant que cette issue :

$$
\left\{ 4 \right\} \subseteq \Omega
$$

Un événement constitué d’une seule issue est appelé **événement élémentaire**. Ainsi, il faut distinguer $\omega = 4$ de $\left\{ \omega \right\} = \left\{ 4 \right\}$. Cette distinction peut sembler formelle dans les exemples les plus simples, mais elle devient indispensable dès qu’un événement rassemble plusieurs issues. La notion générale d’événement et les opérations permettant de combiner les événements sont étudiées dans la sous-section suivante.

---

[← Introduction générale](01-introduction.md) | [Retour au sommaire du chapitre](README.md)
