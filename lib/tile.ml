open Element
open Booster

type tile = { element : element; boost : booster option }

(* To string *)

let to_string_tile tile =
  match tile with
  | { element; boost = Some b } ->
      Printf.sprintf "[element: %s; boost: %s]"
        (to_string_element element)
        (to_string_booster b)
  | { element; boost = None } ->
      Printf.sprintf " [element: %s; boost: None]" (to_string_element element)

(* Pretty Priner *)

let pp_tile fmt tile = Format.fprintf fmt "%s" (to_string_tile tile)
(* Init functions *)

let init_tile elt boost_opt = { element = elt; boost = boost_opt }

(* Tile function *)

let trigger_tile _ booster =
  match booster with
  | Explosion _ -> None
  | Transform (_, elt) -> Some (init_tile elt None)
