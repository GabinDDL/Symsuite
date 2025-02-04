open Booster
open Durability

type obstacle = Breakable of durability | Unbreakable

(** Type used to represents an obstacle :
    - [Breakable] : the obstacle is breakable and have a durability
    - [Unbreakable] : the obstacle is unbreakable *)

(* To string *)

val to_string_obstacle : obstacle -> string

(* Pretty Printer*)

val pp_obstacle : Format.formatter -> obstacle -> unit

(* Obstacle functions *)

val init_breakable_obstacle : int -> obstacle
(** [init_breakable_obstacle durability ] return a breakable obstacle init with
    max_durability and act_durability to durability*)

val init_unbreakable_obstacle : obstacle
(** [init_unbreakable_obstacle] return a unbreakable obstacle *)

val trigger_obstacle : obstacle -> booster -> obstacle option
(** [triggerObstacle obstacle booster] return the new obstacle option after the
    [booster] is applied, None if the obstacle is destroyed *)

val decrease_obstacle_durability : obstacle -> obstacle
(** [decreaseDurability obstacle] return an obstacle with the durability
    decreased by 1 if it's breakable *)

val increase_obstacle_durability : obstacle -> obstacle
(** [increaseDurability obstacle] return an obstacle with the durability
    increased by 1 if it's breakable *)

val is_breakable : obstacle -> bool
(** [isBreakeable obstacle] return true if [obstacle] is breakable *)

val is_broken : obstacle -> bool
(** [isBroke obstacle] return true if the durability of [obstacle] is (inferior
    or) equal to 0 *)

val get_durability : obstacle -> int option
(** [get_durability obstacle] return the durability of [obstacle] , None if
    unbreakable*)
