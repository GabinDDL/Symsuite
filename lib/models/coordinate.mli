type coordinate = { x : int; y : int }

(* To string *)

val to_string_coordinate : coordinate -> string

(* Pretty Printer *)
val pp_coordinate : Format.formatter -> coordinate -> unit

(* Init functions*)

val init_coordinate : int -> int -> coordinate
(** [init_coordinate x y] return a coordinate init with [x] and [y] *)

(* Coordinate Function *)

val plus : coordinate -> coordinate -> coordinate
(** [plus c1 c2] return a new coordinate that is the sum of [c1] and [c2] *)

val minus : coordinate -> coordinate -> coordinate
(** [minus c1 c2] return a new coordinate that is the substraction of [c1] and
    [c2 ]*)

val equal : coordinate -> coordinate -> bool
(** [equal c1 c2] return tru if [c1] and [c2] have the same value *)
