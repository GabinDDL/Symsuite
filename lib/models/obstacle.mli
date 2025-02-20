type t = Breakable of Durability.t | Unbreakable

(** Type used to represents an obstacle :
    - [Breakable] : the obstacle is breakable and have a durability
    - [Unbreakable] : the obstacle is unbreakable *)

(* To string *)

val to_string : t -> string

(* Pretty Printer*)

val pp : Format.formatter -> t -> unit

(* Obstacle functions *)

val init_breakable : int -> t
(** [init_breakable durability ] return a breakable obstacle init with
    max_durability and act_durability to durability*)

val init_unbreakable : t
(** [init_unbreakable_obstacle] return a unbreakable obstacle *)

val trigger : t -> Booster.t -> t option
(** [trigger obstacle booster] return the new obstacle option after the
    [booster] is applied, None if the obstacle is destroyed *)

val decrease_durability : t -> t
(** [decreaseDurability obstacle] return an obstacle with the durability
    decreased by 1 if it's breakable *)

val increase_durability : t -> t
(** [increaseDurability obstacle] return an obstacle with the durability
    increased by 1 if it's breakable *)

val is_breakable : t -> bool
(** [is_breakable obstacle] return true if [obstacle] is breakable *)

val is_broken : t -> bool
(** [is_broken obstacle] return true if the durability of [obstacle] is (inferior
    or) equal to 0 *)

val get_durability : t -> int option
(** [get_durability obstacle] return the durability of [obstacle] , None if
    unbreakable*)
