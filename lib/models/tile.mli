open Booster
open Element

type tile = { element : element; boost : booster option }
(** Type used to represented a tile with an [element] and an optional [booster]*)

(* To string*)

val to_string_tile : tile -> string

(* Pretty Priner *)

val pp_tile : Format.formatter -> tile -> unit

(* Init functions *)

val init_tile : element -> booster option -> tile

(* Tile function *)

val get_tile_element : tile -> element
val get_tile_boost : tile -> booster option

val trigger_tile : tile -> booster -> tile option
(** [trigger_tile tile booster] return a new tile after applying the booster *)

val generate_random_element_tile : unit -> tile
(** [generate_random_element_tile ()] returns a random element tile without
    boost *)
