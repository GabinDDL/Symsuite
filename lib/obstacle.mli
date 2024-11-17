open Booster

type obstacle = Breakable of int | Unbreakable

(** Type used  to represents an obstacle :
- [Breakable] : the obstacle is breakable and have a durability 
- [Unbreakable] : the obstacle is unbreakable *)

(* Pretty Printer*)

val pp_obstacle : Format.formatter -> obstacle -> unit

(* Obstacle functions*)

val trigger_obstacle : obstacle -> booster -> obstacle option
(** [triggerObstacle obstacle booster] return the new obstacle option after the [booster] is applied, None if the obstacle is destroyed *)

val decrease_durability : obstacle -> obstacle
(** [decreaseDurability obstacle] return an obstacle with the durability decreased by 1 if it's breakable *)

val increase_durability : obstacle -> obstacle
(** [increaseDurability obstacle] return an obstacle with the durability increased by 1 if it's breakable *)

val is_breakable : obstacle -> bool
(** [isBreakeable obstacle] return true if [obstacle] is breakable *)

val is_broke : obstacle -> bool
(** [isBroke obstacle] return true if the [obstacle] have a durability(int) inferior or equal to 0 *)

val get_durability : obstacle -> int option
(** [get_durability obstacle] return the durability of [obstacle] , None if unbreakable*)
