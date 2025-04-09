(** Type used to represents different category of ally :
    - [Brut] which attack a single enemy but with a more powerful attack
    - [Multiple] witch attack multiple enemies at once, but with less damage *)
type category = Brute | Multiple

type stat

type profile
(** Type used to represents ally profile with its [name], its [category], its
    [level], its [element], its base [stat], its [booster] it can invoked and
    its limit of when it can invoked it *)

type ingame_content
(** Type used to represents ally in a game with its profile and the
    [use_counter] to know when it can be used *)

val min_can_use_limit : int

(* Pretty printers *)

val pp_profile : Format.formatter -> profile -> unit
val pp_ingame_content : Format.formatter -> ingame_content -> unit
val pp_profile_list : Format.formatter -> profile list -> unit
val pp_ingame_content_list : Format.formatter -> ingame_content list -> unit
val pp_stat : Format.formatter -> stat -> unit
(* Init functions *)

val init_profile :
  string -> category -> Element.t -> Booster.t -> int -> profile
(** [init_profile name type element booster can_use_limit] returns a level 1
    ally named [name] with a [type] and an [element] with booster [booster] it
    could invoke, and its [can_use_limit] upper to min_can_use_limit *)

val init_ingame_contents : profile list -> ingame_content list
(** [init_ingame_contents profiles] returns the ingame_contents initialized and
    associated to profiles *)

val init_allies : unit -> profile list
(** [init_allies] initialize the default allies*)

(* Getter functions *)

val get_name : profile -> string
val get_category : profile -> category
val get_level : profile -> int
val get_element : profile -> Element.t
val get_booster : profile -> Booster.t
val get_can_use_limit : profile -> int
val get_profile : ingame_content -> profile
val get_use_counter : ingame_content -> int
val get_attack : profile -> int
val get_stat : profile -> stat
val get_copper_coins_needed_to_level_up : int -> int
val get_silver_coins_needed_to_level_up : int -> int

(* Ally functions *)

val can_increase_level : Collectibles.t -> profile -> bool
(** [can_increase_level collectibles profile] returns true if the number
    [collectibles] is sufficient to increase the [profile] level *)

val can_increase_level_of :
  int -> Collectibles.t -> profile list -> (bool, string) result
(** [can_increase_level_of id collectibles profiles] returns true if the number
    [collectibles] is sufficient to increase the [id] [profile] level of
    [profiles] *)

val increase_level : Collectibles.t -> profile -> profile * Collectibles.t
(** [increase_level collectibles profile] returns [profile] with its level
    increased by 1, and [collectibles] with its decreased elements if the number
    of collectibles is sufficient *)

val increase_level_of :
  int ->
  Collectibles.t ->
  profile list ->
  (profile list * Collectibles.t, string) result
(** [increase_level_of id collectibles profiles] returns [allies] with [id]
    [ally] level increased by 1, and [collectibles] with its decreased elements
    if the number of collectibles is sufficient *)

val change_booster_type : profile -> profile
(** [change_booster_type profile] change the booster type into the next one *)

val change_booster_zone : profile -> profile
(** [change_booster_zone profile] change the booster zone into the next one *)

val change_booster_type_of :
  int -> profile list -> (profile list, string) result
(** [change_booster_type profile] change the booster type of id ally into the
    next one *)

val change_booster_zone_of :
  int -> profile list -> (profile list, string) result
(** [change_booster_zone profile] change the booster zone of id ally into the
    next one *)

val update_content :
  ingame_content ->
  Tile.t list ->
  ingame_content * (Element.t * Booster.t) option
(** [update_content ingame_content tlst] returns [ingame_content] with its use
    counter decrement depending on the tile list, the possibly tile with booster
    invoked. If a tile is returned, the counter of [ally] is reset to
    [can_use_limit] *)

val update_content_list :
  ingame_content list ->
  Tile.t list ->
  ingame_content list * (Element.t * Booster.t) list
(** [update_content_list ingame_contents id tlst] returns [ingame_contents] with
    every counter decrement depending on [tlst], and the possibly tile with
    booster invoked. If a tile is returned, the counter of the ally is reset to
    0 *)

val get_damages_caused :
  ingame_content -> Tile.t list -> Element.t -> Element.t option -> int
(** [get_damages_caused ingame_content tlst element element_opt] returns the
    total damage the ally can do on the possibly elements [element] and
    [element_opt] of the enemy attacked, with destroyed tiles [tlst] *)

val get_damages_caused_of_list :
  ingame_content list -> Tile.t list -> Element.t -> Element.t option -> int
(** [get_damages_caused_of_list ingame_contents id tlst element element_opt]
    returns the total damage all allies do on the possibly elements [element]
    and [element_opt] of the enemy attacked, with destroyed tiles [tlst] *)

val is_level_max : profile -> bool
(** [is_level_max p] return true if the ally is at the maximal level, false
    otherwise. *)
