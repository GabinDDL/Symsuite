open Models.Enemy
open Raylib

type enemiesview = { pos_x : int; pos_y : int; scale : int }
(** [pos_x] : x coordinate at the top-left corner of the component
    [pos_y] : y coordinate at the top-left corner of the component
    [scale] : scale of the component 
    *)

val init_enemiesview : int -> int -> int -> enemiesview
(** [init_enemiesview pos_x pos_y scale] *)

val draw_enemy : enemy -> int -> int -> int -> unit
(** [draw_enemy enemy pos_x pos_y scale] *)

val draw : enemiesview -> enemy list -> Texture.t array -> unit
(** [draw enemies enemies textures]*)
