open Obstacle
open Tile

type case = Obstacle of obstacle | Tile of tile | Empty

(* Pretty printer *)
val pp_case : case -> Format.formatter -> unit

(* Case functions *)

val is_obstacle : case -> bool
(** [is_obstacle case] return true if [case] is an obstacle *)

val is_tile : case -> bool
(** [is_tile case] return true if [case] is a tile *)

val is_empty : case -> bool
(** [is_empty case] return true if [case] is empty*)

val get_obstacle : case -> obstacle
(** [get_obstacle case] return the obstacle if [case] contain it , throw error else*)

val get_tile : case -> tile
(** [get_tile case] return the tile if [case] contain it , throw error else *)
