type t = { x : int; y : int }

(* To string *)

val to_string : t -> string

(* Pretty Printer *)
val pp : Format.formatter -> t -> unit

(* Init functions*)

val init : int -> int -> t
(** [init_coordinate x y] return a coordinate init with [x] and [y] *)

(* Coordinate Function *)

val plus : t -> t -> t
(** [plus c1 c2] return a new coordinate that is the sum of [c1] and [c2] *)

val minus : t -> t -> t
(** [minus c1 c2] return a new coordinate that is the substraction of [c1] and
    [c2 ]*)

val equal : t -> t -> bool
(** [equal c1 c2] return tru if [c1] and [c2] have the same value *)
