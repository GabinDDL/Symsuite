type state =
  | Lost
  | Won
  | Ingame
      (** Type used to represent a game's state , it has three state [Lost] ,
          [Won] or [Ingame] *)

type content
(** Type used to represent game's content with its [board], [enemies], [goals]
    and [nb_moves]*)

type profile
(** Type used to represent a game's profile with its [id], [name], [board],
    [ennemies], [goals], [nb_moves] *)

type t
(** Type used to represente the game , it contain [content] the content of the
    game, [player], [coordinate_stack] the stack of coordinate the player wants
    to trigger *)

(* Pretty printers *)
val pp_state : Format.formatter -> state -> unit
val pp_content : Format.formatter -> content -> unit
val pp_profile : Format.formatter -> profile -> unit
val pp : Format.formatter -> t -> unit

(* Init functions *)

val init_content : Board.t -> Enemy.t list -> Goals.t -> int -> content

val init_profile : int -> string -> content -> profile
(**[init_profile id name content] return a new game_profile initialized with
   [id], [name] and [content] *)

val init : content -> Player.ingame_content -> t
(** [init content player] return a new game associated to [content], [player]
    and an empty coordinate_stack *)

(* Game functions *)

val decrease_nb_moves : t -> t
(** [decrease_nb_moves game] return [game] with it nb_moves decrease by one *)

val has_lost : t -> bool
(** [has_lost game] return false if nb_moves > 0 *)

val has_won : t -> bool
(** [has_won game] return true if goals are completed *)

val get_game_state : t -> state
(** [get_game_state game ] return the [state] of the game *)

val update_coordinate_stack : Coordinate.t -> t -> t
(** [update_coordinate_stack coord game ] return a new game where the
    coordinate_stack is updated according to [coord] *)

val get_coordinate_stack_length : t -> int
(** [get_coordinate_stack_length game] return length of game coordinate stack *)

val update : t -> t * Coordinate.t list
(** [update game coords] return a updated [game] and the list of destructed
    cases coordinate sorted by y axe *)

val fill_game_board : t -> Coordinate.t list -> t * Coordinate.t list
(** [fill_game_board g coords] fill the first line of coordinate of the game
    board, and returns the game with the rest of coordinates *)

val get_goals : t -> Goals.t
(** [get_goals game] return the goals list of the [game] *)

val get_board : t -> Board.t
(** [get_board game ] return the board of the [game] *)

val get_nb_moves : t -> int
(** [get_nb_moves game] return the number of moves left of the [game] *)

val get_coordinate_stack : t -> Coordinate.t Stack.t
(** [get_coordinate_stack game] return the coordiante_stack of the [game] *)

val get_enemies : t -> Enemy.t list
(** [get_enemies game] return the enemies of the [game]*)

val get_allies : t -> Ally.ingame_content list
(** [get_allis game] return the allies of the [game]*)

val get_content_from_profile : profile -> content
val get_id_from_profile : profile -> int

val clear_coordinate_stack : t -> t
(** [clear_coordinate_stack game ] return [game] with its coordinate_stack
    cleared *)
