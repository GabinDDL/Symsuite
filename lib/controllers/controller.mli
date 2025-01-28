open Raylib
open Views.Gameview
open Models.Case

type gamecontroller = { board : case array array; view : gameview }
(* for the moment the game is represented just with case array array instead of game *)

val init_gamecontroller : case array array -> gameview -> gamecontroller

val loop : gamecontroller -> Texture.t array -> unit
(** [loop gamecontroller textures] the main loop of the game *)

val run : unit
(** [run] initialized the window of the game *)
