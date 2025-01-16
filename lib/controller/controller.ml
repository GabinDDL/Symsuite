open Raylib
open View.Gameview
open View.Boardview
open Tile
open Element
open Case

type gamecontroller = { board : int array array; view : gameview }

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

(* Fonction principale *)
let run =
  let screen_width = 500 in
  let screen_height = 800 in
  let grid_width = 500 in
  let grid_height = 500 in
  let grid_size = 7 in
  let grid_pos_x = 0 in
  let grid_pos_y = 300 in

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
  let board = generate_board grid_size in
  let lst_coord = [] in

  let boardview =
    init_boardview grid_pos_x grid_pos_y grid_width grid_height grid_size
      Color.black board lst_coord
  in
  let gameview = init_gameview screen_width screen_width boardview in

  render gameview textures;

  (* Lancer la boucle principale *)
  loop gameview textures;

  (* Libérer les textures *)
  Array.iter unload_texture textures;

  close_window ()
(*
and 
let main_loop gamecontroller = 
  let action =  loop 0 300 grid_width grid_height grid_size textures board lst_coord
  screen_width screen_height in ()*)
