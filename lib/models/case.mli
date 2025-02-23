type t = Obstacle of Obstacle.t | Tile of Tile.t | Empty | Void

(* To string *)

val to_string : t -> string

(* Pretty printer *)
val pp : Format.formatter -> t -> unit

(* Case functions *)

val is_obstacle : t -> bool
(** [is_obstacle case] return true if [case] is an obstacle *)

val is_tile : t -> bool
(** [is_tile case] return true if [case] is a tile *)

val is_empty : t -> bool
(** [is_empty case] return true if [case] is empty*)

val is_void : t -> bool
(** [is_empty case] return true if [case] is void*)

val get_obstacle : t -> (Obstacle.t, string) result
(** [get_obstacle case] return the obstacle if [case] contain it , throw error
    else*)

val get_tile : t -> (Tile.t, string) result
(** [get_tile case] return the tile if [case] contain it , throw error else *)

val trigger_case : t -> Booster.t -> t
(** [trigger_case case booster] return a new case after applying the booster to
    [case] *)

val generate_random_element : unit -> t
val split_cases : t list -> Tile.t list * Obstacle.t list
