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
    let boost = Tile.get_boost tile in
    let zone =
      match boost with
      | None -> None
      | Some (Explosion z) | Some (Transform z) -> Some z
    in
    let texture =
      match (element, boost) with
      | Leaf, None -> textures.(0)
      | Light, None -> textures.(1)
      | Water, None -> textures.(2)
      | Fire, None -> textures.(3)
      | Dark, None -> textures.(4)
      | Leaf, Some (Explosion _) -> textures.(19)
      | Light, Some (Explosion _) -> textures.(21)
      | Water, Some (Explosion _) -> textures.(23)
      | Fire, Some (Explosion _) -> textures.(25)
      | Dark, Some (Explosion _) -> textures.(27)
      | Leaf, Some (Transform _) -> textures.(20)
      | Light, Some (Transform _) -> textures.(22)
      | Water, Some (Transform _) -> textures.(24)
      | Fire, Some (Transform _) -> textures.(26)
      | Dark, Some (Transform _) -> textures.(28)
      | Neutral, _ -> failwith "Not Implemented"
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
      0.0 (min scale_x scale_y) color;
    Option.iter
      (fun z ->
        let texture_zone =
          match z with
          | Zone.Horizontal -> textures.(29)
          | Zone.Vertical -> textures.(30)
          | Zone.Cross -> textures.(31)
          | Zone.Square -> textures.(32)
        in
        draw_texture_ex texture_zone
          (Vector2.create
             (float (x_pos + texture_margin_left))
             (float (y_pos + texture_margin_top)))
          0.0 (min scale_x scale_y) color)
      zone
end
