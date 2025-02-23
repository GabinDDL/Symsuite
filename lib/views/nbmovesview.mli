type t

(* Init functions *)

val init : int -> int -> t
(** [init pos_x pos_y] initialized a new nb_movesview *)

(* Getter functions *)

val get_pos_x : t -> int
val get_pos_y : t -> int

(* Nbmovesview functions *)

val draw : t -> int -> unit
(** [draw nbmovesview value] draw the nbmoves component with walue *)
