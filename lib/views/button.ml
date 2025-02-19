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

let draw _ (bv : 'a t) =
  if button bv.rect bv.text then
    trace_log (TraceLogLevel.to_int TraceLogLevel.Info) "test raygui "
  else ()

let draw_list (bvlst : 'a t list) textures = List.iter (draw textures) bvlst

let trigger_list (bvlst : 'a t list) (point : Vector2.t) =
  let button = List.find (contain point) bvlst in
  button.action
