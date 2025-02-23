open Raylib

type t

(* Tileview functions *)

val draw :
  Models.Tile.t -> int -> int -> int -> int -> bool -> Texture.t array -> unit
(** [draw tile x_pos y_pos cell_width cell_height is_highlight textures] draw
    the tile *)
