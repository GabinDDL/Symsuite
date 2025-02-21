open Raylib

type action =
  | UpdateGame
  | UpdateCoordinateStack of Models.Coordinate.t
  | Menu
  | None

type t = {
  buttons : action Button.t list;
  board_view : Boardview.t;
  goals_view : Goalsview.t;
  nb_moves_view : Nbmovesview.t;
  enemies_view : Enemiesview.t;
  allies_view : Alliesview.t;
}

let init boardview goalsview nbmovesview enemiesview alliesview buttons =
  {
    buttons;
    board_view = boardview;
    goals_view = goalsview;
    nb_moves_view = nbmovesview;
    enemies_view = enemiesview;
    allies_view = alliesview;
  }

let draw_background (_ : t) textures =
  let texture = textures.(5) in
  draw_texture_ex texture (Vector2.create 0. 20.) 0. 1. Color.white

let draw (gv : t) game textures =
  begin_drawing ();
  clear_background Color.raywhite;
  draw_background gv textures;
  Boardview.draw gv.board_view
    (Models.Game.get_board game)
    (Models.Game.get_coordinate_stack game)
    textures;
  Goalsview.draw gv.goals_view (Models.Game.get_goals game) textures;
  Nbmovesview.draw gv.nb_moves_view (Models.Game.get_nb_moves game);
  Enemiesview.draw gv.enemies_view (Models.Game.get_enemies game) textures;
  Alliesview.draw gv.allies_view (Models.Game.get_allies game) textures;
  Button.draw_list gv.buttons textures;

  end_drawing ()

let handle_event (gv : t) =
  let mouse_x = get_mouse_x () in
  let mouse_y = get_mouse_y () in
  let cell_width =
    Boardview.get_width gv.board_view / Boardview.get_grid_size gv.board_view
  in
  let cell_height =
    Boardview.get_height gv.board_view / Boardview.get_grid_size gv.board_view
  in
  let grid_x = (mouse_x - Boardview.get_pos_x gv.board_view) / cell_width in
  let grid_y = (mouse_y - Boardview.get_pos_y gv.board_view) / cell_height in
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
    && grid_x < Boardview.get_grid_size gv.board_view
    && grid_y >= 0
    && grid_y < Boardview.get_grid_size gv.board_view
  in
  if is_mouse_button_down MouseButton.Left && is_in_board then
    UpdateCoordinateStack { x = grid_x; y = grid_y }
  else if is_mouse_button_released MouseButton.Left then
    if is_in_board then UpdateGame
    else
      try
        Button.trigger_list gv.buttons
          (Vector2.create (float mouse_x) (float mouse_y))
      with _ -> None
  else None
