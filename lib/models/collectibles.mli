type t
(* Type of collectibles that contains copper and silver coins *)

(* Pretty printers *)

val pretty_print : Format.formatter -> t -> unit

(* Init functions *)

val init : unit -> t
(** [init] returns a [collectibles] with its coins initialized to 0 *)

(* Getters functions *)

val get_copper_coins_number : t -> int
val get_silver_coins_number : t -> int

(* Collectibles functions *)

val increase_copper_coins : t -> int -> t
(** [increase_copper_coins collectibles n] returns [collectibles] with its
    copper_coins number increased by [n] *)

val increase_silver_coins : t -> int -> t
(** [increase_silver_coins collectibles n] returns [collectibles] with its
    silver_coins number increased by [n] *)

val decrease_copper_coins : t -> int -> t
(** [increase_copper_coins collectibles n] returns [collectibles] with its
    copper_coins number decreased by [n] *)

val decrease_silver_coins : t -> int -> t
(** [increase_silver_coins collectibles n] returns [collectibles] with its
    silver_coins number decreased by [n] *)
