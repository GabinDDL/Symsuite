type profile
(** Type used to characterized player profile like its [name], [level] and base
    [stat] *)

type t
(** Type used to represents player outside a game with its [profile] and
    [allies] *)

type ingame_content
(** Type used to represents the player content inside a game *)

(* Pretty printers *)

val pretty_print : Format.formatter -> t -> unit
val pp_ingame_content : Format.formatter -> ingame_content -> unit

(* Init functions *)

val init : string -> t
(** [init name] returns a level 1 player named [name] with a empty allies list
*)

val init_ingame_content : t -> ingame_content
(** [init_ingame_content player] returns the ingame content associated to
    [player] *)

(* Getter functions *)
val get_name : profile -> string
val get_profile : t -> profile
val get_profile_of_content : ingame_content -> profile
val get_allies : t -> Ally.profile list
val get_allies_of_content : ingame_content -> Ally.ingame_content list
val get_collectibles : t -> Collectibles.t
val get_number_of_allies : t -> int
val get_level : t -> int
(* Player functions *)

val can_increase_level_of_ally : t -> int -> (bool, string) result
(** [can_increase_level_of_ally player id] returns true if the [collectibles] of
    [player] is sufficient to increase the level of [id] [ally] of [player] *)

val increase_level_of_ally : t -> int -> (t, string) result
(** [increase_level_of_ally player id] returns the player with its
    [collectibles] decreased and the level of its [id] [ally] increased if its
    collectibles are sufficient *)

val change_booster_type_of_ally : t -> int -> (t, string) result
(** [change_booster_of_ally player id] returns the player with its ally's
    booster type at id changed *)

val change_booster_zone_of_ally : t -> int -> (t, string) result
(** [change_booster_of_ally player id] returns the player with its ally's
    booster zone at id changed *)

val add_ally : t -> Ally.profile -> (t, string) result
(** [add_ally player ally] returns [player] with [ally] added into its list,
    ensuring that the player has only one ally per element *)

val increase_collectibles : t -> Collectibles.t -> t
(** [increase_collectibles player collectibles] return a new player with his
    collectibles increased by the [collectibles]*)

val decrease_silver_coins : t -> int -> t
(** [decrease_silver_coins player value] return a new plaer with his silver
    coins decrease by [value] if it's possible *)

val increase_level : t -> t

val update_content :
  ingame_content -> Tile.t list -> ingame_content * (Element.t * Booster.t) list
(** [update_content p tlst] returns the player content with its allies counter
    updated with [tlst] and returns boosters with their element invoked by them
*)

val get_damages_caused : ingame_content -> Tile.t list -> Enemy.t list -> int
(** [get_damages_caused p tlst enemies] returns the total damages that [player]
    and its [allies] do on enemies considering their elements *)
