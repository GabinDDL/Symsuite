open Raylib

type t = { pos_x : int; pos_y : int }

(* Init functions *)

let init pos_x pos_y = { pos_x; pos_y }

(* Getter functions *)

let get_pos_x v = v.pos_x
let get_pos_y v = v.pos_y

(* Nbmovesview functions *)

let draw (nbv : t) nb_moves =
  draw_text
    (Printf.sprintf "Remaining move: %d" nb_moves)
    nbv.pos_x nbv.pos_y 20 Color.white
