open Raylib
open Models.Coordinate
open Boardview
open Buttonview

type gameview_action =
  | UpdateGame
  | UpdateCoordinateStack of coordinate
  | Menu
  | None
      (** type utsed to connect the view and the controller
          - [UpdateGame] : asked to the controller to update the game
          - [UpdatecoordinateStack] : asked to the controller to update the
            coordinate stack
          - [Menu] : asked to the controller to go back to menu *)

type gameview = {
  screen_width : int;
  screen_height : int;
  buttons : gameview_action buttonview list;
  board : boardview;
}

val init_gameview : int -> int -> boardview -> gameview

val draw : gameview -> Texture.t array -> unit
(** [draw gameview] draw the view of the game *)

val handle_event : gameview -> gameview_action
(** [handle_event gameview] return a [gameview_action] *)
