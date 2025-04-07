open Raylib

module type S = sig
  type action =
    | Play
    | Previous
    | Next
    | Allies
    | Add_Coins
    | Level_Up
    | Save
    | Back
    | None

  include View.ControllerView with type action := action
end

module Menuview :
  S
    with type init_params = unit
    with type draw_params = Models.Player.t * int * int * Texture.t array
