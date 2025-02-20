type t = Explosion of Zone.t | Transform of Zone.t * Element.t

(** type used to represent different type of booster:
    - [Explosion] : destroy/reduce the durability of tile/obstacle
    - [Trasnform] : transform tile into the booster element*)

(* To string *)

val to_string : t -> string

(* Pretty printer *)

val pp : Format.formatter -> t -> unit

(* Booster's function*)

val init_explosion : Zone.t -> t
val init_transform : Zone.t -> Element.t -> t
