open Models.Case

type t = unit

let draw case x_pos y_pos cell_width cell_height is_highlight textures =
  match case with
  | Obstacle o ->
      Obstacleview.draw o x_pos y_pos cell_width cell_height textures
  | Void -> () (*TODO ?*)
  | Empty -> () (* TODO ?*)
  | Tile t ->
      Tileview.draw t x_pos y_pos cell_width cell_height is_highlight textures
