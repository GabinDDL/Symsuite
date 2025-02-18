open Raylib

type goalsview = { pos_x : int; pos_y : int; scale : int }

let init_goalsview pos_x pos_y scale = { pos_x; pos_y; scale }

let draw (gv : goalsview) goals _ =
  draw_text
    (Format.asprintf "%a" Models.Goals.pretty_print goals)
    gv.pos_x gv.pos_y gv.scale Color.white
