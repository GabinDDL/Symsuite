type t =
  | Horizontal
  | Vertical
  | Cross
  | Square
      (** Type used to represent the zone that a booster take effect :
          - [Horizontal] : a horizontal line
          - [Vertical] : a vertical line
          - [Cross] : a cross with the booster in the center
          - [Square] : a square of 3x3 with the booster in the center*)

val to_string : t -> string
val pp : Format.formatter -> t -> unit
