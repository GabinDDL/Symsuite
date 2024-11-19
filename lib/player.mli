open Element
open Tile
open Ally
open Collectibles

type stat_player = { attack : int }
(** Type used to characterized base stat of player like [attack] *)

type player_profile = { name : string; level : int; stat : stat_player }
(** Type used to characterized player profile like its [name], [level] and base [stat] *)

type player = {
  profile : player_profile;
  allies : allies_profile;
  collectibles : collectibles;
}
(** Type used to represents player outside a game with its [profile] and [allies] *)

type player_ingame = { profile : player_profile; allies : allies_ingame }
(** Type used to represents player inside a game with its [profile] and [allies] in the game *)

(* Pretty printers *)

val pp_player : Format.formatter -> player -> unit
val pp_player_ingame : Format.formatter -> player_ingame -> unit

(* Init functions *)

val init_player : string -> player
(** [init_player name] returns a level 1 player named [name] with a empty allies list *)

val init_player_ingame : player -> player_ingame
(** [init_player_ingame player] returns the player_ingame associated to [player] *)

(* Player functions *)

val increase_level : player -> player
(** [increase_level player] returns the level of [player] increased by 1 *)

val can_increase_level_of_ally : player -> int -> player
(** [can_increase_level_of_ally player id] returns true if the [collectibles] of [player]
    is sufficient to increase the level of [id] [ally] of [player] *)

val increase_level_of_ally : player -> int -> player
(** [increase_level_of_ally player id] returns the player with its [collectibles] decreased 
    and the level of its [id] [ally] increased if its collectibles are sufficient *)

val add_ally : player -> ally_profile -> player
(** [add_ally player ally] returns [player] with [ally] added into its list,
 ensuring that the player has only one ally per element *)

val can_use_ally : player_ingame -> int -> bool
(** [can_use_ally player i] returns true if the ally [i] of [player] can be used *)

val use_ally : player_ingame -> int -> player_ingame
(** [use_ally player id] returns [player] with the ally [i] of [player] used *)

val get_damage_ally_of_player_caused : player_ingame -> int -> element -> int
(** [get_damage_ally_of_player_caused player id element] returns the total damage
 that the ally [i] of [player] do on [element] enemy *)

val get_damage_player_caused : player_ingame -> tile list -> element -> int
(** [get_damage_player_caused player tlst element] returns the total damage
 that [player] do on [element] enemy having destroyed [tlst] tiles *)
