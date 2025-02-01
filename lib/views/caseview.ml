open Models.Case

let draw case x_pos y_pos cell_width cell_height is_highlight textures =
  match case with
  | Obstacle _ -> failwith "Not Implemented"
  | Void -> ()
  | Empty -> ()
  | Tile t ->
      Tileview.draw t x_pos y_pos cell_width cell_height is_highlight textures
