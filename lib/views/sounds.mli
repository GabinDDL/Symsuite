open Raylib

(* Type of sounds *)
type t

(** Individuals sound names *)

val button_click : string
val tile_touch : string
val tiles_update : string

val get_all : unit -> t
(** Load every sounds of game and returns them *)

val find : t -> string -> Sound.t option
(** Search a sound of the structure from its sound name *)

val can_play_sound : Sound.t option -> unit
(** If sound = Some s, play s *)

val unload : t -> unit
(** Unload every given sounds *)
