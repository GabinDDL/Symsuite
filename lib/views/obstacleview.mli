open Raylib

type t

(* Obstacleview functions *)

val draw :
  Models.Obstacle.t -> int -> int -> int -> int -> Texture.t array -> unit
(** [draw obstacle x_pos y_pos cell_width cell_height textures] draw the tile *)
