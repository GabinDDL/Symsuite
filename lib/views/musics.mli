open Raylib

(* Type of musics *)
type t

(** Individuals music names *)

val menus : string
val ingame : string
val win : string

val get_all : unit -> t
(** Load every music of game and returns them *)

val find : t -> string -> Music.t option
(** Search a music of the structure from its music name *)

val find_with_reset : t -> string -> Music.t option
(** Search a music of the structure from its music name and also reset it *)

val can_update : Music.t option -> unit
(** If given music is Some m, update m *)

val can_play : Music.t option -> unit
(** If given music is Some m, play m *)

val can_stop : Music.t option -> unit
(** If given music is Some m, stop m *)

val can_set_music_pitch : Music.t option -> float -> unit
(** If given music is Some m, set the pith to another value *)

val unload : t -> unit
(** Unload every given musics *)
