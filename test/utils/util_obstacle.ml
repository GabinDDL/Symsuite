open Symsuite.Models


(* Obstacle example tests *)
let durability_full = Durability.init 10 10
let durability_partial = Durability.init 10 5
let durability_zero = Durability.init 10 0
let breakable_obstacle = Obstacle.Breakable durability_full
let breakable_obstacle_partial = Obstacle.Breakable durability_partial
let unbreakable_obstacle = Obstacle.Unbreakable
