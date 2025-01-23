open Raylib

type 'a buttonview = { rect : Rectangle.t; action : 'a; color : Color.t }

let init_buttonview pos_x pos_y width height action =
  {
    rect =
      Rectangle.create (float pos_x) (float pos_y) (float width) (float height);
    action;
    color = Color.black;
  }

let draw_button _ (bv : 'a buttonview) = draw_rectangle_rec bv.rect bv.color

let draw_buttons (bvlst : 'a buttonview list) textures =
  List.iter (draw_button textures) bvlst

let button_contain (point : Vector2.t) (bv : 'a buttonview) =
  check_collision_point_rec point bv.rect

let trigger_buttons (bvlst : 'a buttonview list) (point : Vector2.t) =
  let button = List.find (button_contain point) bvlst in
  button.action
