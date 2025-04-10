open Raylib
open Models

module type S = sig
  include View.View

  val draw_enemy : Enemy.t -> int -> int -> int -> Textures.t -> unit
  val get_pos_x : t -> int
  val get_pos_y : t -> int
  val get_scale : t -> int
end

module Enemiesview :
  S
    with type init_params = int * int * int
    with type draw_params = Enemy.t list * Textures.t = struct
  type t = { pos_x : int; pos_y : int; scale : int }
  type init_params = int * int * int
  type draw_params = Enemy.t list * Textures.t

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
    let texture_opt =
      match (element, category) with
      | Element.Leaf, Enemy.Basic ->
          Textures.find textures Textures.leaf_basic_enemy
      | Element.Leaf, Enemy.Boss ->
          Textures.find textures Textures.leaf_boss_enemy
      | Element.Light, Enemy.Basic ->
          Textures.find textures Textures.light_basic_enemy
      | Element.Light, Enemy.Boss ->
          Textures.find textures Textures.light_boss_enemy
      | Element.Water, Enemy.Basic ->
          Textures.find textures Textures.water_basic_enemy
      | Element.Water, Enemy.Boss ->
          Textures.find textures Textures.water_boss_enemy
      | Element.Fire, Enemy.Basic ->
          Textures.find textures Textures.fire_basic_enemy
      | Element.Fire, Enemy.Boss ->
          Textures.find textures Textures.fire_boss_enemy
      | Element.Dark, Enemy.Basic ->
          Textures.find textures Textures.dark_basic_enemy
      | Element.Dark, Enemy.Boss ->
          Textures.find textures Textures.dark_boss_enemy
      | _ -> failwith "Don't have neutral textures"
    in
    Option.iter
      (fun texture ->
        draw_texture_ex texture
          (Vector2.create (float x_pos) (float (y_pos + 20)))
          0.
          (float scale /. 12.5)
          Color.white)
      texture_opt

  let draw_enemy enemy x_pos y_pos scale textures =
    draw_lines enemy x_pos y_pos scale;
    draw_enemy_font enemy x_pos y_pos scale textures

  let draw (ev : t) (enemies, textures) =
    match enemies with
    | [] -> ()
    | a :: _ -> draw_enemy a ev.pos_x ev.pos_y ev.scale textures
end
