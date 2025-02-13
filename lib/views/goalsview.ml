open Models.Goal
open Raylib

type goalsview = { pos_x : int; pos_y : int; scale : int }

let init_goalsview pos_x pos_y scale = { pos_x; pos_y; scale }

let draw_goal goal x_pos y_pos scale =
  draw_text (Format.asprintf "%a" pp_goal goal) x_pos y_pos scale Color.white

let draw (gv : goalsview) goals _ =
  let rec aux goals pos_x pos_y =
    match goals with
    | [] -> ()
    | a :: b ->
        draw_goal a pos_x pos_y gv.scale;
        aux b pos_x (pos_y + 20)
  in
  aux goals gv.pos_x gv.pos_y
