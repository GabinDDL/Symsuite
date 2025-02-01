open Raylib
open Models.Tile
open Models.Element
open Models.Case
open Models.Goal
open Models.Coordinate
open Views

type gamecontroller = {
  board : case array array;
  goals : goal list;
  view : Gameview.gameview;
}

let init_gamecontroller board goals gameview = { board; goals; view = gameview }

(* Generate a random board for the tests *)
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

let rec loop (gc : gamecontroller) textures =
  if window_should_close () then ()
  else
    let gv = gc.view in
    (* maj de l'affichage *)
    Gameview.draw gv textures;
    let action = Gameview.handle_event gv in
    handle_action action gc textures

and handle_action action gc textures =
  let gv = gc.view in
  match action with
  | UpdateGame ->
      (* do update_game *)
      let lst_coord = [] in
      let new_board = generate_board gv.board.grid_size in
      let new_goals = gc.goals in
      let new_gameview =
        { gv with board = { gv.board with board = new_board; lst_coord } }
      in
      let new_gamecontroller =
        { view = new_gameview; board = new_board; goals = new_goals }
      in
      loop new_gamecontroller textures
  | UpdateCoordinateStack coord ->
      (* do update coordinate stack *)
      let new_lst_coord = { x = coord.x; y = coord.y } :: gv.board.lst_coord in
      let new_gameview =
        { gv with board = { gv.board with lst_coord = new_lst_coord } }
      in
      let new_gamecontroller = { gc with view = new_gameview } in
      loop new_gamecontroller textures
  | Menu ->
      trace_log (TraceLogLevel.to_int TraceLogLevel.Info) "TODO MENU ";
      (*print a message in the terminal *)
      loop gc textures
  (*temporary*)
  | None -> loop gc textures

(* Fonction principale *)
let run =
  let screen_width = 500 in
  let screen_height = 800 in
  let grid_width = screen_width in
  let grid_height = 360 in
  let grid_size = 7 in
  let grid_pos_x = 0 in
  let grid_pos_y = screen_height - grid_height in

  init_window screen_width screen_height "Grille 7x7 en Raylib";
  set_target_fps 60;

  (* Charger les textures *)
  let textures =
    [|
      load_texture "resources/ui/leaf.png";
      load_texture "resources/ui/light.png";
      load_texture "resources/ui/water.png";
      load_texture "resources/ui/fire.png";
      load_texture "resources/ui/dark.png";
      load_texture "resources/ui/forest.jpg";
      load_texture "resources/ui/wood_texture.jpg";
      load_texture "resources/ui/pause.png";
    |]
  in

  (* aleatoire pour le teste *)
  let board = generate_board grid_size in
  let goals = [ ElementGoal (Fire, 2) ] in
  let lst_coord = [] in

  let boardview =
    Boardview.init_boardview grid_pos_x grid_pos_y grid_width grid_height
      grid_size Color.black board lst_coord
  in
  let gameview = Gameview.init_gameview screen_width screen_width boardview in
  let gamecontroller = init_gamecontroller board goals gameview in

  (* Lancer la boucle principale *)
  loop gamecontroller textures;

  (* Libérer les textures *)
  Array.iter unload_texture textures;

  close_window ()
