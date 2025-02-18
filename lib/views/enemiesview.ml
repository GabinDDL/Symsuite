open Raylib

type enemiesview = { pos_x : int; pos_y : int; scale : int }

let init_enemiesview pos_x pos_y scale = { pos_x; pos_y; scale }

let draw_enemy enemy x_pos y_pos scale =
  draw_text
    (Format.asprintf "%a" Models.Enemy.pretty_print enemy)
    x_pos y_pos scale Color.white

let draw (ev : enemiesview) enemies _ =
  match enemies with
  | [] -> ()
  | a :: _ -> draw_enemy a ev.pos_x ev.pos_y ev.scale
