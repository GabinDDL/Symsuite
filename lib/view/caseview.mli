open Raylib
open Mod.Case

val draw_case :
  case -> int -> int -> int -> int -> bool -> Texture.t array -> unit
(** [draw_case case  draw_case x_pos y_pos cell_width cell_height is_highlight textures ] draw the case *)
