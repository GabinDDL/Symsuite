open Raylib

type nbmovesview = { pos_x : int; pos_y : int }

let init_nbmovesview pos_x pos_y = { pos_x; pos_y }

let draw (nbv : nbmovesview) nb_moves =
  draw_text
    (Printf.sprintf "Remaining move: %d" nb_moves)
    nbv.pos_x nbv.pos_y 20 Color.white
