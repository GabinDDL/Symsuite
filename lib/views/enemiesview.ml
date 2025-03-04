open Raylib
open Models

module type S = sig
  include View.View

  val draw_enemy : Enemy.t -> int -> int -> int -> Texture.t array -> unit
  val get_pos_x : t -> int
  val get_pos_y : t -> int
  val get_scale : t -> int
end

module Enemiesview :
  S
    with type init_params = int * int * int
    with type draw_params = Enemy.t list * Texture.t array = struct
  type t = { pos_x : int; pos_y : int; scale : int }
  type init_params = int * int * int
  type draw_params = Enemy.t list * Texture.t array

  (* Init functions *)

  let init (pos_x, pos_y, scale) = { pos_x; pos_y; scale }

  (* Getter functions *)

  let get_pos_x v = v.pos_x
  let get_pos_y v = v.pos_y
  let get_scale v = v.scale

  (* Enemiesview functions *)

  let draw_lines enemy x_pos y_pos scale =
    (if Enemy.get_shield_remaining enemy > 0 then
       let shield_bar_length =
         x_pos
         + Enemy.get_shield_remaining enemy
           * (10 * scale) / Enemy.get_shield enemy
       in
       draw_line_ex
         (Vector2.create (float (x_pos + 23)) (float y_pos))
         (Vector2.create (float (shield_bar_length + 23)) (float y_pos))
         10. Color.blue);
    if Enemy.get_pv_remaining enemy > 0 then
      let life_bar_length =
        x_pos + (Enemy.get_pv_remaining enemy * 10 * scale / Enemy.get_pv enemy)
      in
      draw_line_ex
        (Vector2.create (float (x_pos + 23)) (float (y_pos + 10)))
        (Vector2.create (float (life_bar_length + 23)) (float (y_pos + 10)))
        10. Color.red

  let draw_enemy_font enemy x_pos y_pos scale textures =
    let element = Enemy.get_element1 enemy in
    let category = Enemy.get_category enemy in
    let texture =
      match (element, category) with
      | Element.Leaf, Enemy.Basic -> textures.(9)
      | Element.Leaf, Enemy.Boss -> textures.(10)
      | Element.Light, Enemy.Basic -> textures.(11)
      | Element.Light, Enemy.Boss -> textures.(12)
      | Element.Water, Enemy.Basic -> textures.(13)
      | Element.Water, Enemy.Boss -> textures.(14)
      | Element.Fire, Enemy.Basic -> textures.(15)
      | Element.Fire, Enemy.Boss -> textures.(16)
      | Element.Dark, Enemy.Basic -> textures.(17)
      | Element.Dark, Enemy.Boss -> textures.(18)
      | _ -> failwith "Don't have neutral textures"
    in
    draw_texture_ex texture
      (Vector2.create (float x_pos) (float (y_pos + 20)))
      0.
      (float scale /. 12.5)
      Color.white

  let draw_enemy enemy x_pos y_pos scale textures =
    draw_lines enemy x_pos y_pos scale;
    draw_enemy_font enemy x_pos y_pos scale textures

  let draw (ev : t) (enemies, textures) =
    match enemies with
    | [] -> ()
    | a :: _ -> draw_enemy a ev.pos_x ev.pos_y ev.scale textures
end
