open Raylib
open Mod.Coordinate
open Mod.Case

type boardview = {
  pos_x : int;
  pos_y : int;
  width : int;
  height : int;
  grid_size : int;
  color_grid : Color.t;
  board : case array array;
  lst_coord : coordinate list;
}
(** [pos_x] : x coordinate at the top-left corner of the component
    [pos_y] : y coordinate at the top-left corner of the component
    [width] : width of the component 
    [height] : height of the component 
    [grid_size] : size of the grid (number of cell in a row/col)
    [color_grid] : color of the grid 
    [board] : model of the board 
    [lst_coord] : model of the coordinate stack  
    *)

val init_boardview :
  int ->
  int ->
  int ->
  int ->
  int ->
  Color.t ->
  case array array ->
  coordinate list ->
  boardview
(** [init_boardview pos_x pos_y width height grid_size color_grid board lst_coord]
*)

val draw_grid : boardview -> unit
(** [draw_grid boardbview] draw the grid *)

val draw_board : boardview -> Texture.t array -> unit
(** [draw_board boardview textures] draw the board , with [textures] an array of Texture.t *)

