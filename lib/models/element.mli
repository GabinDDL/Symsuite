type element = Neutral | Water | Fire | Leaf | Light | Dark

(* Pretty printer *)
val pp_element : Format.formatter -> element -> unit

(* To String *)
val to_string_element : element -> string

(* Element functions*)

val is_strong_against : element -> element -> bool
(**[is_strong_against element1 element2] return true if [element1] is strong
   against [element2]*)

val is_weak_against : element -> element -> bool
(** [is_weak_against element1 element2] return true if [element1] is weak
    against [element2]*)

val generate_random_element : unit -> element

val get_effectiveness_multiplicator :
  element -> element -> element option -> int * int
(**[get_effectiveness_multiplicator elt elt1 elt2_opt] return a couple (eff,res)
   the effectiveness and resistance multiplicator of [elt] on [elt1] and
   [elt2_opt] *)
