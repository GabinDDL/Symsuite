open Raylib
open Raygui

type 'a buttonview = {
  rect : Rectangle.t;
  text : string;
  action : 'a;
  color : Color.t;
}

let init_buttonview pos_x pos_y width height text action =
  {
    rect =
      Rectangle.create (float pos_x) (float pos_y) (float width) (float height);
    text;
    action;
    color = Color.gray;
  }

let contain (point : Vector2.t) (bv : 'a buttonview) =
  check_collision_point_rec point bv.rect

let draw _ (bv : 'a buttonview) =
  if button bv.rect bv.text then
    trace_log (TraceLogLevel.to_int TraceLogLevel.Info) "test raygui "
  else ()

let draw_buttons (bvlst : 'a buttonview list) textures =
  List.iter (draw textures) bvlst

let trigger_buttons (bvlst : 'a buttonview list) (point : Vector2.t) =
  let button = List.find (contain point) bvlst in
  button.action
