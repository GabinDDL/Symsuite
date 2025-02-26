type t = Explosion of Zone.t | Transform of Zone.t

(** type used to represent different type of booster:
    - [Explosion] : destroy/reduce the durability of tile/obstacle
    - [Trasnform] : transform tile into an element*)

(* To string *)

val to_string : t -> string

(* Pretty printer *)

val pp : Format.formatter -> t -> unit

(* Booster's function*)

val init_explosion : Zone.t -> t
(** [init_explosion zone] return a booster of type Explosion with a zone [zone]*)

val init_transform : Zone.t -> t
(** [init_transform zone] return a booster of type Transform with a zone [zone]
*)
