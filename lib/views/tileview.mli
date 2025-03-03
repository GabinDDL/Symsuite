open Raylib

module type S = sig
  include View.View
end

module Tileview :
  S
    with type init_params = unit
    with type draw_params =
      Models.Tile.t * int * int * int * int * bool * Texture.t array
