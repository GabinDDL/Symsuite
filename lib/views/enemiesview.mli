open Raylib

module type S = sig
  include View.View

  val draw_enemy :
    Models.Enemy.t -> int -> int -> int -> Texture.t array -> unit
  (** [draw_enemy enemy pos_x pos_y scale textures] *)

  val get_pos_x : t -> int
  val get_pos_y : t -> int
  val get_scale : t -> int
end

module Enemiesview :
  S
    with type init_params = int * int * int
    with type draw_params = Models.Enemy.t list * Texture.t array
