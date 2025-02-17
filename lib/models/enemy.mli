open Element

(** Type used to represents the different types of enemies :
    - Basic which are the most common enemies
    - Boss which are step bosses *)
type type_enemy = Boss | Basic

type stat_enemy = { pv : int; shield : int }
(** Type used to represents represents the stat of the enemy with its shield and
    its base pv *)

type element_enemy = { element1 : element; element2 : element option }

type enemy = {
  name : string;
  type_enemy : type_enemy;
  stat : stat_enemy;
  element : element_enemy;
  pv_remaining : int;
  shield_remaining : int;
}
(** Type used to represents the profile of an enemy *)

(* Pretty printers *)

val pp_enemy : Format.formatter -> enemy -> unit
val pp_enemies : Format.formatter -> enemy list -> unit

(* Init functions *)

val init_enemy :
  string -> type_enemy -> element -> element option -> int -> enemy
(** [init_enemy name type element1 element2 level] returns an enemy with its
    fields initialized with [name], [type], [resistance] and [weakness]. Its
    stats are calculated according to the level given. *)

(* Enemy functions *)

val attack_enemy : enemy -> int -> enemy
(** [attack_enemy enemy damage] returns the enemy without its pv reduced by
    [damage] *)

val is_enemy_dead : enemy -> bool
(** [is_enemy_dead enemy] returns true if the pv remaining of [enemy] are
    decreased to null *)
