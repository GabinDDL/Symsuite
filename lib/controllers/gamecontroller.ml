open Raylib
open Models.Element
open Models.Game
open Views

type gamecontroller = { game : game; view : Gameview.gameview }

let init_gamecontroller game gameview = { game; view = gameview }

let rec loop (gc : gamecontroller) textures =
  if window_should_close () then ()
  else
    let gv = gc.view in
    (* maj de l'affichage *)
    Gameview.draw gv gc.game textures;
    let action = Gameview.handle_event gv in
    let new_gc = handle_action action gc textures in
    (* TODO View for win and lose *)
    if has_won new_gc.game then Format.printf "Win !\n"
    else if has_lost new_gc.game then Format.printf "Lost...\n"
    else loop new_gc textures

and handle_action action gc textures =
  let gv = gc.view in
  match action with
  | UpdateGame ->
      (* update the game with coordina stack *)
      let new_game =
        let g, coords = update_game gc.game in
        (* Get the new game and coordinates of destructed cases *)
        Gameview.draw gv g textures;
        let rec fill_loop g = function
          (* Loop to refill progressively the board *)
          | [] -> { g with coordinate_stack = [] }
          | coords ->
              Unix.sleepf 0.1;
              let g, coords = fill_game_board g coords in
              Gameview.draw gv g textures;
              fill_loop g coords
        in
        fill_loop g coords
      in
      let new_gameview = gv in
      { view = new_gameview; game = new_game }
  | UpdateCoordinateStack coord ->
      (* update of the coordinate stack *)
      let new_game = update_coordinate_stack coord gc.game in
      { gc with game = new_game }
  | Menu ->
      trace_log (TraceLogLevel.to_int TraceLogLevel.Info) "TODO MENU ";
      (*print a message in the terminal *)
      gc
  (*temporary*)
  | None -> gc

(* Fonction principale *)
let run =
  Random.self_init ();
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
      (*0*)
      load_texture "resources/ui/light.png";
      (*1*)
      load_texture "resources/ui/water.png";
      (*2*)
      load_texture "resources/ui/fire.png";
      (*3*)
      load_texture "resources/ui/dark.png";
      (*4*)
      load_texture "resources/ui/forest.jpg";
      (*5*)
      load_texture "resources/ui/wood_texture.jpg";
      (*6*)
      load_texture "resources/ui/pause.png";
      (*7*)
      load_texture "resources/ui/obstacle.png";
      (*8*)
    |]
  in

  (* aleatoire pour le teste *)
  let board =
    Models.Board.init 1 (Models.Board.init_dimension grid_size grid_size)
  in
  let goals =
    Models.Goals.init ~element:[ (Fire, 2); (Leaf, 3) ] ~destructible:2 ()
  in
  let nb_moves = 8 in
  let enemy1 = Models.Enemy.init "miaou" Boss Leaf None 30 in
  let game_content = init_game_content board [ enemy1 ] goals nb_moves in
  let player = Models.Player.init "Bob" in
  let allies_profile =
    [
      Models.Ally.init_profile "Iris" Brute Water (Explosion Horizontal) 20;
      Models.Ally.init_profile "Amazone" Multiple Fire (Explosion Horizontal) 20;
      Models.Ally.init_profile "Aries" Multiple Leaf (Explosion Horizontal) 20;
      Models.Ally.init_profile "Apollon" Multiple Light (Explosion Horizontal)
        20;
    ]
  in
  let player =
    List.fold_left
      (fun acc a -> Result.value ~default:acc (Models.Player.add_ally acc a))
      player allies_profile
  in
  let player_ingame = Models.Player.init_ingame_content player in
  let game = init_game game_content player_ingame in
  let boardview =
    Boardview.init_boardview grid_pos_x grid_pos_y grid_width grid_height
      grid_size Color.black
  in
  let goalsview = Goalsview.init_goalsview 0 30 15 in
  let nbmovesview = Nbmovesview.init_nbmovesview (screen_width - 200) 100 in
  let enemiesview = Enemiesview.init_enemiesview 120 150 20 in
  let alliesview = Alliesview.init_alliesview 30 390 15 in
  let button1 =
    Button.init_button (screen_width - 100) 20 100 60 "#40#Test button"
      Gameview.Menu
  in
  let button2 =
    Button.init_button (screen_width - 210) 20 100 60 "#23#Test button2"
      Gameview.None
  in
  let buttons = [ button1; button2 ] in
  let gameview =
    Gameview.init_gameview screen_width screen_width boardview goalsview
      nbmovesview enemiesview alliesview buttons
  in
  let gamecontroller = init_gamecontroller game gameview in

  (* Lancer la boucle principale *)
  loop gamecontroller textures;

  (* Libérer les textures *)
  Array.iter unload_texture textures;

  close_window ()
