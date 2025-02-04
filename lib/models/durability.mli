type durability
(** type used to represent the durability *)

(* To string *)

val to_string_durability : durability -> string

(* Pretty Printer*)

val pp_durability : Format.formatter -> durability -> unit

(* Durability functions *)

val init_durability : int -> int -> durability
(** [init_durability max_dura act_dura] initialize a durability with
    max_durability and act_durability ( max_dura>=1 ,1 >= act_dura <= max+dura )
*)

val decrease_durability : durability -> durability
(** [decrease_durability d ] return a new durability where [d] is decreased by
    one if act_durability > 0 *)

val increase_durability : durability -> durability
(** [increase_durability d ] return a new durability where [d] is increased by
    one if act_durability < max_durability *)

val is_depleted : durability -> bool
(** [is_depleted dura] return true if act_durability of [dura] = 0 *)

val get_max_durability : durability -> int
(** [get_max_durability dura ] return the value of max_durability of [dura]*)

val get_act_durability : durability -> int
(** [get_act_durability dura] return the value of act_durability of [dura]*)
