open Durability
open Booster

type obstacle = Breakable of durability | Unbreakable

(* To string *)

let to_string_obstacle = function
  | Breakable durability ->
      Printf.sprintf "breakable(%s)" (to_string_durability durability)
  | Unbreakable -> "unbreakable"

(* Pretty printer*)

let pp_obstacle fmt obs = Format.fprintf fmt "%s" (to_string_obstacle obs)

(* Obstacle functions*)
let init_breakable_obstacle value = Breakable (init_durability value value)
let init_unbreakable_obstacle = Unbreakable

let decrease_obstacle_durability = function
  | Breakable dura -> Breakable (decrease_durability dura)
  | Unbreakable -> Unbreakable

let increase_obstacle_durability = function
  | Breakable dura -> Breakable (increase_durability dura)
  | Unbreakable -> Unbreakable

let is_broken = function
  | Breakable dura -> is_depleted dura
  | Unbreakable -> false

let is_breakable = function Breakable _ -> true | Unbreakable -> false

let trigger_obstacle obs = function
  | Explosion _ ->
      let nobs = decrease_obstacle_durability obs in
      if is_broken nobs then None else Some nobs
  | Transform _ -> Some obs

let get_durability = function
  | Breakable dura -> Some (get_act_durability dura)
  | Unbreakable -> None
