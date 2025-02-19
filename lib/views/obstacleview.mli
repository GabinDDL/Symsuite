open Raylib
open Models.Obstacle

type t

(* Obstacleview functions *)

val draw : obstacle -> int -> int -> int -> int -> Texture.t array -> unit
(** [draw obstacle x_pos y_pos cell_width cell_height textures] draw the tile *)
