open Raylib

module type S = sig
  type action = Confirm | Cancel | None

  include View.ControllerView with type action := action
end

module Deletesaveview :
  S with type init_params = unit with type draw_params = Texture.t array
