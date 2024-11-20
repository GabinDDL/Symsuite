open Coordinate

type dimension = { width : int; height : int }

val init_dimension : int -> int -> dimension
(** [init_dimension witdh height] returns a dimension with its [width] and [height] *)

module Board : sig
  type 'a t = { contents : 'a list list; dim : dimension }

  val init_board : int -> dimension -> 'a t
  (** [init_board level dim] returns a board generate considering [level] of it and [dim]*)

  val get_element : 'a t -> coordinate -> 'a
  (** [get_element board coord] returns the element of coordinate [coord] in [board] *)

  val get_possible_move :
    'a t -> coordinate -> ('a -> 'a -> bool) -> coordinate list
  (** [get_possible_move board coord is_possible] returns the neighbors possible element to move 
   from coordinate considering the function is_possible *)

  val is_correct_move : 'a t -> coordinate list -> ('a -> 'a -> bool) -> bool
  (** [is_correct_move board coord_lst is_possible] returns true if the [coord_lst] is
    a valid list of coordinate, which means that there are connected and is_possible is
    true for every element *)

  val update_board : 'a t -> coordinate list -> 'a t
  (** [update_board board coord_lst] returns the update board considering a list of
   coordinate [coord_lst] for the move*)

  val generate_element : 'a t -> 'a -> 'a t
  (** [generate_element board element] generates [element] in [board] *)
end
