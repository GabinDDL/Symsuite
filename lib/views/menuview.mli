open Raylib

module type S = sig
  type action = Play | None

  include View.ControllerView with type action := action
end

module Menuview :
  S with type init_params = unit with type draw_params = Texture.t array
