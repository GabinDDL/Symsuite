open Raylib
open Models

module type S = sig
  include View.View
end

module Goalsview :
  S
    with type init_params = int * int * int
    with type draw_params = Goals.t * Texture.t array = struct
  type t = { pos_x : int; pos_y : int; scale : int }
  type init_params = int * int * int
  type draw_params = Goals.t * Texture.t array

  (* Goalsview functions *)

  let init (pos_x, pos_y, scale) = { pos_x; pos_y; scale }

  let draw (gv : t) (goals, _) =
    draw_text
      (Format.asprintf "%a" Goals.pretty_print goals)
      gv.pos_x gv.pos_y gv.scale Color.black
end
