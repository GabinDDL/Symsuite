type t = Explosion of Zone.t | Transform of Zone.t

let to_string = function
  | Explosion zone -> Printf.sprintf "Explosion(%s)" (Zone.to_string zone)
  | Transform zone -> Printf.sprintf "Transform(%s)" (Zone.to_string zone)

(* Pretty printers *)

let pp fmt booster = Format.fprintf fmt "%s" (to_string booster)

(* Booster functions *)

let init_explosion zone = Explosion zone
let init_transform zone = Transform zone
