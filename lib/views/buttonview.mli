open Raylib

type 'a buttonview = {
  rect : Rectangle.t;
  text : string;
  action : 'a;
  color : Color.t;
}

val init_buttonview : int -> int -> int -> int -> string -> 'a -> 'a buttonview
(** [init_buttonview pos_x pos_y width height action] return a new buttonview *)

val draw : Texture.t array -> 'a buttonview -> unit
(** [draw textures button] draw [button] *)

val draw_buttons : 'a buttonview list -> Texture.t array -> unit
(** [draw_buttons buttons textures] draw all buttonview in [buttons]*)

val contain : Vector2.t -> 'a buttonview -> bool
(** [button_contain point button] return true if [point] is contained in
    [button]*)

val trigger_buttons : 'a buttonview list -> Vector2.t -> 'a
(** [trigger_buttons buttons point] return the first buttonview'action that
    contain the [point] , raise Not_found if no buttonview contain [point]*)
