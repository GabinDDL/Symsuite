open Raylib
open Models
open Views
open Viewcollection

module Menucontroller :
  Controller.Controller
    with type init_params = Player.t
    with type run_result = unit = struct
  type t = {
    player : Player.t;
    level_pointer : int;
    level_max : int;
    view : Menuview.t;
  }

  type init_params = Player.t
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

  let init_level lvl =
    let board = Board.init lvl in
    let goals = Goals.init_goals lvl in
    let nb_moves = init_nbmoves lvl in
    let enemies = Enemy.init_enemies lvl in
    let game_content = Game.init_content board enemies goals nb_moves in
    Game.init_profile lvl ("Level" ^ string_of_int lvl) game_content

  let init (player : Player.t) =
    let level_max = 8 in
    let level_pointer = 1 in

    let mv = Menuview.init () in
    { player; level_pointer; level_max; view = mv }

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

  let get_gamecontroller_from_level_pointer level_pointer player =
    try
      let game_content =
        Game.get_content_from_profile (init_level level_pointer)
      in
      let player_ingame = Player.init_ingame_content player in
      let game = Game.init game_content player_ingame in
      let gameview = Gameview.default () in
      Gamecontroller.Gamecontroller.init (game, gameview)
    with _ -> init_gamecontroller_test player

  let save_game p =
    try
      let oc =
        open_out
          ("resources/save/" ^ Player.get_name (Player.get_profile p) ^ ".ser")
      in
      Marshal.to_channel oc p [];
      close_out oc
    with _ -> ()

  let rec loop (mc : t) textures sounds musics music =
    if window_should_close () then ()
    else
      let mv = mc.view in
      Menuview.draw mv (mc.player, mc.level_pointer, mc.level_max, textures);
      let action = Menuview.handle_event mv sounds in
      match action with
      | Menuview.Play ->
          Musics.can_stop music;
          let won_collectibles, haswon =
            Gamecontroller.Gamecontroller.run
              (get_gamecontroller_from_level_pointer mc.level_pointer mc.player)
              textures sounds musics
          in
          Musics.can_play music;
          let new_player =
            Player.increase_collectibles mc.player won_collectibles
          in
          let new_player =
            if haswon then Player.increase_level new_player else new_player
          in
          save_game new_player;
          let new_mc = { mc with player = new_player } in
          Musics.can_update music;
          loop new_mc textures sounds musics music
      | Menuview.Next ->
          let new_level_pointer =
            if
              mc.level_pointer < mc.level_max
              && Player.get_level mc.player > mc.level_pointer
            then mc.level_pointer + 1
            else mc.level_pointer
          in
          let new_mc = { mc with level_pointer = new_level_pointer } in
          Musics.can_update music;
          loop new_mc textures sounds musics music
      | Menuview.Previous ->
          let new_level_pointer =
            if mc.level_pointer > 1 then mc.level_pointer - 1
            else mc.level_pointer
          in
          let new_mc = { mc with level_pointer = new_level_pointer } in
          Musics.can_update music;
          loop new_mc textures sounds musics music
      | Menuview.Allies ->
          let new_player =
            Alliesmanagementcontroller.Alliesmanagementcontroller.run
              (Alliesmanagementcontroller.Alliesmanagementcontroller.init
                 mc.player)
              textures sounds musics
          in
          save_game new_player;
          let new_mc = { mc with player = new_player } in
          Musics.can_update music;
          loop new_mc textures sounds musics music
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
          Musics.can_update music;
          loop new_mc textures sounds musics music
      | Menuview.Level_Up ->
          Musics.can_update music;
          loop
            { mc with player = Player.increase_level mc.player }
            textures sounds musics music
      | Save ->
          save_game mc.player;
          Musics.can_update music;
          loop mc textures sounds musics music
      | Help_1 ->
          let hc = Helpcontroller.Helpcontroller.init (1, Musics.menus) in
          Helpcontroller.Helpcontroller.run hc textures sounds musics;
          Musics.can_update music;
          loop mc textures sounds musics music
      | Back -> ()
      | _ ->
          Musics.can_update music;
          loop mc textures sounds musics music

  let run (mc : t) textures sounds musics =
    let music = Musics.find musics Musics.menus in
    loop mc textures sounds musics music
end
