open Enemy
open Board
open Goal
open Stack
open Coordinate
open Player
open Tile
open Ally

type state = Loose | Win | Ingame

type game_content = {
  board : board;
  enemies : enemy list;
  goals : goal list;
  nb_moves : int;
}

type game_profile = { id : int; name : string; content : game_content }

(** Type used to represent a game's profile with its [id], [name], [board],
    [ennemies], [goals], [nb_moves] *)

type game = {
  content : game_content;
  player : player_ingame;
  coordinate_stack : coordinate Stack.t;
}
(** Type used to represente the game , it contain [content] the content of the
    game, [player], [coordinate_stack] the stack of coordinate the player wants
    to trigger *)

(* Pretty printers *)

val pp_game_content : Format.formatter -> game_content -> unit
val pp_game_profile : Format.formatter -> game_profile -> unit
val pp_game : Format.formatter -> game -> unit

(* Init functions *)

val init_game_content : board -> enemy list -> goal list -> int -> game_content

val init_game_profile : int -> string -> game_content -> game_profile
(**[init_game_profile id name content] return a new game_profile initialized
   with [id], [name] and [content] *)

val init_game : game_content -> player_ingame -> game
(** [init_game content player] return a new game associated to [content],
    [player] and an empty coordinate_stack *)

(* Game functions *)

val decrease_nb_moves : game -> game
(** [decrease_nb_move game] return [game] with it nb_moves decrease by one *)

val has_lost : game -> bool
(** [has_lost game] return false if nb_moves > 0 *)

val has_won : game -> bool
(** [has_won game] return true if goals are completed *)

val get_game_state : game -> state
(** [get_game_state game ] return the [state] of the game *)

val update_coordinate_stack : coordinate -> game -> game
(** [update_coordinate_stack coord game ] return a new game where the
    coordinate_stack is updated according to [coord] *)

val update_enemies : enemy list -> int -> enemy option * enemy list
(** [update_enemies enemies damage] inflict [damage] to the first enemy and
    return an updated [enemies] *)

val update_player : player_ingame -> tile list -> player_ingame
(** [update_player player clst] return a updated [player] *)

val update_game : game -> game * coordinate list
(** [update_game game coords] return a updated [game] and the list of destructed
    cases coordinate sorted by y axe *)

val fill_game_board : game -> coordinate list -> game * coordinate list
(** [fill_game_board g coords] fill the first line of coordinate of the game
    board, and returns the game with the rest of coordinates *)

val get_goals : game -> goal list
(** [get_goals game] return the goals list of the [game] *)

val get_board : game -> board
(** [get_board game ] return the board of the [game] *)

val get_nb_moves : game -> int
(** [get_nb_moves game] return the number of moves left of the [game] *)

val get_coordinate_stack : game -> coordinate Stack.t
(** [get_coordinate_stack game] return the coordiante_stack of the [game] *)

val get_enemies : game -> enemy list
(** [get_enemies game] return the enemies of the [game]*)

val get_allies : game -> ally_ingame list
(** [get_allis game] return the allies of the [game]*)
