open Raylib
open Models.Game

type gamecontroller = { game : game; view : Views.Gameview.t }

val init_gamecontroller : game -> Views.Gameview.t -> gamecontroller
(** [init_gamecontroller game gameview] initialized a new gamecontroller *)

val loop : gamecontroller -> Texture.t array -> unit
(** [loop gamecontroller textures] the main loop of the game *)

val run : unit
(** [run] initialized the window of the game *)
