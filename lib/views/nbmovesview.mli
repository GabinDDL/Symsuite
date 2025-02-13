type nbmovesview = { pos_x : int; pos_y : int }

val init_nbmovesview : int -> int -> nbmovesview
(** [init_nbmovesview pos_x pos_y nb_moves] initialized a new nb_movesview  *)

val draw : nbmovesview -> int -> unit
(** [draw nbmovesview] draw the nbmoves component*)
