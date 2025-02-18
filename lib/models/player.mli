open Element
open Tile
open Collectibles
open Booster
open Enemy

type stat_player = { attack : int }
(** Type used to characterized base stat of player like [attack] *)

type player_profile = { name : string; stat : stat_player }
(** Type used to characterized player profile like its [name], [level] and base
    [stat] *)

type player = {
  profile : player_profile;
  allies : Ally.profile list;
  collectibles : collectibles;
}
(** Type used to represents player outside a game with its [profile] and
    [allies] *)

type player_ingame = {
  profile : player_profile;
  allies : Ally.ingame_content list;
}
(** Type used to represents player inside a game with its [profile] and [allies]
    in the game *)

(* Pretty printers *)

val pp_player : Format.formatter -> player -> unit
val pp_player_ingame : Format.formatter -> player_ingame -> unit

(* Init functions *)

val init_player : string -> player
(** [init_player name] returns a level 1 player named [name] with a empty allies
    list *)

val init_player_ingame : player -> player_ingame
(** [init_player_ingame player] returns the player_ingame associated to [player]
*)

(* Player functions *)

val can_increase_level_of_ally : player -> int -> (bool, string) result
(** [can_increase_level_of_ally player id] returns true if the [collectibles] of
    [player] is sufficient to increase the level of [id] [ally] of [player] *)

val increase_level_of_ally : player -> int -> (player, string) result
(** [increase_level_of_ally player id] returns the player with its
    [collectibles] decreased and the level of its [id] [ally] increased if its
    collectibles are sufficient *)

val add_ally : player -> Ally.profile -> (player, string) result
(** [add_ally player ally] returns [player] with [ally] added into its list,
    ensuring that the player has only one ally per element *)

val update_player :
  player_ingame -> tile list -> player_ingame * (element * booster) list
(** [update_player p tlst] returns the player with its allies counter updated
    with [tlst] and returns boosters with their element invoked by them *)

val get_damages_caused : player_ingame -> tile list -> enemy list -> int
(** [get_damages_caused p tlst enemies] returns the total damages that [player]
    and its [allies] do on enemies considering their elements *)
