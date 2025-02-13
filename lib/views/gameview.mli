open Raylib
open Models.Coordinate
open Boardview
open Button
open Goalsview
open Enemiesview
open Alliesview
open Nbmovesview
open Models.Game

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
  buttons : gameview_action button list;
  board_view : boardview;
  goals_view : goalsview;
  nb_moves_view : nbmovesview;
  enemies_view : enemiesview;
  allies_view : alliesview;
}
(** [screen_width] : the size of the game's window 
    [screen_height] : the size of the game's window
    [buttons] : list of buttons
    [board_view] : view of the board 
    [goals_view] : view of the goals
    [nb_moves_view] : view of the nb_moves
    *)

val init_gameview :
  int ->
  int ->
  boardview ->
  goalsview ->
  nbmovesview ->
  enemiesview ->
  alliesview ->
  gameview_action button list ->
  gameview
(** [init_gameview screen_width screen_height board_view goalsview nb_moveview enemiesview alliesview buttons] initialized a new gameview *)

val draw : gameview -> game -> Texture.t array -> unit
(** [draw game gameview] draw the view of the game *)

val handle_event : gameview -> gameview_action
(** [handle_event gameview] return a [gameview_action] *)
