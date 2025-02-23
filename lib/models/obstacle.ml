type t = Breakable of Durability.t | Unbreakable

(* To string *)

let to_string = function
  | Breakable durability ->
      Printf.sprintf "breakable(%s)" (Durability.to_string durability)
  | Unbreakable -> "unbreakable"

(* Pretty printer*)

let pp fmt obs = Format.fprintf fmt "%s" (to_string obs)

(* Obstacle functions*)
let init_breakable value = Breakable (Durability.init value value)
let init_unbreakable = Unbreakable

let decrease_durability = function
  | Breakable dura -> Breakable (Durability.decrease dura)
  | Unbreakable -> Unbreakable

let increase_durability = function
  | Breakable dura -> Breakable (Durability.increase dura)
  | Unbreakable -> Unbreakable

let is_broken = function
  | Breakable dura -> Durability.is_depleted dura
  | Unbreakable -> false

let is_breakable = function Breakable _ -> true | Unbreakable -> false

let trigger obs = function
  | Booster.Explosion _ ->
      let nobs = decrease_durability obs in
      if is_broken nobs then None else Some nobs
  | Booster.Transform _ -> Some obs

let get_durability = function
  | Breakable dura -> Some (Durability.get_act_durability dura)
  | Unbreakable -> None
