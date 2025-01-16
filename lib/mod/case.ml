open Obstacle
open Tile

type case = Obstacle of obstacle | Tile of tile | Empty | Void

(* To string *)

let to_string_case = function
  | Obstacle o -> to_string_obstacle o
  | Tile t -> to_string_tile t
  | Empty -> "Empty"
  | Void -> "Void"

(* Pretty printer *)
let pp_case fmt case = Format.fprintf fmt "%s" (to_string_case case)

(* Case functions *)

let is_obstacle = function Obstacle _ -> true | _ -> false
let is_tile = function Tile _ -> true | _ -> false
let is_empty = function Empty -> true | _ -> false
let is_void = function Void -> true | _ -> false
let get_obstacle = function Obstacle o -> Ok o | _ -> Error "NotAnObstacle"
let get_tile = function Tile t -> Ok t | _ -> Error "NotATile"

let trigger_case case booster =
  match case with
  | Obstacle o -> (
      let newo = trigger_obstacle o booster in
      match newo with Some o -> Obstacle o | None -> Empty)
  | Tile t -> (
      let newt = trigger_tile t booster in
      match newt with Some t -> Tile t | None -> Empty)
  | Empty -> Empty
  | Void -> Void

let generate_random_element_case () = Tile (generate_random_element_tile ())

let split_cases cases =
  List.fold_right
    (fun elem (lefts, rights) ->
      match elem with
      | Tile x -> (x :: lefts, rights)
      | Obstacle y -> (lefts, y :: rights)
      | _ -> (lefts, rights))
    cases ([], [])
