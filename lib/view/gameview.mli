open Raylib
open Mod.Coordinate
open Boardview
open Buttonview

type gameview = {
  screen_width : int;
  screen_height : int;
  buttons : buttonview list;
  board : boardview;
}

type gameview_action =
  | UpdateGame
  | UpdateCoordinateStack of coordinate
  | None
      (** type utsed to connect the view and the controller 
- [UpdateGame] : asked to the controller to update the game 
- [UpdatecoordinateStack] : asked to the controller to update the coordinate stack *)

val init_gameview : int -> int -> boardview -> gameview

val render : gameview -> Texture.t array -> unit
(** [render gameview] draw the view of the game *)

val handle_event : gameview -> gameview_action
(** [handle_event gameview]  return a [gameview_action] *)
