open Raylib

type t
(** Type with [pos_x], [pos_y] and [scale] :
    - [pos_x] is x coordinate at the top-left corner of the component
    - [pos_y] is y coordinate at the top-left corner of the component
    - [scale] is scale of the component *)

(* Init functions *)

val init : int -> int -> int -> t
(** [init pos_x pos_y scale] *)

(* Getter functions *)

val get_pos_x : t -> int
val get_pos_y : t -> int
val get_scale : t -> int

(* Alliesview functions *)

val draw_ally : Models.Ally.ingame_content -> int -> int -> int -> unit
(** [draw_ally ally pos_x pos_y scale]*)

val draw : t -> Models.Ally.ingame_content list -> Texture.t array -> unit
(** [draw alliesview allies textures] *)
