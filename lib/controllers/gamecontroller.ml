open Raylib
open Views.Viewcollection
open Models

module Gamecontroller :
  Controller.Controller
    with type init_params = Game.t * Gameview.t
    with type run_result = Collectibles.t * bool = struct
  type t = { game : Game.t; view : Gameview.t }
  type init_params = Game.t * Gameview.t
  type run_result = Collectibles.t * bool

  let init (game, gameview) = { game; view = gameview }

  let rec loop (gc : t) textures =
    if window_should_close () then (Collectibles.init (), false)
    else
      let gv = gc.view in
      (* update the game's view *)
      Gameview.draw gv (gc.game, textures);
      let action = Gameview.handle_event gv in
      match action with
      | Menu -> (Collectibles.init (), false)
      | _ -> (
          let new_gc = handle_action action gc textures in
          match handle_end new_gc with
          | 0 ->
              ( Collectibles.increase_silver_coins
                  (Collectibles.increase_copper_coins (Collectibles.init ()) 60)
                  60,
                true (*the amount is only for test*) )
          | 1 -> (Collectibles.init (), false)
          | _ -> loop new_gc textures)

  and handle_end new_gc =
    if Game.has_won new_gc.game then (
      let ec =
        Endgamecontroller.Endgamecontroller.init
          (Game.get_goals new_gc.game, Game.Won)
      in
      Endgamecontroller.Endgamecontroller.run ec;
      0)
    else if Game.has_lost new_gc.game then (
      let ec =
        Endgamecontroller.Endgamecontroller.init
          (Game.get_goals new_gc.game, Game.Lost)
      in
      Endgamecontroller.Endgamecontroller.run ec;
      1)
    else 2

  and handle_action action gc textures =
    let gv = gc.view in
    match action with
    | UpdateGame ->
        (* update the game with coordinate stack *)
        let new_game =
          let g, coords = Game.update gc.game in
          (* Get the new game and coordinates of destructed cases *)
          Gameview.draw gv (g, textures);
          let rec fill_loop g = function
            (* Loop to refill progressively the board *)
            | [] -> Game.clear_coordinate_stack g
            | coords ->
                Unix.sleepf 0.1;
                let g, coords = Game.fill_game_board g coords in
                Gameview.draw gv (g, textures);
                fill_loop g coords
          in
          fill_loop g coords
        in
        let new_gameview = gv in
        { view = new_gameview; game = new_game }
    | UpdateCoordinateStack coord ->
        (* update of the coordinate stack *)
        let new_game = Game.update_coordinate_stack coord gc.game in
        { gc with game = new_game }
    | Menu -> failwith "Menu"
    | None -> gc

  (* Fonction principale *)
  let run gc =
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
        load_texture "resources/ui/landscape.png";
        (*5*)
        load_texture "resources/ui/wood_texture.jpg";
        (*6*)
        load_texture "resources/ui/pause.png";
        (*7*)
        load_texture "resources/ui/obstacle.png";
        (*8*)
        load_texture "resources/ui/leaf_basic_enemy.png";
        (*9*)
        load_texture "resources/ui/leaf_boss_enemy.png";
        (*10*)
        load_texture "resources/ui/light_basic_enemy.png";
        (*11*)
        load_texture "resources/ui/light_boss_enemy.png";
        (*12*)
        load_texture "resources/ui/water_basic_enemy.png";
        (*13*)
        load_texture "resources/ui/water_boss_enemy.png";
        (*14*)
        load_texture "resources/ui/fire_basic_enemy.png";
        (*15*)
        load_texture "resources/ui/fire_boss_enemy.png";
        (*16*)
        load_texture "resources/ui/dark_basic_enemy.png";
        (*17*)
        load_texture "resources/ui/dark_boss_enemy.png";
        (*18*)
        load_texture "resources/ui/leaf_explosion_booster.png";
        (*19*)
        load_texture "resources/ui/leaf_transform_booster.png";
        (*20*)
        load_texture "resources/ui/light_explosion_booster.png";
        (*21*)
        load_texture "resources/ui/light_transform_booster.png";
        (*22*)
        load_texture "resources/ui/water_explosion_booster.png";
        (*23*)
        load_texture "resources/ui/water_transform_booster.png";
        (*24*)
        load_texture "resources/ui/fire_explosion_booster.png";
        (*25*)
        load_texture "resources/ui/fire_transform_booster.png";
        (*26*)
        load_texture "resources/ui/dark_explosion_booster.png";
        (*27*)
        load_texture "resources/ui/dark_transform_booster.png";
        (*28*)
        load_texture "resources/ui/horizontal_zone.png";
        (*29*)
        load_texture "resources/ui/vertical_zone.png";
        (*30*)
        load_texture "resources/ui/cross_zone.png";
        (*31*)
        load_texture "resources/ui/square_zone.png";
        (*32*)
        load_texture "resources/ui/leaf_ally.png";
        (*33*)
        load_texture "resources/ui/light_ally.png";
        (*34*)
        load_texture "resources/ui/water_ally.png";
        (*35*)
        load_texture "resources/ui/fire_ally.png";
        (*36*)
        load_texture "resources/ui/dark_ally.png";
        (*37*)
      |]
    in

    let collectibles = loop gc textures in

    Array.iter unload_texture textures;
    collectibles
end
