open Raylib
open Models.Coordinate

type t
(** Type with
    - [pos_x] : x coordinate at the top-left corner of the component
    - [pos_y] : y coordinate at the top-left corner of the component
    - [width] : width of the component
    - [height] : height of the component
    - [grid_size] : size of the grid (number of cell in a row/col)
    - [color_grid] : color of the grid *)

(* Init functions *)

val init : int -> int -> int -> int -> int -> Color.t -> t
(** [init pos_x pos_y width height grid_size color_grid] *)

(* Getter functions *)

val get_pos_x : t -> int
val get_pos_y : t -> int
val get_width : t -> int
val get_height : t -> int
val get_grid_size : t -> int
val get_color_grid : t -> Color.t

(* Boardview functions *)

val draw : t -> Models.Board.t -> coordinate list -> Texture.t array -> unit
(** [draw boardview textures] draw the board , with [textures] an array of
    Texture.t *)

val contain : Vector2.t -> t -> bool
(** [contain point button] return true if [point] is contained in [boardview]*)
