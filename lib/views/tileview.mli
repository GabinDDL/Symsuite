open Raylib
open Models.Tile

val draw : tile -> int -> int -> int -> int -> bool -> Texture.t array -> unit
(** [draw tile x_pos y_pos cell_width cell_height is_highlight textures] draw
    the tile *)
