open Raylib

type t
(** Type with
    - [pos_x] : x coordinate at the top-left corner of the component
    - [pos_y] : y coordinate at the top-left corner of the component
    - [scale] : scale of the component *)

(* Init functions *)

val init : int -> int -> int -> t
(** [init_enemiesview pos_x pos_y scale] *)

(* Getter functions *)

val get_pos_x : t -> int
val get_pos_y : t -> int
val get_scale : t -> int

(* Enemiesview functions *)

val draw_enemy : Models.Enemy.t -> int -> int -> int -> unit
(** [draw_enemy enemy pos_x pos_y scale] *)

val draw : t -> Models.Enemy.t list -> Texture.t array -> unit
(** [draw enemies enemies textures]*)
