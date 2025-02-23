type t
(** Type used to represented a tile with an [element] and an optional [booster]*)

(* To string*)

val to_string : t -> string

(* Pretty Priner *)

val pp : Format.formatter -> t -> unit

(* Init functions *)

val init : Element.t -> Booster.t option -> t
(** [init element booster_opt] create a new tile with [element] and [booster] *)

(* Tile function *)

val get_element : t -> Element.t
val get_boost : t -> Booster.t option

val trigger : t -> Booster.t -> t option
(** [trigger tile booster] return a new tile after applying the booster *)

val generate_random_element : unit -> t
(** [generate_random_element ()] returns a random element tile without
    boost *)
