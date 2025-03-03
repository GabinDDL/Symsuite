open Raylib
open Models

module type S = sig
  include View.View
end

module Tileview :
  S
    with type init_params = unit
    with type draw_params =
      Tile.t * int * int * int * int * bool * Texture.t array = struct
  type t = unit
  type init_params = unit
  type draw_params = Tile.t * int * int * int * int * bool * Texture.t array

  (* Tileview functions *)

  let init () = ()

  let draw (_ : t)
      (tile, x_pos, y_pos, cell_width, cell_height, is_highlight, textures) =
    let element = Tile.get_element tile in
    let texture =
      match element with
      | Leaf -> textures.(0)
      | Light -> textures.(1)
      | Water -> textures.(2)
      | Fire -> textures.(3)
      | Dark -> textures.(4)
      | Neutral -> failwith "Not Implemented"
    in
    let scale_x =
      float (cell_width * 94 / 100) /. float (Texture.width texture)
    in
    let scale_y =
      float (cell_height * 94 / 100) /. float (Texture.height texture)
    in
    let texture_margin_left = cell_width * 13 / 100 in
    let texture_margin_top = cell_height * 3 / 100 in
    let color =
      match is_highlight with
      | true -> Color.create 25 25 120 200
      | false -> Color.white
    in
    draw_texture_ex texture
      (Vector2.create
         (float (x_pos + texture_margin_left))
         (float (y_pos + texture_margin_top)))
      0.0 (min scale_x scale_y) color
end
