type collectibles = { copper_coins : int; silver_coins : int }

val pp_collectibles : Format.formatter -> collectibles -> unit

val init_collectibles : unit -> collectibles
(** [init_collectibles] returns a [collectibles] with its coins initialized to 0 *)

val increase_copper_coins : collectibles -> int -> collectibles
(** [increase_copper_coins collectibles n] returns [collectibles] with its
    copper_coins number increased by [n] *)

val increase_silver_coins : collectibles -> int -> collectibles
(** [increase_silver_coins collectibles n] returns [collectibles] with its
    silver_coins number increased by [n] *)

val decrease_copper_coins : collectibles -> int -> collectibles
(** [increase_copper_coins collectibles n] returns [collectibles] with its
    copper_coins number decreased by [n] *)

val decrease_silver_coins : collectibles -> int -> collectibles
(** [increase_silver_coins collectibles n] returns [collectibles] with its
    silver_coins number decreased by [n] *)
