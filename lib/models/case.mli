open Obstacle
open Booster
open Tile

type case = Obstacle of obstacle | Tile of tile | Empty | Void

(* To string *)

val to_string_case : case -> string

(* Pretty printer *)
val pp_case : Format.formatter -> case -> unit

(* Case functions *)

val is_obstacle : case -> bool
(** [is_obstacle case] return true if [case] is an obstacle *)

val is_tile : case -> bool
(** [is_tile case] return true if [case] is a tile *)

val is_empty : case -> bool
(** [is_empty case] return true if [case] is empty*)

val is_void : case -> bool
(** [is_empty case] return true if [case] is void*)

val get_obstacle : case -> (obstacle, string) result
(** [get_obstacle case] return the obstacle if [case] contain it , throw error
    else*)

val get_tile : case -> (tile, string) result
(** [get_tile case] return the tile if [case] contain it , throw error else *)

val trigger_case : case -> booster -> case
(** [trigger_case case booster] return a new case after applying the booster to
    [case] *)

val generate_random_element_case : unit -> case
val split_cases : case list -> tile list * obstacle list
