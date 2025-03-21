open Raylib
open Models
open Views.Viewcollection

module Menucontroller :
  Controller.Controller with type init_params = unit with type run_result = unit =
struct
  type t = {
    player : Player.t;
    level_pointer : int;
    levels : Game.profile list;
    view : Menuview.t;
  }

  type init_params = unit
  type run_result = unit

  let max_nb_moves = 100
  let init_default_nbmoves () = 30

  let parse_nb_moves nb =
    if nb > max_nb_moves then Result.error "Nbmoves is upper to max"
    else Result.ok nb

  let init_nbmoves level =
    let nbmoves = Fileparser.Parser.get_level_nbmoves level in
    let nbmoves = Result.bind nbmoves (fun nb -> parse_nb_moves nb) in
    match nbmoves with
    | Result.Ok nb -> nb
    | Result.Error s ->
        Format.fprintf Format.err_formatter "%s\n" s;
        Format.fprintf Format.err_formatter
          "Initialising default nbmoves level...\n";
        Format.pp_print_flush Format.err_formatter ();
        init_default_nbmoves ()

  let test_game_profile_lst () =
    let board = Board.init 1 in
    let goals =
      Goals.init ~element:[ (Fire, 2); (Leaf, 3) ] ~destructible:2 ()
    in
    let nb_moves = init_nbmoves 1 in
    let enemies = Enemy.init_enemies 1 in
    let game_content = Game.init_content board enemies goals nb_moves in

    let game_profile_1 = Game.init_profile 1 "Level1" game_content in
    let game_profile_2 = Game.init_profile 2 "Level2" game_content in
    let game_profile_3 = Game.init_profile 3 "Level3" game_content in
    [ game_profile_1; game_profile_2; game_profile_3 ]

  let init () =
    let levels = test_game_profile_lst () in
    let level_pointer = 0 in

    let mv = Menuview.init () in
    let player = Player.init "Bob" in
    let allies_profile =
      [
        Ally.init_profile "Iris" Brute Water (Explosion Horizontal) 5;
        Ally.init_profile "Amazone" Multiple Fire (Transform Vertical) 5;
        Ally.init_profile "Aries" Multiple Leaf (Explosion Cross) 5;
        Ally.init_profile "Apollon" Multiple Light (Transform Square) 5;
        Ally.init_profile "Hades" Multiple Dark (Transform Cross) 5;
      ]
    in
    let player =
      List.fold_left
        (fun acc a -> Result.value ~default:acc (Player.add_ally acc a))
        player allies_profile
    in
    { player; level_pointer; levels; view = mv }

  let init_gamecontroller_test player =
    let board = Board.init 1 in
    let goals =
      Goals.init ~element:[ (Fire, 2); (Leaf, 3) ] ~destructible:2 ()
    in
    let nb_moves = 30 in
    let enemy1 = Enemy.init "miaou" Boss Leaf None 30 in
    let game_content = Game.init_content board [ enemy1 ] goals nb_moves in

    let player_ingame = Player.init_ingame_content player in
    let game = Game.init game_content player_ingame in
    let gameview = Gameview.default () in
    Gamecontroller.Gamecontroller.init (game, gameview)

  let get_gamecontroller_from_level_pointer levels level_pointer player =
    try
      let game_content =
        Game.get_content_from_profile (List.nth levels level_pointer)
      in
      let player_ingame = Player.init_ingame_content player in
      let game = Game.init game_content player_ingame in
      let gameview = Gameview.default () in
      Gamecontroller.Gamecontroller.init (game, gameview)
    with _ -> init_gamecontroller_test player

  let rec loop (mc : t) (textures : Texture.t array) =
    if window_should_close () then ()
    else
      let mv = mc.view in
      Menuview.draw mv (mc.player, mc.level_pointer, mc.levels, textures);
      let action = Menuview.handle_event mv in
      match action with
      | Menuview.Play ->
          let won_collectibles =
            Gamecontroller.Gamecontroller.run
              (get_gamecontroller_from_level_pointer mc.levels mc.level_pointer
                 mc.player)
          in
          let new_player =
            Player.increase_collectibles mc.player won_collectibles
          in
          let new_mc = { mc with player = new_player } in
          loop new_mc textures
      | Menuview.Next ->
          let new_level_pointer =
            if mc.level_pointer < List.length mc.levels - 1 then
              mc.level_pointer + 1
            else mc.level_pointer
          in
          let new_mc = { mc with level_pointer = new_level_pointer } in
          loop new_mc textures
      | Menuview.Previous ->
          let new_level_pointer =
            if mc.level_pointer > 0 then mc.level_pointer - 1
            else mc.level_pointer
          in
          let new_mc = { mc with level_pointer = new_level_pointer } in
          loop new_mc textures
      | Menuview.Allies ->
          let new_player =
            Alliesmanagementcontroller.Alliesmanagementcontroller.run
              (Alliesmanagementcontroller.Alliesmanagementcontroller.init
                 mc.player)
          in
          let new_mc = { mc with player = new_player } in

          loop new_mc textures
      | Menuview.Add_Coins ->
          let new_collectibles =
            Collectibles.increase_silver_coins
              (Collectibles.increase_copper_coins (Collectibles.init ()) 60)
              60
          in
          let new_player =
            Player.increase_collectibles mc.player new_collectibles
          in

          let new_mc = { mc with player = new_player } in

          loop new_mc textures
      | _ -> loop mc textures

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
