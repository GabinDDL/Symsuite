open Raylib

module type S = sig
  type action = Continue of int | Delete of int | None

  include View.ControllerView with type action := action
end

module Saveview :
  S
    with type init_params = unit
    with type draw_params =
      Models.Player.t option
      * Models.Player.t option
      * Models.Player.t option
      * Texture.t array
