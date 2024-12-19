open Element
open Booster

type tile = { element : element; boost : booster option }

(* To string *)

let to_string_tile = function
  | { element; boost = Some b } ->
      Printf.sprintf "[element: %s; boost: %s]"
        (to_string_element element)
        (to_string_booster b)
  | { element; boost = None } ->
      Printf.sprintf " [element: %s; boost: None]" (to_string_element element)

(* Pretty Printer *)

let pp_tile fmt tile = Format.fprintf fmt "%s" (to_string_tile tile)
(* Init functions *)

let init_tile elt boost_opt = { element = elt; boost = boost_opt }

(* Tile function *)

let get_tile_element tile = tile.element
let get_tile_boost tile = tile.boost

let trigger_tile _ = function
  | Explosion _ -> None
  | Transform (_, elt) -> Some (init_tile elt None)

let generate_random_element_tile () =
  { element = generate_random_element (); boost = None }
