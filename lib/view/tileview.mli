open Raylib
open Mod.Tile

val draw_tile :
  tile -> int -> int -> int -> int -> bool -> Texture.t array -> unit
(** [draw_tile tile x_pos y_pos cell_width cell_height is_highlight textures] draw the tile *)
