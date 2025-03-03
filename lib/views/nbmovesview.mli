module type S = sig
  include View.View

  val get_pos_x : t -> int
  val get_pos_y : t -> int
end

module Nbmovesview :
  S with type init_params = int * int with type draw_params = int
