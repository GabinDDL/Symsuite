open Raylib
open Models

module type S = sig
  include View.View
end

module Caseview :
  S
    with type init_params = unit
    with type draw_params =
      Case.t * int * int * int * int * bool * bool * Texture.t array = struct
  type t = unit
  type init_params = unit

  type draw_params =
    Case.t * int * int * int * int * bool * bool * Texture.t array

  (* Caseview function *)

  let init (_ : init_params) = ()

  let draw_overlay x_pos y_pos cell_height cell_width switch_color =
    let color =
      if switch_color then Color.create 220 180 7 255
      else Color.create 230 200 40 255
    in
    draw_rectangle x_pos y_pos cell_width cell_height color

  let draw (_ : t)
      ( case,
        x_pos,
        y_pos,
        cell_width,
        cell_height,
        is_highlight,
        switch_color,
        textures ) =
    match case with
    | Case.Obstacle o ->
        draw_overlay x_pos y_pos cell_height cell_width switch_color;
        Obstacleview.Obstacleview.draw
          (Obstacleview.Obstacleview.init ())
          (o, x_pos, y_pos, cell_width, cell_height, textures)
    | Case.Void -> ()
    | Case.Empty -> draw_overlay x_pos y_pos cell_height cell_width switch_color
    | Case.Tile t ->
        draw_overlay x_pos y_pos cell_height cell_width switch_color;

        Tileview.Tileview.draw
          (Tileview.Tileview.init ())
          (t, x_pos, y_pos, cell_width, cell_height, is_highlight, textures)
end
