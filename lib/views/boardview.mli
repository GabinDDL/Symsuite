open Raylib

module type S = sig
  include View.View

  val contain : Vector2.t -> t -> bool
  (** [contain point button] return true if [point] is contained in [boardview]*)

  val get_pos_x : t -> int
  val get_pos_y : t -> int
  val get_width : t -> int
  val get_height : t -> int
  val get_grid_size : t -> int
  val get_color_grid : t -> Color.t
end

module Boardview :
  S
    with type draw_params =
      Models.Board.t * Models.Coordinate.t list * Texture.t array
    with type init_params = int * int * int * int * int * Color.t
