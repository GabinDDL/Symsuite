open Raylib
open Coordinate
open Boardview
open Buttonview

type gameview = {
  screen_width : int;
  screen_height : int;
  buttons : buttonview list;
  board : boardview;
}

type gameview_action = UpdateBoard | UpdateCoordinateStack

(* Générer un plateau aléatoire *)
let generate_board grid_size textures =
  Array.init grid_size (fun _ ->
      Array.init grid_size (fun _ -> Random.int (Array.length textures)))

let render grid_pos_x grid_pos_y grid_width grid_height grid_size textures board
    lst_coord =
  begin_drawing ();
  clear_background Color.raywhite;
  draw_grid grid_pos_x grid_pos_y grid_width grid_height grid_size Color.black;
  draw_board grid_pos_x grid_pos_y grid_width grid_height grid_size textures
    board lst_coord;
  end_drawing ()

(* Boucle principale *)
let rec loop grid_pos_x grid_pos_y grid_width grid_height grid_size textures
    board lst_coord screen_width screen_height =
  if window_should_close () then ()
  else (
    (* maj de l'affichage *)
    render grid_pos_x grid_pos_y grid_width grid_height grid_size textures board
      lst_coord;
    handle_event loop grid_pos_x grid_pos_y grid_width grid_height grid_size
      textures board lst_coord screen_width screen_height)

and handle_event loop grid_pos_x grid_pos_y grid_width grid_height grid_size
    textures board lst_coord screen_width screen_height =
  let mouse_x = get_mouse_x () in
  let mouse_y = get_mouse_y () in
  let cell_width = grid_width / grid_size in
  let cell_height = grid_height / grid_size in
  let grid_x = (mouse_x - grid_pos_x) / cell_width in
  let grid_y = (mouse_y - grid_pos_y) / cell_height in
  let s =
    Printf.sprintf " mouse pos : %d %d grid_pos : %d %d " mouse_x mouse_y grid_x
      grid_y
  in
  draw_text s 0 0 20 Color.black;
  if is_mouse_button_down MouseButton.Left && mouse_y > 300 then
    let new_lst_coord = { x = grid_x; y = grid_y } :: lst_coord in
    loop grid_pos_x grid_pos_y grid_width grid_height grid_size textures board
      new_lst_coord screen_width screen_height (* gestion des evenements *)
  else if is_mouse_button_released MouseButton.Left && mouse_y > 300 then
    (* exemple randomize le plateau *)
    (* ici demande une update game par selon ou on clique *)
    let lst_coord = [] in
    let new_board = generate_board grid_size textures in
    loop grid_pos_x grid_pos_y grid_width grid_height grid_size textures
      new_board lst_coord screen_width screen_height
  else
    loop grid_pos_x grid_pos_y grid_width grid_height grid_size textures board
      lst_coord screen_width screen_height
