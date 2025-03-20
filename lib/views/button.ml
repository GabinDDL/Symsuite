open Raylib
open Raygui

type 'a t = { rect : Rectangle.t; text : string; action : 'a }

(* Init functions *)

let init pos_x pos_y width height text action =
  {
    rect =
      Rectangle.create (float pos_x) (float pos_y) (float width) (float height);
    text;
    action;
  }

(* Getter functions *)

let get_rect b = b.rect
let get_text b = b.text
let get_action b = b.action

(* Button functions *)

let contain (point : Vector2.t) (bv : 'a t) =
  check_collision_point_rec point bv.rect

let color_to_int r g b a = (r lsl 24) lor (g lsl 16) lor (b lsl 8) lor a

let draw _ st (bv : 'a t) =
  let default = get_style (Button `Base_color_normal) in
  st ();
  if button bv.rect bv.text then () else ();
  set_style (Button `Base_color_normal) default

let draw_list (bvlst : 'a t list) style textures =
  List.iter (fun bv -> draw textures style bv) bvlst

let trigger_list (bvlst : 'a t list) (point : Vector2.t) =
  let button = List.find (contain point) bvlst in
  button.action
