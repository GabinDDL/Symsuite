open Raylib
open Coordinate
open Boardview
open Buttonview
open Case
open Element
open Tile

type gameview = {
  screen_width : int;
  screen_height : int;
  buttons : buttonview list;
  board : boardview;
}

type gameview_action = UpdateBoard | UpdateCoordinateStack


let init_gameview screen_width screen_height boardview =
  { screen_width; screen_height; buttons = []; board = boardview }
  
(* Générer un plateau aléatoire *)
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

(* Boucle principale *)
let rec loop (gv : gameview) textures =
  if window_should_close () then ()
  else (
    (* maj de l'affichage *)
    render gv textures;
    handle_event loop gv textures)

and handle_event loop (gv : gameview) textures =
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
    let new_lst_coord = { x = grid_x; y = grid_y } :: gv.board.lst_coord in
    let new_gameview =
      { gv with board = { gv.board with lst_coord = new_lst_coord } }
    in
    loop new_gameview textures (* gestion des evenements *)
  else if is_mouse_button_released MouseButton.Left && mouse_y > 300 then
    (* exemple randomize le plateau *)
    (* ici demande une update game par selon ou on clique *)
    let lst_coord = [] in
    let new_board = generate_board gv.board.grid_size in
    let new_gameview =
      { gv with board = { gv.board with board = new_board; lst_coord } }
    in
    loop new_gameview textures
  else loop gv textures

