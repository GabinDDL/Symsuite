open Raylib

module type S = sig
  include View.View

  val get_pos_x : t -> int
  val get_pos_y : t -> int
end

module Nbmovesview :
  S with type init_params = int * int with type draw_params = int = struct
  type t = { pos_x : int; pos_y : int }
  type init_params = int * int
  type draw_params = int

  (* Nbmovesview functions*)

  let init (pos_x, pos_y) = { pos_x; pos_y }
  let get_pos_x v = v.pos_x
  let get_pos_y v = v.pos_y

  let draw (nbv : t) nb_moves =
    draw_text
      (Printf.sprintf "Remaining move: %d" nb_moves)
      nbv.pos_x nbv.pos_y 20 Color.white
end
