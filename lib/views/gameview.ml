open Raylib
open Models

module type S = sig
  type action =
    | UpdateGame
    | UpdateCoordinateStack of Coordinate.t
    | Menu
    | Help_4
    | Help_5
    | None
        (** type used to connect the view and the controller
            - [UpdateGame] : asked to the controller to update the game
            - [UpdatecoordinateStack] : asked to the controller to update the
              coordinate stack
            - [Menu] : asked to the controller to go back to menu *)

  include View.ControllerView with type action := action

  val default : unit -> t
end

module Gameview :
  S
    with type init_params =
      Boardview.Boardview.t
      * Goalsview.Goalsview.t
      * Nbmovesview.Nbmovesview.t
      * Enemiesview.Enemiesview.t
      * Alliesview.Alliesview.t
    with type draw_params = Game.t * Textures.t = struct
  type action =
    | UpdateGame
    | UpdateCoordinateStack of Coordinate.t
    | Menu
    | Help_4
    | Help_5
    | None

  type t = {
    buttons : action Button.t list;
    board_view : Boardview.Boardview.t;
    goals_view : Goalsview.Goalsview.t;
    nb_moves_view : Nbmovesview.Nbmovesview.t;
    enemies_view : Enemiesview.Enemiesview.t;
    allies_view : Alliesview.Alliesview.t;
  }
  (** [buttons] : list of buttons [board_view] : view of the board [goals_view]
      : view of the goals [nb_moves_view] : view of the nb_moves [enemies_view]
      : view of the enemies [allies_view] : view of the allies *)

  type init_params =
    Boardview.Boardview.t
    * Goalsview.Goalsview.t
    * Nbmovesview.Nbmovesview.t
    * Enemiesview.Enemiesview.t
    * Alliesview.Alliesview.t

  type draw_params = Game.t * Textures.t

  (* Gameview functions *)

  let init (boardview, goalsview, nbmovesview, enemiesview, alliesview) =
    let b_menu =
      Button.init (Config.Globals.screen_width - 100) 0 100 60 "Menu" Menu
    in
    let b_help_4 = Button.init 460 330 30 30 "#193#" Help_4 in
    let b_help_5 = Button.init 74 2 30 30 "#193#" Help_5 in

    let buttons = [ b_menu; b_help_4; b_help_5 ] in
    {
      buttons;
      board_view = boardview;
      goals_view = goalsview;
      nb_moves_view = nbmovesview;
      enemies_view = enemiesview;
      allies_view = alliesview;
    }

  let draw_background (_ : t) textures =
    let texture_opt = Textures.find textures Textures.landscape in
    Option.iter
      (fun texture ->
        draw_texture_ex texture (Vector2.create 0. 0.) 0. 1. Color.white)
      texture_opt

  let draw (gv : t) (game, textures) =
    begin_drawing ();
    clear_background Color.raywhite;
    draw_background gv textures;
    Boardview.Boardview.draw gv.board_view
      (Game.get_board game, Game.get_coordinate_stack game, textures);
    Goalsview.Goalsview.draw gv.goals_view (Game.get_goals game, textures);
    Nbmovesview.Nbmovesview.draw gv.nb_moves_view
      (Game.get_nb_moves game, textures);
    Enemiesview.Enemiesview.draw gv.enemies_view
      (Game.get_enemies game, textures);
    Alliesview.Alliesview.draw gv.allies_view (Game.get_allies game, textures);
    Button.draw_list gv.buttons (fun _ -> ());

    end_drawing ()

  let handle_event (gv : t) sounds =
    let mouse_x = get_mouse_x () in
    let mouse_y = get_mouse_y () in
    let cell_width =
      Boardview.Boardview.get_width gv.board_view
      / Boardview.Boardview.get_grid_size gv.board_view
    in
    let cell_height =
      Boardview.Boardview.get_height gv.board_view
      / Boardview.Boardview.get_grid_size gv.board_view
    in
    let grid_x =
      (mouse_x - Boardview.Boardview.get_pos_x gv.board_view) / cell_width
    in
    let grid_y =
      (mouse_y - Boardview.Boardview.get_pos_y gv.board_view) / cell_height
    in
    let is_in_board =
      Boardview.Boardview.contain
        (Vector2.create (float mouse_x) (float mouse_y))
        gv.board_view
      && grid_x >= 0
      && grid_x < Boardview.Boardview.get_grid_size gv.board_view
      && grid_y >= 0
      && grid_y < Boardview.Boardview.get_grid_size gv.board_view
    in
    if is_mouse_button_down MouseButton.Left && is_in_board then
      UpdateCoordinateStack { x = grid_x; y = grid_y }
    else if is_mouse_button_released MouseButton.Left then
      if is_in_board then UpdateGame
      else
        Option.fold
          ~some:(fun e -> e)
          ~none:None
          (Button.trigger_list gv.buttons
             (Vector2.create (float mouse_x) (float mouse_y))
             sounds)
    else None

  let default () =
    let boardview =
      Boardview.Boardview.init
        ( Config.Globals.grid_pos_x,
          Config.Globals.grid_pos_y,
          Config.Globals.grid_width,
          Config.Globals.grid_height,
          Config.Globals.grid_size,
          Color.black )
    in
    let goalsview = Goalsview.Goalsview.init (2, 3, 0.5) in
    let nbmovesview =
      Nbmovesview.Nbmovesview.init (Config.Globals.screen_width - 100, 70, 0.70)
    in
    let enemiesview = Enemiesview.Enemiesview.init (120, 150, 20) in
    let alliesview = Alliesview.Alliesview.init (30, 370, 15) in
    init (boardview, goalsview, nbmovesview, enemiesview, alliesview)
end
