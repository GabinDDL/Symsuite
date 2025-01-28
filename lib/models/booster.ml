open Element

type zone = Horizontal | Vertical | Cross | Square
type booster = Explosion of zone | Transform of zone * element

(* To string *)
let to_string_zone = function
  | Horizontal -> "Horizontal"
  | Vertical -> "Vertical"
  | Cross -> "Cross"
  | Square -> "Square"

let to_string_booster = function
  | Explosion zone -> Printf.sprintf "Explosion(%s)" (to_string_zone zone)
  | Transform (zone, elt) ->
      Printf.sprintf "Transform(%s, %s)" (to_string_zone zone)
        (to_string_element elt)

(* Pretty printers *)

let pp_zone fmt zone = Format.fprintf fmt "%s" (to_string_zone zone)
let pp_booster fmt booster = Format.fprintf fmt "%s" (to_string_booster booster)

(* Booster functions *)

let init_booster_explosion zone = Explosion zone
let init_booster_transform zone elt = Transform (zone, elt)
