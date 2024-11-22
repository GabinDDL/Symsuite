open Obstacle
open Tile

type case = Obstacle of obstacle | Tile of tile | Empty

(* Pretty printer *)
let pp_case _ _ = failwith "TODO"

(* Case functions *)

let is_obstacle _ = failwith "TODO"
let is_tile _ = failwith "TODO"
let is_empty _ = failwith "TODO"
let get_obstacle _ = failwith "TODO"
let get_tile _ = failwith "TODO"
