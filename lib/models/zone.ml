type t = Horizontal | Vertical | Cross | Square

(* To string *)
let to_string = function
  | Horizontal -> "Horizontal"
  | Vertical -> "Vertical"
  | Cross -> "Cross"
  | Square -> "Square"

let pp fmt zone = Format.fprintf fmt "%s" (to_string zone)
