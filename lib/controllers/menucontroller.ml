open Raylib
open Models
open Views.Viewcollection

module Menucontroller :
  Controller.Controller with type init_params = unit with type run_result = unit =
struct
  type t = { view : Menuview.t }
  type init_params = unit
  type run_result = unit

  let init () =
    let mv = Menuview.init () in
    { view = mv }

  let init_gamecontroller_test () =
    let board =
      Board.init 1
        (Board.init_dimension ~height:Config.Globals.grid_size
           ~width:Config.Globals.grid_size ())
    in
    let goals =
      Goals.init ~element:[ (Fire, 2); (Leaf, 3) ] ~destructible:2 ()
    in
    let nb_moves = 30 in
    let enemy1 = Enemy.init "miaou" Boss Leaf None 30 in
    let game_content = Game.init_content board [ enemy1 ] goals nb_moves in
    let player = Player.init "Bob" in
    let allies_profile =
      [
        Ally.init_profile "Iris" Brute Water (Explosion Horizontal) 5;
        Ally.init_profile "Amazone" Multiple Fire (Transform Vertical) 5;
        Ally.init_profile "Aries" Multiple Leaf (Explosion Cross) 5;
        Ally.init_profile "Apollon" Multiple Light (Transform Square) 5;
      ]
    in
    let player =
      List.fold_left
        (fun acc a -> Result.value ~default:acc (Player.add_ally acc a))
        player allies_profile
    in
    let player_ingame = Player.init_ingame_content player in
    let game = Game.init game_content player_ingame in
    let boardview =
      Boardview.init
        ( Config.Globals.grid_pos_x,
          Config.Globals.grid_pos_y,
          Config.Globals.grid_width,
          Config.Globals.grid_height,
          Config.Globals.grid_size,
          Color.black )
    in
    let goalsview = Goalsview.init (2, 30, 20) in
    let nbmovesview =
      Nbmovesview.init (Config.Globals.screen_width - 200, 70)
    in
    let enemiesview = Enemiesview.init (120, 150, 20) in
    let alliesview = Alliesview.init (30, 370, 15) in

    let gameview =
      Gameview.init (boardview, goalsview, nbmovesview, enemiesview, alliesview)
    in
    Gamecontroller.Gamecontroller.init (game, gameview)

  let rec loop (mc : t) (textures : Texture.t array) =
    if window_should_close () then ()
    else
      let mv = mc.view in
      Menuview.draw mv textures;
      let action = Menuview.handle_event mv in
      match action with
      | Menuview.Play ->
          Gamecontroller.Gamecontroller.run (init_gamecontroller_test ());
          loop mc textures
      | Menuview.None -> loop mc textures

  let run (mc : t) =
    Random.self_init ();
    Raylib.set_trace_log_level None;
    init_window Config.Globals.screen_width Config.Globals.screen_height
      "Symsuite";
    set_target_fps 60;
    let textures = [| load_texture "resources/ui/landscape.png" |] in
    loop mc textures;
    Array.iter unload_texture textures
end
