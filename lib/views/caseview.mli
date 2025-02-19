open Raylib
open Models.Case

type t

val draw : case -> int -> int -> int -> int -> bool -> Texture.t array -> unit
(** [draw case x_pos y_pos cell_width cell_height is_highlight textures ] draw
    the case *)
