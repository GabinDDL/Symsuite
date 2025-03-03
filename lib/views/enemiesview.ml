open Raylib
open Models

module type S = sig
  include View.View

  val draw_enemy : Enemy.t -> int -> int -> int -> unit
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

  let draw_enemy enemy x_pos y_pos scale =
    (if Enemy.get_shield_remaining enemy > 0 then
       let shield_bar_length =
         x_pos
         + Enemy.get_shield_remaining enemy
           * (10 * scale) / Enemy.get_shield enemy
       in
       draw_line_ex
         (Vector2.create (float x_pos) (float y_pos))
         (Vector2.create (float shield_bar_length) (float y_pos))
         10. Color.blue);
    (if Enemy.get_pv_remaining enemy > 0 then
       let life_bar_length =
         x_pos + (Enemy.get_pv_remaining enemy * 10 * scale / Enemy.get_pv enemy)
       in
       draw_line_ex
         (Vector2.create (float x_pos) (float (y_pos + 10)))
         (Vector2.create (float life_bar_length) (float (y_pos + 10)))
         10. Color.red);
    draw_text
      (Format.asprintf "%a" Enemy.pretty_print enemy)
      x_pos (y_pos + 20) scale Color.white

  let draw (ev : t) (enemies, _) =
    match enemies with
    | [] -> ()
    | a :: _ -> draw_enemy a ev.pos_x ev.pos_y ev.scale
end
