open Raylib

type goalsview = { pos_x : int; pos_y : int; scale : int }
(** [pos_x] : x coordinate at the top-left corner of the component [pos_y] : y
    coordinate at the top-left corner of the component [scale] : scale of the
    component *)

val init_goalsview : int -> int -> int -> goalsview
(** [init_goalsview pos_x pos_y width height goals] *)

val draw : goalsview -> Models.Goals.t -> Texture.t array -> unit
(** [draw goals textures ] draw the goals *)
