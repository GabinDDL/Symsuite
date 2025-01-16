open Raylib
open View.Gameview
open View.Boardview

type gamecontroller = { board : int array array; view : gameview }

(* Générer un plateau aléatoire *)
let generate_board grid_size textures =
  Array.init grid_size (fun _ ->
      Array.init grid_size (fun _ -> Random.int (Array.length textures)))

(* Fonction principale *)
let run =
  let screen_width = 500 in
  let screen_height = 800 in
  let grid_width = 500 in
  let grid_height = 500 in
  let grid_size = 7 in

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
    |]
  in

  (* aleatoire pour le teste *)
  let board = generate_board grid_size textures in
  let lst_coord = [] in
  begin_drawing ();
  clear_background Color.raywhite;
  draw_grid 0 300 grid_width grid_height grid_size Color.black;
  draw_board 0 300 grid_width grid_height grid_size textures board lst_coord;
  end_drawing ();

  (* Lancer la boucle principale *)
  loop 0 300 grid_width grid_height grid_size textures board lst_coord
    screen_width screen_height;

  (* Libérer les textures *)
  Array.iter unload_texture textures;

  close_window ()
