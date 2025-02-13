open Raylib
open Models.Coordinate
open Models.Board

type boardview = {
  pos_x : int;
  pos_y : int;
  width : int;
  height : int;
  grid_size : int;
  color_grid : Color.t;
}
(** 
  - [pos_x] : x coordinate at the top-left corner of the component 
  - [pos_y] : y coordinate at the top-left corner of the component 
  - [width] : width of the component 
  - [height] : height of the component 
  - [grid_size] : size of the grid (number of cell in a row/col) 
  - [color_grid] : color of the grid *)

val init_boardview : int -> int -> int -> int -> int -> Color.t -> boardview
(** [init_boardview pos_x pos_y width height grid_size color_grid]  *)

val draw : boardview -> board -> coordinate list -> Texture.t array -> unit
(** [draw boardview textures] draw the board , with [textures] an array of
    Texture.t *)

val contain : Vector2.t -> boardview -> bool
(** [contain point button] return true if [point] is contained in [boardview]*)
