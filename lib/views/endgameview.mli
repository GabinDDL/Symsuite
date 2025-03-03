open Raylib

module type S = sig
  type action = Menu | None

  include View.ControllerView with type action := action
end

module Endgameview :
  S
    with type init_params = unit
    with type draw_params = Models.Goals.t * Models.Game.state * Texture.t array
