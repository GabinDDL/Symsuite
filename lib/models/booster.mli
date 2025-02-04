open Element

type zone = Horizontal | Vertical | Cross | Square

(** Type used to represent the zone that a booster take effect :
    - [Horizontal] : a horizontal line
    - [Vertical] : a vertical line
    - [Cross] : a cross with the booster in the center
    - [Square] : a square of 3x3 with the booster in the center*)

type booster = Explosion of zone | Transform of zone * element

(** type used to represent different type of booster:
    - [Explosion] : destroy/reduce the durability of tile/obstacle
    - [Trasnform] : transform tile into the booster element*)

(* To string *)

val to_string_zone : zone -> string
val to_string_booster : booster -> string

(* Pretty printer *)

val pp_zone : Format.formatter -> zone -> unit
val pp_booster : Format.formatter -> booster -> unit

(* Booster's function*)

val init_booster_explosion : zone -> booster
val init_booster_transform : zone -> element -> booster
