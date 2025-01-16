open Raylib
open Coordinate
open Case

type boardview = {
  pos_x : int;
  pos_y : int;
  width : int;
  length : int;
  grid_size : int;
  color_grid : Color.t;
  textures : Texture.t list;
  board : case array array;
  lst_coord : coordinate list;
}

(* Dessiner la grille *)
let draw_grid x_init_pos y_init_pos grid_width grid_height grid_size color =
  let cell_width = grid_width / grid_size in
  let cell_height = grid_height / grid_size in
  for row = 0 to grid_size do
    let y_pos = row * cell_height in
    draw_line x_init_pos (y_pos + y_init_pos) (grid_width + x_init_pos)
      (y_pos + y_init_pos) color
  done;
  for col = 0 to grid_size do
    let x_pos = col * cell_width in
    draw_line (x_pos + x_init_pos) y_init_pos (x_pos + x_init_pos)
      (grid_height + y_init_pos) color
  done

(* Dessiner les textures sur le plateau *)
let draw_board x_init_pos y_init_pos grid_width grid_height grid_size textures
    board lst_coord =
  let cell_width = grid_width / grid_size in
  let cell_height = grid_height / grid_size in
  for col = 0 to grid_size - 1 do
    for row = 0 to grid_size - 1 do
      let x_pos = row * cell_width in
      let y_pos = col * cell_height in

      let texture = textures.(board.(row).(col)) in
      let scale_x =
        float (cell_width * 94 / 100) /. float (Texture.width texture)
      in
      let scale_y =
        float (cell_height * 94 / 100) /. float (Texture.height texture)
      in
      let texture_margin_left = cell_height * 3 / 100 in
      let texture_margin_top = cell_height * 3 / 100 in
      let color =
        match List.mem { x = row; y = col } lst_coord with
        | true -> Color.create 25 25 120 200
        | false -> Color.white
      in
      draw_texture_ex texture
        (Vector2.create
           (float (x_pos + x_init_pos + texture_margin_left))
           (float (y_pos + y_init_pos + texture_margin_top)))
        0.0
        (min scale_x scale_y) (*  (Color.create 255 225 255 255)*)
        color
    done
  done
