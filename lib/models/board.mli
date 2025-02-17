open Coordinate
open Case
open Obstacle
open Element
open Booster

type dimension = { width : int; height : int }

val init_dimension : int -> int -> dimension
(** [init_dimension witdh height] returns a dimension with its [width] and
    [height] *)

type board
(* Type used to represents the board of the game, with cases in [contents], the dimension
    of the board and the list of obstacle, represented by the coordinates of cases between
    which the barrier is *)

val init_board : int -> dimension -> board
(** [init_board level dim] returns a board generate considering [level] of it
    and [dim]*)

val is_not_in_board : board -> coordinate -> bool
(** [is_not_in_board board coord] returns true if the coordinate [coord] is not
    one of [board] *)

val get_barriers : board -> ((coordinate * coordinate) * obstacle) list
(** [get_barriers board] returns barriers of the board *)

val get_case_of_board : board -> coordinate -> (case, string) result
(** [get_case_of_board board coord] returns the element of coordinate [coord] in
    [board] *)

val get_possible_moves : board -> coordinate -> (coordinate list, string) result
(** [get_possible_move board coord] returns the neighbors possible element to
    move from coordinate *)

val is_correct_move : board -> coordinate list -> bool
(** [is_correct_move board coord_lst] returns true if the [coord_lst] is a valid
    list of coordinate, which means that there are connected and have same
    element *)

val update_board : board -> coordinate list -> board * (case * coordinate) list
(** [update_board board coord_lst] returns the update board considering a list
    of coordinate [coord_lst] for the move, and the destroyed cases *)

val fill_board_by_step : board -> coordinate list -> board * coordinate list
(** [fill_board_by_step board coord_lst] fill the first line of coordinate, and
    returns the new board with the rest *)

val add_booster : board -> element -> booster -> board
(** [add_booster board element boost] add a tile with [element] and [boost] in
    [board] at the first position of board which contains no boost and the same
    [element] *)

(* Pretty printer *)
val pp_dim : Format.formatter -> dimension -> unit
val pp_board : Format.formatter -> board -> unit
val get_dimension : board -> dimension
