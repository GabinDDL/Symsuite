open Element
open Case

type t
(** The type goal represents the possible goals to complete a level in the game.
    The different goals are :
    - element : the player have to destroy a number of tiles of a certain
      element
    - destructible : the player have to destroy a number of destructible squares
    - basic enemy : the player have to defeat a number of basic enemies
    - boss enemy : the player have to defeat a number of boss enemies *)

(* Pretty printers *)

val pretty_print : Format.formatter -> t -> unit

(* Init functions *)

val init :
  ?element:(element * int) list ->
  ?destructible:int ->
  ?basic_enemy:int ->
  ?boss_enemy:int ->
  unit ->
  t

(* Getters functions *)

val get_element_goals : t -> (element * int) list
val get_destructible_goal : t -> int option
val get_basic_enemy_goal : t -> int option
val get_boss_enemy_goal : t -> int option

(* Goals functions *)

val progress : t -> case list -> Enemy.t list -> t
(** [progress goals clst elst] returns [goals] with its counters possibly
    reduced according to [clst] and [elst] *)

val is_all_finished : t -> bool
(** [is_every_goals_finished glst] returns true if all the counters of goals in
    [glst] are null *)
