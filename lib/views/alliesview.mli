open Raylib

type alliesview = { pos_x : int; pos_y : int; scale : int }
(** [pos_x] : x coordinate at the top-left corner of the component [pos_y] : y
    coordinate at the top-left corner of the component [scale] : scale of the
    component *)

val init_alliesview : int -> int -> int -> alliesview
(** [init_alliesview pos_x pos_y scale] *)

val draw_ally : Models.Ally.ingame_content -> int -> int -> int -> unit
(** [draw_ally ally pos_x pos_y scale]*)

val draw :
  alliesview -> Models.Ally.ingame_content list -> Texture.t array -> unit
(** [draw alliesview allies textures] *)
