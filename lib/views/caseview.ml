open Raylib
open Models

module type S = sig
  include View.View
end

module Caseview :
  S
    with type init_params = unit
    with type draw_params =
      Case.t * int * int * int * int * bool * Texture.t array = struct
  type t = unit
  type init_params = unit
  type draw_params = Case.t * int * int * int * int * bool * Texture.t array

  (* Caseview function *)

  let init (_ : init_params) = ()

  let draw (_ : t)
      (case, x_pos, y_pos, cell_width, cell_height, is_highlight, textures) =
    match case with
    | Case.Obstacle o ->
        Obstacleview.Obstacleview.draw
          (Obstacleview.Obstacleview.init ())
          (o, x_pos, y_pos, cell_width, cell_height, textures)
    | Case.Void -> () (*TODO ?*)
    | Case.Empty -> () (* TODO ?*)
    | Case.Tile t ->
        Tileview.Tileview.draw
          (Tileview.Tileview.init ())
          (t, x_pos, y_pos, cell_width, cell_height, is_highlight, textures)
end
