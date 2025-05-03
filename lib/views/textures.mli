open Raylib

(* Type of textures *)
type t

(** Individuals texture names *)

val landscape : string
val energy : string
val obstacle : string
val dark : string
val light : string
val fire : string
val leaf : string
val water : string
val horizontal_zone : string
val vertical_zone : string
val square_zone : string
val cross_zone : string
val dark_explosion_booster : string
val dark_transform_booster : string
val light_explosion_booster : string
val light_transform_booster : string
val fire_explosion_booster : string
val fire_transform_booster : string
val leaf_explosion_booster : string
val leaf_transform_booster : string
val water_explosion_booster : string
val water_transform_booster : string
val dark_ally : string
val light_ally : string
val fire_ally : string
val leaf_ally : string
val water_ally : string
val dark_basic_enemy : string
val dark_boss_enemy : string
val light_basic_enemy : string
val light_boss_enemy : string
val fire_basic_enemy : string
val fire_boss_enemy : string
val leaf_basic_enemy : string
val leaf_boss_enemy : string
val water_basic_enemy : string
val water_boss_enemy : string
val basic_enemy : string
val boss_enemy : string

val get_all : unit -> t
(** Load every textures of game and returns them *)

val find : t -> string -> Texture.t option
(** Search a texture of the structure from its texture name *)

val unload : t -> unit
(** Unload every given textures *)
