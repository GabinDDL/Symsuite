type t = Neutral | Water | Fire | Leaf | Light | Dark

(* Pretty printer *)
val pp : Format.formatter -> t -> unit

(* To String *)
val to_string : t -> string

(* Element functions*)

val is_strong_against : t -> t -> bool
(**[is_strong_against element1 element2] return true if [element1] is strong
   against [element2]*)

val is_weak_against : t -> t -> bool
(** [is_weak_against element1 element2] return true if [element1] is weak
    against [element2]*)

val generate_random_element : unit -> t

val get_effectiveness_multiplicator : t -> t -> t option -> int * int
(**[get_effectiveness_multiplicator elt elt1 elt2_opt] return a couple (eff,res)
   the effectiveness and resistance multiplicator of [elt] on [elt1] and
   [elt2_opt] *)
