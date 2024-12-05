open Obstacle
open Tile

type case = Obstacle of obstacle | Tile of tile | Empty

(* To string *)

let to_string_case case =
  match case with
  | Obstacle o -> to_string_obstacle o
  | Tile t -> to_string_tile t
  | Empty -> "Empty"

(* Pretty printer *)
let pp_case fmt case = Format.fprintf fmt "%s" (to_string_case case)

(* Case functions *)

let is_obstacle case = match case with Obstacle _ -> true | _ -> false
let is_tile case = match case with Tile _ -> true | _ -> false
let is_empty case = match case with Empty -> true | _ -> false

let get_obstacle case =
  match case with Obstacle o -> Ok o | _ -> Error "NotAnObstacle"

let get_tile case = match case with Tile t -> Ok t | _ -> Error "NotATile"

let trigger_case case booster =
  match case with
  | Obstacle o -> (
      let newo = trigger_obstacle o booster in
      match newo with Some o -> Obstacle o | None -> Empty)
  | Tile t -> (
      let newt = trigger_tile t booster in
      match newt with Some t -> Tile t | None -> Empty)
  | Empty -> Empty
