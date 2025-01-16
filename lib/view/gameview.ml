open Raylib
open Mod.Coordinate
open Boardview
open Buttonview
open Mod.Case
open Mod.Element
open Mod.Tile

type gameview = {
  screen_width : int;
  screen_height : int;
  buttons : buttonview list;
  board : boardview;
}

type gameview_action = UpdateGame | UpdateCoordinateStack of coordinate | None

let init_gameview screen_width screen_height boardview =
  { screen_width; screen_height; buttons = []; board = boardview }

(* Generate a random board for the test *)
let generate_board grid_size =
  Array.init grid_size (fun _ ->
      Array.init grid_size (fun _ ->
          let random = Random.int 5 in
          match random with
          | 0 -> Tile (init_tile Leaf None)
          | 1 -> Tile (init_tile Dark None)
          | 2 -> Tile (init_tile Light None)
          | 3 -> Tile (init_tile Water None)
          | _ -> Tile (init_tile Fire None)))

let render (gv : gameview) textures =
  begin_drawing ();
  clear_background Color.raywhite;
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
  draw_text s 0 0 20 Color.black;
  if is_mouse_button_down MouseButton.Left && mouse_y > 300 then
    UpdateCoordinateStack { x = grid_x; y = grid_y }
  else if is_mouse_button_released MouseButton.Left && mouse_y > 300 then
    UpdateGame
  else None
