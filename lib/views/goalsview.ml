open Raylib

type t = { pos_x : int; pos_y : int; scale : int }

let init pos_x pos_y scale = { pos_x; pos_y; scale }

let draw (gv : t) goals _ =
  draw_text
    (Format.asprintf "%a" Models.Goals.pretty_print goals)
    gv.pos_x gv.pos_y gv.scale Color.white
