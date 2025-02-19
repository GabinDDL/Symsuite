open Raylib
open Models.Coordinate
open Models.Game

type action =
  | UpdateGame
  | UpdateCoordinateStack of coordinate
  | Menu
  | None
      (** type used to connect the view and the controller
          - [UpdateGame] : asked to the controller to update the game
          - [UpdatecoordinateStack] : asked to the controller to update the
            coordinate stack
          - [Menu] : asked to the controller to go back to menu *)

type t
(** [screen_width] : the size of the game's window [screen_height] : the size of
    the game's window [buttons] : list of buttons [board_view] : view of the
    board [goals_view] : view of the goals [nb_moves_view] : view of the
    nb_moves *)

(* Init functions *)

val init :
  Boardview.t ->
  Goalsview.t ->
  Nbmovesview.t ->
  Enemiesview.t ->
  Alliesview.t ->
  action Button.t list ->
  t
(** [init screen_width screen_height board_view goalsview nb_moveview
     enemiesview alliesview buttons] initialized a new gameview *)

(* Gameview functions *)

val draw : t -> game -> Texture.t array -> unit
(** [draw game gameview] draw the view of the game *)

val handle_event : t -> action
(** [handle_event gameview] return an [action] *)
