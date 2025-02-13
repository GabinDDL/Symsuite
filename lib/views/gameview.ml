open Raylib
open Models.Coordinate
open Models.Game
open Boardview
open Button
open Goalsview
open Nbmovesview
open Enemiesview
open Alliesview

type gameview_action =
  | UpdateGame
  | UpdateCoordinateStack of coordinate
  | Menu
  | None

type gameview = {
  screen_width : int;
  screen_height : int;
  buttons : gameview_action button list;
  board_view : boardview;
  goals_view : goalsview;
  nb_moves_view : nbmovesview;
  enemies_view : enemiesview;
  allies_view : alliesview;
}

let init_gameview screen_width screen_height boardview goalsview nbmovesview
    enemiesview alliesview buttons =
  {
    screen_width;
    screen_height;
    buttons;
    board_view = boardview;
    goals_view = goalsview;
    nb_moves_view = nbmovesview;
    enemies_view = enemiesview;
    allies_view = alliesview;
  }

let draw_background (_ : gameview) textures =
  let texture = textures.(5) in
  draw_texture_ex texture (Vector2.create 0. 20.) 0. 1. Color.white

let draw (gv : gameview) game textures =
  begin_drawing ();
  clear_background Color.raywhite;
  draw_background gv textures;
  Boardview.draw gv.board_view (get_board game)
    (get_coordinate_stack game)
    textures;
  Goalsview.draw gv.goals_view (get_goals game) textures;
  Nbmovesview.draw gv.nb_moves_view (get_nb_moves game);
  Enemiesview.draw gv.enemies_view (get_enemies game) textures;
  Alliesview.draw gv.allies_view (get_allies game) textures;
  draw_buttons gv.buttons textures;

  end_drawing ()

let handle_event (gv : gameview) =
  let mouse_x = get_mouse_x () in
  let mouse_y = get_mouse_y () in
  let cell_width = gv.board_view.width / gv.board_view.grid_size in
  let cell_height = gv.board_view.height / gv.board_view.grid_size in
  let grid_x = (mouse_x - gv.board_view.pos_x) / cell_width in
  let grid_y = (mouse_y - gv.board_view.pos_y) / cell_height in
  let s =
    Printf.sprintf " mouse pos : %d %d grid_pos : %d %d " mouse_x mouse_y grid_x
      grid_y
  in
  draw_text s 0 0 20 Color.red;
  let is_in_board =
    Boardview.contain
      (Vector2.create (float mouse_x) (float mouse_y))
      gv.board_view
    && grid_x >= 0
    && grid_x < gv.board_view.grid_size
    && grid_y >= 0
    && grid_y < gv.board_view.grid_size
  in
  if is_mouse_button_down MouseButton.Left && is_in_board then
    UpdateCoordinateStack { x = grid_x; y = grid_y }
  else if is_mouse_button_released MouseButton.Left then
    if is_in_board then UpdateGame
    else
      try
        trigger_buttons gv.buttons
          (Vector2.create (float mouse_x) (float mouse_y))
      with _ -> None
  else None
