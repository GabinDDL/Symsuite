open Raylib
open Models.Coordinate
open Boardview
open Buttonview

type gameview_action =
  | UpdateGame
  | UpdateCoordinateStack of coordinate
  | Menu
  | None

type gameview = {
  screen_width : int;
  screen_height : int;
  buttons : gameview_action buttonview list;
  board : boardview;
}

let init_gameview screen_width screen_height boardview =
  let button1 =
    init_buttonview (screen_width - 100) 20 100 100 "#40#Test button" Menu
  in
  let button2 =
    init_buttonview (screen_width - 210) 20 100 100 "#23#Test button2" None
  in
  {
    screen_width;
    screen_height;
    buttons = [ button1; button2 ];
    board = boardview;
  }

let draw_background (_ : gameview) textures =
  let texture = textures.(5) in
  draw_texture_ex texture (Vector2.create 0. 20.) 0. 1. Color.white

let draw (gv : gameview) textures =
  begin_drawing ();
  clear_background Color.raywhite;
  draw_background gv textures;
  Boardview.draw gv.board textures;
  draw_buttons gv.buttons textures;
  end_drawing ()

let handle_event (gv : gameview) =
  let mouse_x = get_mouse_x () in
  let mouse_y = get_mouse_y () in
  let cell_width = gv.board.width / gv.board.grid_size in
  let cell_height = gv.board.height / gv.board.grid_size in
  let grid_x = (mouse_x - gv.board.pos_x) / cell_width in
  let grid_y = (mouse_y - gv.board.pos_y) / cell_height in
  let s =
    Printf.sprintf " mouse pos : %d %d grid_pos : %d %d " mouse_x mouse_y grid_x
      grid_y
  in
  draw_text s 0 0 20 Color.red;

  if is_mouse_button_down MouseButton.Left && mouse_y > gv.board.pos_y then
    UpdateCoordinateStack { x = grid_x; y = grid_y }
  else if is_mouse_button_released MouseButton.Left then
    if mouse_y > gv.board.pos_y then UpdateGame
    else
      try
        trigger_buttons gv.buttons
          (Vector2.create (float mouse_x) (float mouse_y))
      with _ -> None
  else None
