open Raylib

module type S = sig
  include View.View
end

module Caseview :
  S
    with type init_params = unit
    with type draw_params =
      Models.Case.t * int * int * int * int * bool * bool * Texture.t array
