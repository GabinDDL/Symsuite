open Raylib
open Models

module type S = sig
  include View.View

  val contain : Vector2.t -> t -> bool
  val get_pos_x : t -> int
  val get_pos_y : t -> int
  val get_width : t -> int
  val get_height : t -> int
  val get_grid_size : t -> int
  val get_color_grid : t -> Color.t
end

module Boardview :
  S
    with type draw_params = Board.t * Coordinate.t list * Texture.t array
    with type init_params = int * int * int * int * int * Color.t = struct
  type t = {
    pos_x : int;
    pos_y : int;
    width : int;
    height : int;
    grid_size : int;
    color_grid : Color.t;
  }

  type init_params = int * int * int * int * int * Color.t
  type draw_params = Board.t * Coordinate.t list * Texture.t array

  (* Init functions *)

  let init (pos_x, pos_y, width, height, grid_size, color_grid) =
    { pos_x; pos_y; width; height; grid_size; color_grid }

  (* Getter functions *)

  let get_pos_x v = v.pos_x
  let get_pos_y v = v.pos_y
  let get_width v = v.width
  let get_height v = v.height
  let get_grid_size v = v.grid_size
  let get_color_grid v = v.color_grid

  (* Boardview functions *)
  let draw (bv : t) (board, lst_coord, textures) =
    let cell_width = bv.width / bv.grid_size in
    let cell_height = bv.height / bv.grid_size in
    for col = 0 to bv.grid_size - 1 do
      for row = 0 to bv.grid_size - 1 do
        let x_pos = (row * cell_width) + bv.pos_x in
        let y_pos = (col * cell_height) + bv.pos_y in
        let is_highlight = List.mem Coordinate.{ x = row; y = col } lst_coord in
        try
          let case_result, _ =
            State.run (Board.get_case Coordinate.{ x = row; y = col }) board
          in
          let switch_color = (row + col) mod 2 = 0 in
          let case = Result.get_ok case_result in
          Caseview.Caseview.draw
            (Caseview.Caseview.init ())
            ( case,
              x_pos,
              y_pos,
              cell_width,
              cell_height,
              is_highlight,
              switch_color,
              textures )
        with _ -> ()
      done
    done

  let contain pt bv =
    check_collision_point_rec pt
      (Rectangle.create (float bv.pos_x) (float bv.pos_y) (float bv.width)
         (float bv.height))
end
