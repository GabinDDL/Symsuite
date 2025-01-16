open Mod.Case
open Tileview

let draw_case case x_pos y_pos cell_width cell_height is_highlight textures =
  match case with
  | Obstacle _ -> failwith "Not Implemented"
  | Empty -> ()
  | Tile t ->
      draw_tile t x_pos y_pos cell_width cell_height is_highlight textures
