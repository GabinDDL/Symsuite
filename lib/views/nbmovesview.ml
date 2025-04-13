open Raylib

module type S = sig
  include View.View

  val get_pos_x : t -> int
  val get_pos_y : t -> int
  val get_scale : t -> float
end

module Nbmovesview :
  S
    with type init_params = int * int * float
    with type draw_params = int * Textures.t = struct
  type t = { pos_x : int; pos_y : int; scale : float }
  type init_params = int * int * float
  type draw_params = int * Textures.t

  (* Nbmovesview functions*)

  let init (pos_x, pos_y, scale) = { pos_x; pos_y; scale }
  let get_pos_x v = v.pos_x
  let get_pos_y v = v.pos_y
  let get_scale v = v.scale

  let draw (nbv : t) (nb_moves, textures) =
    let texture_opt = Textures.find textures Textures.energy in
    Option.iter
      (fun texture ->
        draw_texture_ex texture
          (Vector2.create (float nbv.pos_x) (float nbv.pos_y))
          0. nbv.scale Color.white)
      texture_opt;
    draw_text
      (Printf.sprintf ": %d" nb_moves)
      (nbv.pos_x + 35) (nbv.pos_y + 3) 30 Color.black
end
