open Raylib

module type S = sig
  include View.View

  val draw_ally :
    Models.Ally.ingame_content -> int -> int -> int -> Texture.t array -> unit
  (** [draw_ally ally pos_x pos_y scale] draw the ally [ally] *)

  val get_pos_x : t -> int
  val get_pos_y : t -> int
  val get_scale : t -> int
end

module Alliesview :
  S
    with type init_params = int * int * int
    with type draw_params = Models.Ally.ingame_content list * Texture.t array
