# Symsuite

## Authors

- Gabin Dudillieu
- Michel Lin

## Development environment setup

Install [Opam](https://opam.ocaml.org/doc/Install.html), the OCaml
package manager, on your system.

For convenience, we setup a [local](https://opam.ocaml.org/blog/opam-local-switches/) Opam distribution, using the following commands:

```
$ opam init
$ opam switch create . --deps-only --with-doc --with-test
$ eval $(opam env)
```

Configure your favorite text editor, see the [Real World OCaml setup](http://dev.realworldocaml.org/install.html#editor-setup).

You will want to have a working, integrated type-checker in your
editor, as well as type-directed completion. Your favorite text editor
being Emacs, this leads to:

```
$ opam install user-setup tuareg ocamlformat merlin
$ opam user-setup install
```

Make sure that your text editor applies
[OCamlformat](https://ocaml.org/p/ocamlformat/0.22.4/doc/editor_setup.html#editor-setup)
each time a file is modified, this helps settle styling war and avoids
line-noisy patches down the line.

In Emacs, this amounts to adding the following lines to your `.emacs`
configuration file:
## Development environment setup

Install [Opam](https://opam.ocaml.org/doc/Install.html), the OCaml
package manager, on your system.

For convenience, we setup a [local](https://opam.ocaml.org/blog/opam-local-switches/) Opam distribution, using the following commands:

```
$ opam init
$ opam switch create . --deps-only --with-doc --with-test
$ eval $(opam env)
```

Configure your favorite text editor, see the [Real World OCaml setup](http://dev.realworldocaml.org/install.html#editor-setup).

You will want to have a working, integrated type-checker in your
editor, as well as type-directed completion. Your favorite text editor
being Emacs, this leads to:

```
$ opam install user-setup tuareg ocamlformat merlin
$ opam user-setup install
```

Make sure that your text editor applies
[OCamlformat](https://ocaml.org/p/ocamlformat/0.22.4/doc/editor_setup.html#editor-setup)
each time a file is modified, this helps settle styling war and avoids
line-noisy patches down the line.

In Emacs, this amounts to adding the following lines to your `.emacs`
configuration file:

```elisp
(require 'ocamlformat)

(add-hook 'tuareg-mode-hook (lambda ()
  (define-key tuareg-mode-map (kbd "C-M-<tab>") #'ocamlformat)
  (add-hook 'before-save-hook #'ocamlformat-before-save)))
```

If need be, you can invoke Dune to re-format the whole codebase:

```
$ dune fmt
```

## Building mille_bornes

To build the project, type:

```
$ dune build
```

For continuous build, use

```
$ dune build --watch
```

instead.

## Running mille_bornes

To run the project, type:

```
$ dune exec mille_bornes
```

## Running the tests

To execute all the tests, type:

```
$ dune runtest
```

This can be combined with continuous build & test, using

```
$ dune runtest --watch
```

## Documentation

The internal project documentation can be compiled to HTML through

```
$ dune build @doc-private
```

The resulting document is available with

```
$ open _build/default/_doc/_html/mille_bornes@*/Mille_bornes/index.html
```

```elisp
(require 'ocamlformat)

(add-hook 'tuareg-mode-hook (lambda ()
  (define-key tuareg-mode-map (kbd "C-M-<tab>") #'ocamlformat)
  (add-hook 'before-save-hook #'ocamlformat-before-save)))
```

If need be, you can invoke Dune to re-format the whole codebase:

```
$ dune fmt
```

## Building Symsuite

To build the project, type:

```
$ dune build
```

For continuous build, use

```
$ dune build --watch
```

instead.

## Running Symsuite

To run the project model, type:

```
$ dune exec symsuite
```

To run the project ui, type:

```
$ dune exec ui
```

## Running the tests

To execute all the tests, type:

```
$ dune runtest
```

This can be combined with continuous build & test, using

```
$ dune runtest --watch
```

## Documentation

The internal project documentation can be compiled to HTML through

```
$ dune build @doc-private
```

The resulting document is available with

```
$ open _build/default/_doc/_html/mille_bornes@*/Mille_bornes/index.html
```

## Description

The subject of the project is the implementation of an existing OCaml game called “[Best Fiends](https://bestfiends.com/)”, which is a tile-matching puzzle game.

Here's an image of one of the game's levels:
![image](./resources/readme/game.jpg){width=200px}

The gameplay of “Best Fiends” has elements of strategy and character progression. Here's a detailed summary of its gameplay:

### Game mechanics:
The heart of the game is based on a grid of colored tiles. To attack enemies, the player must match three or more tiles of the same color. Each match triggers an attack by allies, against enemies. The longer the chain of tiles you connect, the more powerful the attacks.
Tiles can be of several different types.
 * colored tiles
 * boosters 
 * obstacles
 * bombs etc...

![image](./resources/readme/gameplay.jpg){width=200px}

### Allies:
Each ally is associated with a specific color tile (red, green, blue, yellow, etc.). When the player matches tiles of the same color as an ally, the ally attacks the enemy. They have unique abilities, for example:

![image](./resources/readme/allies.png){width=400px}

Brute: attacks enemies, causing extra damage.
Multiple: can fire projectiles that hit several enemies at once.
As the player progresses through the game, they unlock new allies to add to their team. Each ally can also evolve and become stronger as they level up, enhancing their abilities.

### Enemies:
These are the antagonists in each level. They generally occupy a position at the top of the screen. Their life bar decreases as the player successfully matches tiles and attacks with allies. Some enemies are protected by shields or possess resistances, adding an extra challenge. Levels become more complex as you progress.

![image](./resources/readme/ennemy.png){width=200px}

### Level objectives:
Levels have specific objectives, such as:

Defeat a certain number of enemies.
Collect resources (such as flowers or diamonds) by matching them with tiles on the grid.
Destroy blocks or obstacles that prevent tiles from falling correctly.
And more.
These objectives vary from level to level, making each level unique in terms of strategy.

![image](./resources/readme/goals.png){width=200px}

### Boosters and Special Abilities:
As the game progresses, the player unlocks boosters that can help overcome difficult levels. For example:

![image](./resources/readme/bonus.png){width=200px}

Bombs that explode and destroy large sections of the grid.
Laser beams that hit enemies from a distance.
Combo boosts that are triggered when the player matches a large number of tiles at once.
These boosters can be activated by creating long chains, or via items specific to certain levels.

![image](./resources/readme/bonus_gameplay.png){width=200px}

### Ally evolution:
A central aspect of the game is the progression and evolution of allies. Allies can increase in level, which :

Increase their attack power.
Improves their special abilities.

![image](./resources/readme/allies_upgrade.png){width=200px}

### Progression System :
Game maps: Each level becomes increasingly complex.

Boss: At the end of each section of the game, the player faces a boss, a more powerful enemy with a higher life bar and special attacks.

![image](./resources/readme/map.png){width=200px}

### Player help: 
The game offers a variety of player aids:
* Automatic longest path
* Movement indication after a certain amount of inactivity
* An AI that plays a level alone  

![example of help: finding the longest path](./resources/readme/demo_longest_path.mov){width=200px}
### Strategy and Planning:
Although the game follows simple mechanics, it does require some planning. To successfully complete levels, the player must often pay attention to the order of tile matches to maximize damage against enemies or free blocks that obstruct the grid.

In short, the game combines tile-matching puzzle gameplay with elements of character progression and simple but not obvious strategy.

## Project problems

The main problem is the implementation of a game initially in OCaml, with a graphical interface combining tiles-matching gameplay and progression through levels and allies. The game will be played with the mouse.

## Objectives

- Implement all the game's basic rules, i.e. allies, bonuses, different types of squares, etc.
- A dynamic graphical interface.
- An efficient progression system, with ally and level increases.
- A save system.
- A player assistance system to help you find a possible solution (not necessarily optimal) for damaging the enemy.
- Implement an advanced help system, which would give an optimal solution according to a given plateau using graph algorithms (longest path, traveler's problem, etc.).

## Testability

- Have a CI.
- Implement unit tests, with Alcotest and QCheck.

## Project originality

The progression system coupled with the puzzle-style gameplay, combining graph algorithms and management, makes this for us an original implementation of a game, especially in a functional language like OCaml, which is not intended for object-oriented programming, which is mostly used in game programming with a graphical interface.

What's more, there are no APIs in OCaml implementing this game or certain parts of its gameplay, which makes it an original game for us to implement.

## Calendar
###### (Dates are for illustrative purposes and may vary)

- Game modeling: game board, box types, bonuses, allies and enemies (3 weeks - 1 month)
[November 08 - November 29]

- Beginning of the graphical interface of the grid and linking with the model (1 month - 1 ? months) [November 29 - ? december]

- review break [ ? december - ? january]

- Implementation of level system (map, difficulty increase, levels that change as you go, enemies and allies that increase in level)+ graphics (3 weeks - 1 month) [? January - ? February]

- Implementation of simple and optimal player assistance (2 weeks).
[February 22 - March 10]

- Implementation of player help graphics(1-2 weeks)
[March 11 - March 21]

- Savegame implementation(1-2 weeks)
[March 22 - April 4]

- Implementation of ally management, with a money-spending system that is recovered at each level + graphics (1 month).
[April 4 - May 9]

- Implementation of possible extensions (different game mechanics, an AI playing a level alone, ...). (?)

## Mention

- Izaura Servanton for the name
