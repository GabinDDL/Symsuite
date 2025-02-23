type t = { element : Element.t; boost : Booster.t option }

(* To string *)

let to_string = function
  | { element; boost = Some b } ->
      Printf.sprintf "[element: %s; boost: %s]"
        (Element.to_string element)
        (Booster.to_string b)
  | { element; boost = None } ->
      Printf.sprintf " [element: %s; boost: None]" (Element.to_string element)

(* Pretty Printer *)

let pp fmt tile = Format.fprintf fmt "%s" (to_string tile)
(* Init functions *)

let init elt boost_opt = { element = elt; boost = boost_opt }

(* Tile function *)

let get_element tile = tile.element
let get_boost tile = tile.boost

let trigger _ = function
  | Booster.Explosion _ -> None
  | Booster.Transform (_, elt) -> Some (init elt None)

let generate_random_element () =
  { element = Element.generate_random_element (); boost = None }
