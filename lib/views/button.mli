open Raylib

type 'a t

(* Init functions *)

val init : int -> int -> int -> int -> string -> 'a -> 'a t
(** [init pos_x pos_y width height action] return a new button *)

(* Getter functions *)

val get_rect : 'a t -> Rectangle.t
val get_text : 'a t -> string
val get_action : 'a t -> 'a

(* Button function *)

val draw : (unit -> unit) -> 'a t -> unit
(** [draw textures button] draw [button] *)

val draw_list : 'a t list -> (unit -> unit) -> unit
(** [draw_list buttons textures] draw all the button in [buttons]*)

val contain : Vector2.t -> 'a t -> bool
(** [contain point button] return true if [point] is contained in [button]*)

val trigger_list : 'a t list -> Vector2.t -> Sounds.t -> 'a option
(** [trigger_list buttons point] return the first button's action that contain
    the [point], raise Not_found if no button contain [point]*)

val color_to_int : int -> int -> int -> int -> int
(** [color_to_int r g b a] return the int value of the rgba value *)

val draw_button_wcolor : 'a t -> int -> unit
(** [draw_button_wcolor button color ] draw the button with [color] *)
