open Raylib

type t = unit

(* Obstacleview functions *)

let draw obs x_pos y_pos cell_width cell_height textures =
  let durability, texture =
    match obs with
    | Models.Obstacle.Breakable dura ->
        ( Printf.sprintf "%d/%d"
            (Models.Durability.get_act_durability dura)
            (Models.Durability.get_max_durability dura),
          textures.(8) )
        (*TODO*)
    | Models.Obstacle.Unbreakable -> ("I N F ", textures.(8))
    (*TODO*)
  in
  let scale_x =
    float (cell_width * 98 / 100) /. float (Texture.width texture)
  in
  let scale_y =
    float (cell_height * 98 / 100) /. float (Texture.height texture)
  in
  let texture_margin_left = cell_width * 1 / 100 in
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
    20 Color.black
