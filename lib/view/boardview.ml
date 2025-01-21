open Raylib
open Mod.Coordinate
open Mod.Case
open Caseview

type boardview = {
  pos_x : int;
  pos_y : int;
  width : int;
  height : int;
  grid_size : int;
  color_grid : Color.t;
  board : case array array;
  lst_coord : coordinate list;
}

(* Dessiner la grille *)
let draw_grid (bv : boardview) =
  let cell_width = bv.width / bv.grid_size in
  let cell_height = bv.height / bv.grid_size in
  for row = 0 to bv.grid_size do
    let y_pos = row * cell_height in
    draw_line bv.pos_x (y_pos + bv.pos_y) (bv.width + bv.pos_x)
      (y_pos + bv.pos_y) bv.color_grid
  done;
  for col = 0 to bv.grid_size do
    let x_pos = col * cell_width in
    draw_line (x_pos + bv.pos_x) bv.pos_y (x_pos + bv.pos_x)
      (bv.height + bv.pos_y) bv.color_grid
  done
(*
let draw_background_board_case x_pos y_pos cell_width cell_height textures = 
  let texture = textures.(6)
  in
  let scale_x =
    (float cell_width) /. float (Texture.width texture)
  in
  let scale_y =
    (float cell_height) /. float (Texture.height texture)
  in
  draw_texture_ex texture
    (Vector2.create
       (float (x_pos))
       (float (y_pos)))
    0.0
    (max scale_x scale_y) 
    Color.white *)

let draw_background_board (bv:boardview) _ = 
  let cell_width = bv.width / bv.grid_size in
  let cell_height = bv.height / bv.grid_size in
  for col = 0 to bv.grid_size - 1 do
    for row = 0 to bv.grid_size - 1 do
      let x_pos = (row * cell_width) + bv.pos_x in
      let y_pos = (col * cell_height) + bv.pos_y in
      draw_rectangle x_pos y_pos cell_width cell_height (Color.create 0 30 0 50)
    done
  done

(* Dessiner les textures sur le plateau *)
let draw_board (bv : boardview) textures =
  (*draw the background of the board*)
  draw_background_board bv textures ; 
  let cell_width = bv.width / bv.grid_size in
  let cell_height = bv.height / bv.grid_size in
  for col = 0 to bv.grid_size - 1 do
    for row = 0 to bv.grid_size - 1 do
      let x_pos = (row * cell_width) + bv.pos_x in
      let y_pos = (col * cell_height) + bv.pos_y in
      let is_highlight = List.mem { x = row; y = col } bv.lst_coord in
      (*draw the background of the board*)
      (*draw the case*)
      draw_case
        bv.board.(col).(row)
        x_pos y_pos cell_width cell_height is_highlight textures
      
    done
  done



let init_boardview pos_x pos_y width height grid_size color_grid board lst_coord
    =
  { pos_x; pos_y; width; height; grid_size; color_grid; board; lst_coord }
