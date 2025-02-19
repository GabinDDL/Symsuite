open Raylib

type t = { pos_x : int; pos_y : int; scale : int }

(* Init functions *)

let init pos_x pos_y scale = { pos_x; pos_y; scale }

(* Getter functions *)

let get_pos_x v = v.pos_x
let get_pos_y v = v.pos_y
let get_scale v = v.scale

(* Enemiesview functions *)

let draw_enemy enemy x_pos y_pos scale =
  draw_text
    (Format.asprintf "%a" Models.Enemy.pretty_print enemy)
    x_pos y_pos scale Color.white

let draw (ev : t) enemies _ =
  match enemies with
  | [] -> ()
  | a :: _ -> draw_enemy a ev.pos_x ev.pos_y ev.scale
