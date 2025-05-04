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

let draw st (bv : 'a t) =
  let default = get_style (Button `Base_color_normal) in
  st ();
  if button bv.rect bv.text then () else ();
  set_style (Button `Base_color_normal) default

let draw_list (bvlst : 'a t list) style =
  List.iter (fun bv -> draw style bv) bvlst

let trigger_list (bvlst : 'a t list) (point : Vector2.t) (sounds : Sounds.t) =
  let button = List.find_opt (contain point) bvlst in
  let button_sound = Sounds.find sounds Sounds.button_click in
  Option.iter (fun _ -> Sounds.can_play_sound button_sound) button;
  Option.map (fun b -> b.action) button

let draw_button_wcolor button color =
  draw (fun _ -> Raygui.set_style (Button `Base_color_normal) color) button
