open Raylib
open Views
open Viewcollection
open Models

module Gamecontroller :
  Controller.Controller
    with type init_params = Game.t * Gameview.t
    with type run_result = Collectibles.t * bool = struct
  type t = { game : Game.t; view : Gameview.t }
  type init_params = Game.t * Gameview.t
  type run_result = Collectibles.t * bool

  let init (game, gameview) = { game; view = gameview }

  let rec loop (gc : t) textures sounds musics music =
    if window_should_close () then (Collectibles.init (), false)
    else
      let gv = gc.view in
      (* update the game's view *)
      Gameview.draw gv (gc.game, textures);
      let action = Gameview.handle_event gv sounds in
      match action with
      | Menu -> (Collectibles.init (), false)
      | Help_4 ->
          let hc = Helpcontroller.Helpcontroller.init (4, Musics.ingame) in
          Helpcontroller.Helpcontroller.run hc textures sounds musics;
          Musics.can_update music;
          loop gc textures sounds musics music
      | Help_5 ->
          let hc = Helpcontroller.Helpcontroller.init (5, Musics.ingame) in
          Helpcontroller.Helpcontroller.run hc textures sounds musics;
          Musics.can_update music;
          loop gc textures sounds musics music
      | _ -> (
          let new_gc = handle_action action gc textures sounds music in
          match handle_end new_gc textures sounds musics with
          | 0 ->
              ( Collectibles.increase_silver_coins
                  (Collectibles.increase_copper_coins (Collectibles.init ()) 30)
                  10,
                true (*the amount is only for test*) )
          | 1 -> (Collectibles.init (), false)
          | _ ->
              Musics.can_update music;
              loop new_gc textures sounds musics music)

  and handle_end new_gc textures sounds musics =
    if Game.has_won new_gc.game then (
      let ec =
        Endgamecontroller.Endgamecontroller.init
          (Game.get_goals new_gc.game, Game.Won)
      in
      Endgamecontroller.Endgamecontroller.run ec textures sounds musics;
      0)
    else if Game.has_lost new_gc.game then (
      let ec =
        Endgamecontroller.Endgamecontroller.init
          (Game.get_goals new_gc.game, Game.Lost)
      in
      Endgamecontroller.Endgamecontroller.run ec textures sounds musics;
      1)
    else 2

  and handle_action action gc textures sounds music =
    let gv = gc.view in
    match action with
    | UpdateGame ->
        (* update the game with coordinate stack *)
        let new_game =
          let g, coords = Game.update gc.game in
          (* Get the new game and coordinates of destructed cases *)
          let sound_opt = Sounds.find sounds Sounds.tiles_update in
          Musics.can_update music;
          Gameview.draw gv (g, textures);
          let rec fill_loop g = function
            (* Loop to refill progressively the board *)
            | [] -> Game.clear_coordinate_stack g
            | coords ->
                Unix.sleepf 0.05;
                let g, coords = Game.fill_game_board g coords in
                Musics.can_update music;
                Sounds.can_play_sound sound_opt;
                Gameview.draw gv (g, textures);
                fill_loop g coords
          in
          fill_loop g coords
        in
        let new_gameview = gv in
        { view = new_gameview; game = new_game }
    | UpdateCoordinateStack coord ->
        (* update of the coordinate stack *)
        let stack_length = Game.get_coordinate_stack_length gc.game in
        let new_game = Game.update_coordinate_stack coord gc.game in
        let new_stack_length = Game.get_coordinate_stack_length new_game in
        (if stack_length < new_stack_length then
           let sound_opt = Sounds.find sounds Sounds.tile_touch in
           Sounds.can_play_sound sound_opt);
        { gc with game = new_game }
    | None -> gc
    | _ -> failwith "unreachable"

  (* Fonction principale *)
  let run gc textures sounds musics =
    let music = Musics.find_with_reset musics Musics.ingame in
    let collectibles = loop gc textures sounds musics music in
    Musics.can_stop music;
    collectibles
end
