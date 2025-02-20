open Raylib


type t 

val init : Models.Game.t -> Views.Gameview.t -> t
(** [init_gamecontroller game gameview] initialized a new gamecontroller *)

val loop : t -> Texture.t array -> unit
(** [loop gamecontroller textures] the main loop of the game *)

val run : unit
(** [run] initialized the window of the game *)
