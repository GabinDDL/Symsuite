type element = Water | Fire | Leaf | Light | Psycho

(* To string *)

let to_string_element = function
  | Water -> "Water"
  | Fire -> "Fire"
  | Leaf -> "Leaf"
  | Light -> "Light"
  | Psycho -> "Psycho"

(* Pretty printer *)

let pp_element fmt elt = Format.fprintf fmt "%s" (to_string_element elt)

(* Element functions *)

let is_strong_against elt elt2 =
  match (elt, elt2) with
  | Fire, Leaf -> true
  | Water, Fire -> true
  | Leaf, Water -> true
  | Light, Psycho -> true
  | Psycho, Light -> true
  | _, _ -> false

let is_weak_against elt elt2 =
  match (elt, elt2) with
  | Psycho, Light -> false
  | Light, Psycho -> false
  | _, _ -> is_strong_against elt2 elt

let get_effectiveness_multiplicator _ _ _ = failwith "TODO"

let generate_random_element () =
  let n = Random.int 4 in
  match n with 0 -> Water | 1 -> Fire | 2 -> Leaf | 3 -> Electro | _ -> Water
