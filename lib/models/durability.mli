type t
(** type used to represent the durability *)

(* To string *)

val to_string : t -> string

(* Pretty Printer*)

val pp : Format.formatter -> t -> unit

(* Durability functions *)

val init : int -> int -> t
(** [init_durability max_dura act_dura] initialize a durability with
    max_durability and act_durability ( max_dura>=1 ,1 >= act_dura <= max+dura )
*)

val decrease : t -> t
(** [decrease_durability d ] return a new durability where [d] is decreased by
    one if act_durability > 0 *)

val increase : t -> t
(** [increase_durability d ] return a new durability where [d] is increased by
    one if act_durability < max_durability *)

val is_depleted : t -> bool
(** [is_depleted dura] return true if act_durability of [dura] = 0 *)

val get_max_durability : t -> int
(** [get_max_durability dura ] return the value of max_durability of [dura]*)

val get_act_durability : t -> int
(** [get_act_durability dura] return the value of act_durability of [dura]*)
