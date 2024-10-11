# Symsuite

## Auteurs

- Gabin Dudillieu
- Michel Lin

## Description

Le sujet du projet consiste en l'implémentation d'un jeu en OCaml déjà existant nommé "[Best Fiends](https://bestfiends.com/)", qui est un jeu de puzzle de type "tile-matching".

Voici une image d'un niveau du jeu:
![image](./resources/readme/game.jpg){width=200px}

Le gameplay de "Best Fiends" possède des éléments de stratégie et de progression de personnages. Voici un résumé détaillé de son gameplay :

### Mécanique de jeu :
Le cœur du jeu repose sur une grille de tuiles colorées. Pour attaquer les ennemis, le joueur dois faire correspondre trois tuiles ou plus de la même couleur. Chaque correspondance déclenche une attaque des alliés, contre les ennemis. Plus la chaîne de tuiles que tu connectes est longue, plus les attaques sont puissantes.
Les tuiles peuvent etre de plusieurs nature différentes.
 * tuiles de couleurs
 * des boosters 
 * des obstacles
 * bombes etc ..

![image](./resources/readme/gameplay.jpg){width=200px}

### Les Alliés :
Chaque allié est associé à une couleur spécifique de tuile (rouge, vert, bleu, jaune, etc.). Lorsque le joueur fait correspondre des tuiles de la même couleur qu'un allié, c'est lui qui attaque les ennemis. Ils ont des capacités uniques, par exemple :

![image](./resources/readme/allies.png){width=400px}

Brute : attaque les ennemis et provoque des dégâts supplémentaires.
Multiple : peut tirer des projectiles qui touchent plusieurs ennemis à la fois.
Au fur et à mesure que celui-ci progresse dans le jeu, le joueur débloque de nouveaux alliés que celui-ci peut ajouter à ton équipe. Chaque allié peut aussi évoluer et devenir plus fort en augmentant de niveau, ce qui améliore ses capacités.

### Les Ennemis :
Ils sont les antagonistes dans chaque niveau. Ils occupent généralement une position en haut de l’écran. Leur barre de vie diminue à mesure que le joueur réussis des correspondances de tuiles et attaque avec les alliés. Certains ennemis sont protégés par des boucliers ou possèdent des résistances, ajoutant un défi supplémentaire. Les niveaux deviennent plus complexes au fur et à mesure de la progression.

![image](./resources/readme/ennemy.png){width=200px}

### Objectifs des Niveaux :
Les niveaux ont des objectifs spécifiques, tels que :

Vaincre un certain nombre d'ennemis.
Collecter des ressources (comme des fleurs ou des diamants) en les faisant correspondre avec les tuiles de la grille.
Détruire des blocs ou des obstacles qui empêchent les tuiles de tomber correctement.
Et encore d'autres.
Ces objectifs varient d’un niveau à l’autre, ce qui rend chaque niveau unique en termes de stratégie.

![image](./resources/readme/goals.png){width=200px}

### Boosters et Capacités Spéciales :
Au fil du jeu, le joueur débloque des boosters qui peuvent aider à surmonter des niveaux difficiles. Par exemple :

![image](./resources/readme/bonus.png){width=200px}

Des bombes qui explosent et détruisent de grandes sections de la grille.
Des rayons laser qui touchent les ennemis à distance.
Des bonus de combo qui se déclenchent lorsque celui-ci matche un grand nombre de tuiles en une seule fois.
Ces boosters peuvent être activés en créant de longues chaînes ou via des objets spécifiques à certains niveaux.

![image](./resources/readme/bonus_gameplay.png){width=200px}

### Évolution des alliés :
Un aspect central du jeu est la progression et l’évolution des alliés. Ceux-ci peuvent augmenter de niveau, ce qui :

Augmente leur puissance d'attaque.
Améliore leurs capacités spéciales.

![image](./resources/readme/allies_upgrade.png){width=200px}

### Système de Progression :
Cartes du Jeu: Chaque niveau devient de plus en plus complexe.

Boss : À la fin de chaque section du jeu, le joueur affronte un boss, un ennemi plus puissant avec une barre de vie plus élevée et des attaques spéciales.

![image](./resources/readme/map.png){width=200px}

### Aide aux joueurs  : 
Le jeu propose des aides au joueurs sous différentes formes :
* Plus long chemin automatique
* Indication de mouvement possible après un certains temps d'inactivité
* Une IA qui joue seul un niveau  

![exemple d'aide: recherche du plus long chemin](./resources/readme/demo_longest_path.mov){width=200px}
### Stratégie et Planification :
Même si le jeu suit une mécanique simple, il exige de la planification. Pour réussir les niveaux, le joueur dois souvent faire attention à l’ordre des correspondances de tuiles pour maximiser les dégâts contre les ennemis ou libérer des blocs qui obstruent la grille.

En résumé, le jeu combine le gameplay des puzzles tile-matching avec des éléments de progression de personnages et une stratégie simple mais pas évidente.

## Problème du projet

Le problème principal est l'implémentation d'un jeu tout d'abord en OCaml, avec une interface graphique mêlant le gameplay tiles-matching et la progression avec les niveaux et les alliés. Le jeu se jouera à la souris.

## Objectifs

- Implémenter toutes les règles de bases du jeu, c'est-à-dire les alliés, les bonus, les différents types de cases, ...
- Avoir une interface graphique dynamique.
- Avoir un système de progression efficace avec l'augmentation des niveaux des alliés ainsi que ceux des niveaux.
- Avoir un système de sauvegarde.
- Avoir un système d'aide au joueur qui aide à trouver une solution possible (pas forcement optimal) pour faire des dégâts à l'ennemi.
- Implémenter un systeme d'aide avancé, qui donnerait une solution optimal selon un plateau donné à l'aide d'algorithmie de graphe (plus long chemin, problème du  voyageur,...).

## Testabilité

- Avoir une CI.
- Implémenter des tests unitaires, avec Alcotest et QCheck.

## Originalité du projet

Le système de progression couplé avec le gameplay type puzzle, mêlant algorithmique des graphes et gestionnement, en fait pour nous, une implémentation original d'un jeu, surtout dans un langage fonctionnel comme OCaml, qui n'est pas destiné à la programmation orientée objet, qui celui-ci est majoritairement utilisé dans la programmation de jeu avec interface graphique.

De plus, il n'existe pas d'API en OCaml implémentant ce jeu ou certaines parties de gameplay, ce qui en fait pour nous un jeu original à implémenter.

## Calendrier
###### (Les dates sont là pour donner un odre d'idée et peuvent varier)

- Modélisation du jeu : plateau du jeu, des types de cases, des bonus, des alliés et des ennemis. (3 semaines - 1 mois)
[08 novembre - 29 novembre]

- Début de l'interface graphique de la grille et la liaison avec le modèle (1 mois - 1 mois et demi)[29 novembre - ? décembre]

- pause examen [ ? decembre - ? janvier]

- Implémentation du système de niveau (carte, augmentation de difficulté, niveaux qui changent au fur à mesure, ennemis et alliés qui augmente de niveau)+ graphisme (3 semaines - 1 mois)[ ? janvier - 21 février]

- Implémentation aide simple et optimal au joueur (2 semaines).
[22 février - 10 mars]

- Implémentation du graphique de l'aide au joueur(1-2 semaines)
[11 mars - 21 mars]

- Implémentation de la sauvegarde(1-2 semaines)
[22 mars - 4 avril]

- Implémentation de la gestion des alliés, avec un système d'argent à dépenser qui est récupéré à chaque niveau + graphisme (1 mois).
[4 avril - 9 mai]

- Implémentation d'eventuelles extensions (méchanisme de jeu différents ,un IA jouant seul un niveau , ...). (?)

## Mention

- Izaura Servanton pour le nom
