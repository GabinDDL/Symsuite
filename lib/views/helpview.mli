module type S = sig
  type action = Back | Previous | Next | None

  include View.ControllerView with type action := action
end

module Helpview :
  S with type init_params = unit with type draw_params = int * int * Textures.t
