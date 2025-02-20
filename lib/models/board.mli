open Coordinate
open Case
open Obstacle
open Element
open Booster

type dimension
(* Type used to represents the dimension of a board with width and height *)

type t
(* Type used to represents the board of the game, with cases in [contents], the dimension
    of the board and the list of obstacle, represented by the coordinates of cases between
    which the barrier is *)

(* Constants *)

val min_height : int
val min_width : int
val max_height : int
val max_width : int

(* Pretty printers *)

val pp_dim : Format.formatter -> dimension -> unit
val pretty_print : Format.formatter -> t -> unit

(* Init functions *)

val init_dimension : ?height:int -> ?width:int -> unit -> dimension
(** [init_dimension witdh height] returns a dimension with its [width] and
    [height] initialized with min_height and min_width *)

val init : int -> dimension -> t
(** [init level dim] returns a board generated considering [level] of it and
    [dim]*)

val is_not_inside : t -> coordinate -> bool
(** [is_not_inside board coord] returns true if the coordinate [coord] is not
    one of [board] *)

(* Getters functions *)

val get_dimension_height : dimension -> int
val get_dimension_width : dimension -> int
val get_dimension : t -> dimension

val get_barriers : t -> ((coordinate * coordinate) * obstacle) list
(** [get_barriers board] returns barriers of the board *)

val get_case : t -> coordinate -> (case, string) result
(** [get_case board coord] returns the element of coordinate [coord] in [board]
*)

val get_possible_moves : t -> coordinate -> (coordinate list, string) result
(** [get_possible_moves board coord] returns the neighbors possible element to
    move from coordinate *)

(* Board functions *)

val is_correct_move : t -> coordinate list -> bool
(** [is_correct_move board coord_lst] returns true if the [coord_lst] is a valid
    list of coordinate, which means that there are connected and have same
    element *)

val update : t -> coordinate list -> t * (case * coordinate) list
(** [update board coord_lst] returns the update board considering a list of
    coordinate [coord_lst] for the move, and the destroyed cases *)

val fill_by_step : t -> coordinate list -> t * coordinate list
(** [fill_by_step board coord_lst] fill the first line of coordinate, and
    returns the new board with the rest *)

val add_booster : t -> element -> booster -> t
(** [add_booster board element boost] add a tile with [element] and [boost] in
    [board] at the first position of board which contains no boost and the same
    [element] *)
