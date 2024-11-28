type coordinate = { x : int; y : int }

(* To string *)

let to_string_coordinate coord =
  match coord with { x; y } -> Printf.sprintf "(%d,%d)" x y

(* Pretty printer *)

let pp_coordinate fmt coord =
  Format.fprintf fmt "%s" (to_string_coordinate coord)

(* Init function *)

let init_coordinate x y = { x; y }

(* Coordinate functions *)

let plus c1 c2 = { x = c1.x + c2.x; y = c1.y + c2.y }
let minus c1 c2 = { x = c1.y - c2.y; y = c1.y - c2.y }
let equal c1 c2 = c1.x = c2.x && c1.y = c2.y
