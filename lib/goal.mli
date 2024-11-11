open Element
open Enemy
open Case

(** The type goal represents the possible goals to complete a level 
 in the game. The different goals are :
    - ElementGoal : the player have to destroy a number of tiles of a certain element
    - DestructibleGoal : the player have to destroy a number of destructible squares
    - BasicEnemyGoal : the player have to defeat a number of basic enemies
    - BossEnemyGoal : the player have to defeat a number of boss enemies *)
type goal =
  | ElementGoal of element * int
  | DestructibleGoal of int
  | BasicEnemyGoal of int
  | BossEnemyGoal of int

(* Pretty printers *)

val pp_goal : Format.formatter -> goal -> unit
val pp_goals : Format.formatter -> goal list -> unit

(* Init functions *)

val init_goals : int -> goal list
(** [init_goals level] returns a goal list considering the given [level] *)

(* Goal functions *)

val progress_goal : goal -> case list -> enemy list -> goal
(** [progress_goal clst elst] returns with the goal with its counter possibly reduced according to [clst] and [elst] *)

val progress_goals : goal list -> case list -> enemy list -> goal list
(** [progress_goals glst clst elst] returns [glst] with its counters possibly reduced according to [clst] and [elst] *)

val is_goal_finished : goal -> bool
(** [is_goal_finished] returns true if the counter of goal is null *)

val is_every_goals_finished : goal list -> bool
(** [is_every_goals_finished glst] returns true if all the counters of goals in [glst] are null *)
