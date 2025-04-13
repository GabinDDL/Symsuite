module type S = sig
  include View.View
end

module Goalsview :
  S
    with type init_params = int * int * float
    with type draw_params = Models.Goals.t * Textures.t
