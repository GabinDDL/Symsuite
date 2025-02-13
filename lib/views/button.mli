open Raylib

type 'a button = {
  rect : Rectangle.t;
  text : string;
  action : 'a;
  color : Color.t;
}

val init_button : int -> int -> int -> int -> string -> 'a -> 'a button
(** [init_button pos_x pos_y width height action] return a new button *)

val draw : Texture.t array -> 'a button -> unit
(** [draw textures button] draw [button] *)

val draw_buttons : 'a button list -> Texture.t array -> unit
(** [draw_buttons buttons textures] draw all the button in [buttons]*)

val contain : Vector2.t -> 'a button -> bool
(** [button_contain point button] return true if [point] is contained in [button]*)

val trigger_buttons : 'a button list -> Vector2.t -> 'a
(** [trigger_buttons buttons point] return the first button'action that contain the [point] , raise Not_found if no buttonview contain [point]*)
