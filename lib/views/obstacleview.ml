open Raylib
open Models

module type S = sig
  include View.View
end

module Obstacleview :
  S
    with type init_params = unit
    with type draw_params = Obstacle.t * int * int * int * int * Textures.t =
struct
  type t = unit
  type init_params = unit
  type draw_params = Obstacle.t * int * int * int * int * Textures.t

  (* Obstacleview functions *)
  let init () = ()

  let draw (_ : t) (obs, x_pos, y_pos, cell_width, cell_height, textures) =
    let durability, texture_opt =
      match obs with
      | Obstacle.Breakable dura ->
          ( Printf.sprintf "%d/%d"
              (Durability.get_act_durability dura)
              (Durability.get_max_durability dura),
            Textures.find textures Textures.obstacle )
      | Obstacle.Unbreakable ->
          ( "I N F ",
            Textures.find textures Textures.obstacle )
    in
    Option.iter
      (fun texture ->
        let scale_x =
          float (cell_width * 98 / 100) /. float (Texture.width texture)
        in
        let scale_y =
          float (cell_height * 98 / 100) /. float (Texture.height texture)
        in
        let texture_margin_left = cell_width * 13 / 100 in
        let texture_margin_top = cell_height * 1 / 100 in
        let color = Color.white in
        draw_texture_ex texture
          (Vector2.create
             (float (x_pos + texture_margin_left))
             (float (y_pos + texture_margin_top)))
          0.0 (min scale_x scale_y) color;
        draw_text durability
          (x_pos + texture_margin_left)
          (y_pos + texture_margin_top)
          20 Color.white)
      texture_opt
end
