open Raylib
open Views.Gameview
open Models.Game

type gamecontroller = { game : game; view : gameview }

val init_gamecontroller : game -> gameview -> gamecontroller
(** [init_gamecontroller game gameview] initialized a new gamecontroller *)

val loop : gamecontroller -> Texture.t array -> unit
(** [loop gamecontroller textures] the main loop of the game *)

val run : unit
(** [run] initialized the window of the game *)
