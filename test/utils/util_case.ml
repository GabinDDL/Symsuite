open Symsuite.Models

(* Fictive tests *)
let example_obstacle = Obstacle.init_unbreakable


let example_tile = Tile.init Fire None

(* Case instance example *)
let case_obstacle = Case.Obstacle example_obstacle
let case_tile = Case.Tile example_tile
let case_empty = Case.Empty
