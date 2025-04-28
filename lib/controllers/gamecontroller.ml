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
      | Help_4 ->
          let hc = Helpcontroller.Helpcontroller.init 4 in
          Helpcontroller.Helpcontroller.run hc textures;
          loop gc textures
      | Help_5 ->
          let hc = Helpcontroller.Helpcontroller.init 5 in
          Helpcontroller.Helpcontroller.run hc textures;
          loop gc textures
      | _ -> (
          let new_gc = handle_action action gc textures in
          match handle_end new_gc textures with
          | 0 ->
              ( Collectibles.increase_silver_coins
                  (Collectibles.increase_copper_coins (Collectibles.init ()) 30)
                  10,
                true (*the amount is only for test*) )
          | 1 -> (Collectibles.init (), false)
          | _ -> loop new_gc textures)

  and handle_end new_gc textures =
    if Game.has_won new_gc.game then (
      let ec =
        Endgamecontroller.Endgamecontroller.init
          (Game.get_goals new_gc.game, Game.Won)
      in
      Endgamecontroller.Endgamecontroller.run ec textures;
      0)
    else if Game.has_lost new_gc.game then (
      let ec =
        Endgamecontroller.Endgamecontroller.init
          (Game.get_goals new_gc.game, Game.Lost)
      in
      Endgamecontroller.Endgamecontroller.run ec textures;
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
    | None -> gc
    | _ -> failwith "unreachable"

  (* Fonction principale *)
  let run gc textures =
    let collectibles = loop gc textures in
    collectibles
end
