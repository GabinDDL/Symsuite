open Raylib
open Models

module type S = sig
  include View.View
end

module Tileview :
  S
    with type init_params = unit
    with type draw_params = Tile.t * int * int * int * int * bool * Textures.t =
struct
  type t = unit
  type init_params = unit
  type draw_params = Tile.t * int * int * int * int * bool * Textures.t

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
    let texture_opt =
      match (element, boost) with
      | Leaf, None -> Textures.find textures Textures.leaf
      | Light, None ->
          Textures.find textures Textures.light
      | Water, None ->
          Textures.find textures Textures.water
      | Fire, None -> Textures.find textures Textures.fire
      | Dark, None -> Textures.find textures Textures.dark
      | Leaf, Some (Explosion _) ->
          Textures.find textures
            Textures.leaf_explosion_booster
      | Light, Some (Explosion _) ->
          Textures.find textures
            Textures.light_explosion_booster
      | Water, Some (Explosion _) ->
          Textures.find textures
            Textures.water_explosion_booster
      | Fire, Some (Explosion _) ->
          Textures.find textures
            Textures.fire_explosion_booster
      | Dark, Some (Explosion _) ->
          Textures.find textures
            Textures.dark_explosion_booster
      | Leaf, Some (Transform _) ->
          Textures.find textures
            Textures.leaf_transform_booster
      | Light, Some (Transform _) ->
          Textures.find textures
            Textures.light_transform_booster
      | Water, Some (Transform _) ->
          Textures.find textures
            Textures.water_transform_booster
      | Fire, Some (Transform _) ->
          Textures.find textures
            Textures.fire_transform_booster
      | Dark, Some (Transform _) ->
          Textures.find textures
            Textures.dark_transform_booster
      | Neutral, _ -> failwith "Not Implemented"
    in
    Option.iter
      (fun texture ->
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
            let texture_zone_opt =
              match z with
              | Zone.Horizontal ->
                  Textures.find textures
                    Textures.horizontal_zone
              | Zone.Vertical ->
                  Textures.find textures
                    Textures.vertical_zone
              | Zone.Cross ->
                  Textures.find textures
                    Textures.cross_zone
              | Zone.Square ->
                  Textures.find textures
                    Textures.square_zone
            in
            Option.iter
              (fun texture_zone ->
                draw_texture_ex texture_zone
                  (Vector2.create
                     (float (x_pos + texture_margin_left))
                     (float (y_pos + texture_margin_top)))
                  0.0 (min scale_x scale_y) color)
              texture_zone_opt)
          zone)
      texture_opt
end
