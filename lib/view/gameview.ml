open Raylib
open Mod.Coordinate
open Boardview
open Buttonview

type gameview = {
  screen_width : int;
  screen_height : int;
  buttons : buttonview list;
  board : boardview;
}

type gameview_action = UpdateGame | UpdateCoordinateStack of coordinate | None

let init_gameview screen_width screen_height boardview =
  { screen_width; screen_height; buttons = []; board = boardview }

let draw_background (_: gameview) textures =
  let texture = textures.(5) in
  draw_texture_ex texture (Vector2.create 0. 20.) 0. 
  1. Color.white

let render (gv : gameview) textures =
  begin_drawing ();
  clear_background Color.raywhite;
  draw_background gv textures;
  draw_grid gv.board;
  draw_board gv.board textures;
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
  else if is_mouse_button_released MouseButton.Left && mouse_y > gv.board.pos_y
  then UpdateGame
  else None
