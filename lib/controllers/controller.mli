open Raylib
open Views.Gameview
open Models.Case
open Models.Goal

type gamecontroller = {
  board : case array array;
  goals : goal list;
  view : gameview;
}
(* for the moment the game is represented using a case array array instead of a game *)

val init_gamecontroller :
  case array array -> goal list -> gameview -> gamecontroller

val loop : gamecontroller -> Texture.t array -> unit
(** [loop gamecontroller textures] the main loop of the game *)

val run : unit
(** [run] initialized the window of the game *)
