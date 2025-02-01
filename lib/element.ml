type element = Neutral | Water | Fire | Leaf | Light | Dark

(* To string *)

let to_string_element = function
  | Neutral -> "Neutral"
  | Water -> "Water"
  | Fire -> "Fire"
  | Leaf -> "Leaf"
  | Light -> "Light"
  | Dark -> "Dark"

(* Pretty printer *)

let pp_element fmt elt = Format.fprintf fmt "%s" (to_string_element elt)

(* Element functions *)

let is_strong_against elt elt2 =
  match (elt, elt2) with
  | Fire, Leaf -> true
  | Water, Fire -> true
  | Leaf, Water -> true
  | Light, Dark -> true
  | Dark, Light -> true
  | _, _ -> false

let is_weak_against elt elt2 =
  match (elt, elt2) with
  | Dark, Light -> false
  | Light, Dark -> false
  | Fire, Fire -> true
  | Water, Water -> true
  | Leaf, Leaf -> true
  | _, _ -> is_strong_against elt2 elt


let generate_random_element () =
  let n = Random.int 4 in
  match n with 0 -> Water | 1 -> Fire | 2 -> Leaf | 3 -> Light | _ -> Dark
  
let get_effectiveness_multiplicator elt elt1 elt2_opt =
  let bool_to_int b = if b then 2 else 1 in
  let calc_effectiveness_or_resistance check_function =
    let primary = bool_to_int (check_function elt elt1) in
    let secondary =
      match elt2_opt with
      | Some e -> bool_to_int (check_function elt e)
      | None -> 1
    in
    primary * secondary
  in
  let effectiveness = calc_effectiveness_or_resistance is_strong_against in
  let resistance = calc_effectiveness_or_resistance is_weak_against in
  (effectiveness, resistance)
