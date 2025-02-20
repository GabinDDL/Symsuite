

type t = unit

let draw case x_pos y_pos cell_width cell_height is_highlight textures =
  match case with
  | Models.Case.Obstacle o ->
      Obstacleview.draw o x_pos y_pos cell_width cell_height textures
  | Models.Case.Void -> () (*TODO ?*)
  | Models.Case.Empty -> () (* TODO ?*)
  | Models.Case.Tile t ->
      Tileview.draw t x_pos y_pos cell_width cell_height is_highlight textures
