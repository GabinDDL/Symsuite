open Raylib

type t
(** Type with
    - [pos_x] : x coordinate at the top-left corner of the component
    - [pos_y] : y coordinate at the top-left corner of the component
    - [scale] : scale of the component *)

val init : int -> int -> int -> t
(** [init pos_x pos_y width height goals] *)

val draw : t -> Models.Goals.t -> Texture.t array -> unit
(** [draw goals textures ] draw the goals *)
