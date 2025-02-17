open Element
open Tile
open Booster
open Collectibles

(** Type used to represents different type of ally :
    - [Brut] which attack a single enemy but with a more powerful attack
    - [Multiple] witch attack multiple enemies at once, but with less damage *)
type type_ally = Brute | Multiple

type stat_ally = { attack : int }
(** Type used to represents stat of an ally like [attack] *)

type ally_profile = {
  name : string;
  type_ally : type_ally;
  level : int;
  element : element;
  stat : stat_ally;
  booster : booster;
  can_use_limit : int;
}
(** Type used to represents ally profile with its [name], its [type], its
    [level], its [element], its base [stat], its booster it can invoked and its
    limit of when it can invoked it *)

type ally_ingame = { profile : ally_profile; use_counter : int }
(** Type used to represents ally in a game with its profile and the
    [use_counter] to know when it can be used *)

type allies_profile = ally_profile list
type allies_ingame = ally_ingame list

(* Pretty printers *)

val pp_ally_profile : Format.formatter -> ally_profile -> unit
val pp_ally_ingame : Format.formatter -> ally_ingame -> unit
val pp_allies_profile : Format.formatter -> allies_profile -> unit
val pp_allies_ingame : Format.formatter -> allies_ingame -> unit

(* Init functions *)

val init_ally : string -> type_ally -> element -> booster -> int -> ally_profile
(** [init_ally name type element booster can_use_limit] returns a level 1 ally
    named [name] with a [type] and an [element] *)

val init_allies_ingame : allies_profile -> allies_ingame
(** [init_allies_ingame profiles] returns the allies_ingame associated to
    profiles *)

(* Ally functions *)

val can_increase_ally_level : ally_profile -> collectibles -> bool
(** [can_increase_ally_level ally collectibles] returns true if the number
    [collectibles] is sufficient to increase the [ally] level *)

val can_increase_ally_level_of :
  allies_profile -> int -> collectibles -> (bool, string) result
(** [can_increase_ally_level_of allies id collectibles] returns true if the
    number [collectibles] is sufficient to increase the [id] [ally] level of
    [allies] *)

val increase_ally_level :
  ally_profile -> collectibles -> ally_profile * collectibles
(** [increase_ally_level ally collectibles] returns [ally] with its level
    increased by 1, and [collectibles] with its decreased elements if the number
    of collectibles is sufficient *)

val increase_ally_level_of :
  allies_profile ->
  int ->
  collectibles ->
  (allies_profile * collectibles, string) result
(** [increase_ally_level_of allies id collectibles] returns [allies] with [id]
    [ally] level increased by 1, and [collectibles] with its decreased elements
    if the number of collectibles is sufficient *)

val update_ally : ally_ingame -> tile list -> ally_ingame * (element * booster) option
(** [update_ally ally tlst] returns [ally] with its use counter depending on the
    tile list, the possibly tile with booster invoked. If a tile is returned,
    the counter of [ally] is reset to 0 *)

val update_allies : allies_ingame -> tile list -> allies_ingame * (element * booster) list
(** [update_ally_of allies id tlst] returns [allies] with the [id] ally with its
    counter increment depending on [tlst], and the possibly tile with booster
    invoked. If a tile is returned, the counter of the ally is reset to 0 *)

val get_damage_ally_caused :
  ally_ingame -> tile list -> element -> element option -> int
(** [get_damage_ally_caused ally tlst element_opt] returns the total damage the
    ally can do on the possibly element [element_opt] of the enemy attacked,
    with destroyed tiles [tlst] *)

val get_damage_allies_caused :
  allies_ingame -> tile list -> element -> element option -> int
(** [get_damage_ally_caused_of allies id tlst element_opt] returns the total
    damage the ally [id] of [allies] on the possibly element [element_opt] of
    the enemy attacked, with destroyed tiles [tlst] *)
