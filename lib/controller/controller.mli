open Raylib
open View.Gameview
open Mod.Case

type gamecontroller = { board : case array array; view : gameview }

val init_gamecontroller : case array array -> gameview -> gamecontroller

val loop : gamecontroller -> Texture.t array -> unit
(** [loop gamecontroller textures] the main loop of the game *)

val run : unit
(** [run] initialized the window of the game *)
