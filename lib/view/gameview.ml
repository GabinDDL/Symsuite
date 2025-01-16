open Raylib
open Coordinate

(* Dessiner la grille *)
let draw_grid x_init_pos y_init_pos grid_width grid_height grid_size color =
  let cell_width = grid_width / grid_size in
  let cell_height = grid_height / grid_size in
  for row = 0 to grid_size do
    let y_pos = row * cell_height in
    draw_line x_init_pos (y_pos + y_init_pos) (grid_width + x_init_pos)
      (y_pos + y_init_pos) color
  done;
  for col = 0 to grid_size do
    let x_pos = col * cell_width in
    draw_line (x_pos + x_init_pos) y_init_pos (x_pos + x_init_pos)
      (grid_height + y_init_pos) color
  done

(* Dessiner les textures sur le plateau *)
let draw_board x_init_pos y_init_pos grid_width grid_height grid_size textures
    board lst_coord =
  let cell_width = grid_width / grid_size in
  let cell_height = grid_height / grid_size in
  for col = 0 to grid_size - 1 do
    for row = 0 to grid_size - 1 do
      let x_pos = row * cell_width in
      let y_pos = col * cell_height in
      let texture = textures.(board.(row).(col)) in
      let scale_x =
        float (cell_width * 94 / 100) /. float (Texture.width texture)
      in
      let scale_y =
        float (cell_height * 94 / 100) /. float (Texture.height texture)
      in
      let texture_margin_left = cell_height * 3 / 100 in
      let texture_margin_top = cell_height * 3 / 100 in
      let color =
        match List.mem { x = row; y = col } lst_coord with
        | true -> Color.create 25 25 120 200
        | false -> Color.white
      in
      draw_texture_ex texture
        (Vector2.create
           (float (x_pos + x_init_pos + texture_margin_left))
           (float (y_pos + y_init_pos + texture_margin_top)))
        0.0
        (min scale_x scale_y) (*  (Color.create 255 225 255 255)*)
        color
    done
  done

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
  if is_mouse_button_down MouseButton.Left && (mouse_y > 300)  then
    let new_lst_coord =  { x = grid_x; y = grid_y } :: lst_coord in
    loop grid_pos_x grid_pos_y grid_width grid_height grid_size textures board
      new_lst_coord screen_width screen_height (* gestion des evenements *)
  else if is_mouse_button_released MouseButton.Left && (mouse_y > 300) then
    (* exemple randomize le plateau *)
    (* ici demande une update game par selon ou on clique *)
    let lst_coord = [] in
    let new_board = generate_board grid_size textures in
    loop grid_pos_x grid_pos_y grid_width grid_height grid_size textures
      new_board lst_coord screen_width screen_height
  else
    loop grid_pos_x grid_pos_y grid_width grid_height grid_size textures board
      lst_coord screen_width screen_height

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

  (* aleatoire pour te teste *)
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
