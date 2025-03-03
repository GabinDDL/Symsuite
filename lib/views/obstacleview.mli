open Raylib

module type S = sig
  include View.View
end

module Obstacleview :
  S
    with type init_params = unit
    with type draw_params =
      Models.Obstacle.t * int * int * int * int * Texture.t array
