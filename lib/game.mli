open Enemy
open Plateau
open Goal
open Stack
open Coordinatestack

type game_profil = {
  id : int;
  name : string;
  board : board;
  enemies : enemy list;
  goals : goal list;
  nb_moves : int;
}
(** Type used to represent a game's profil with its [id], [name], [board], [ennemies], [goals], [nb_moves] *)


type game = {
  profil : game_profil;
  player : player_ingame;
  coordinate_stack : CoordinateStack.stack;
}
(** Type used to represente the game , it contain [profil] the profil of the game, [player], [coordinate_stack] the stack of coordinate the player wants to trigger *)

(* Pretty printers *)

val pp_game_profil : Formatter.formatter -> game_profil -> unit         
val pp_game : Formatter.formatter -> game -> unit 

(* Init functions *)

val init_game_profil : string -> board -> enemy list -> goal list -> int -> game_profil 
(**[init_game_profil name board enemies goals nb_moves] return a new game_profil *)

val init_game : game_profil -> player_ingame -> game 
(** [init_game profil player] return a new game associated to [profil] and [player] *)


(* Game functions *)

val decrease_nb_moves : int -> int 
(** [decrease_nb_move nb_moves] return [nb_moves] decrease by one if >0 *) 

val is_loose : game_profil -> bool 
(** [is_loose game_profil] return true if nb_moves > 0 *)

val is_win : game_profil -> bool 
(** [is_win game_profil] return true if goals are completed *)

val update_coordinate_stack : coordinate -> game  -> game
(** [update_coordinate_stack coord game ] return a new game where the coordinate_stack is updated according to [coord] *)  

val update_enemies : enemy list -> int -> enemy option * enemy list 
(** [update_enemies enemies damage] inflict [damage] to the first enemy and return an updated [enemies] *)

val update_board : board -> coordinate list -> case list * board 
(** [update_board board coords] update [board] with [coords] and return couple (clst,[board]) with clst the list of case that have been trigger *)

val update_goals : goal list -> case list -> enemy list -> goal list 
(** [update_goals goals clst elst] returns [glst] with its counters possibly reduced according to [clst] and [elst] *)

val update_player : player_ingame -> case list -> player_ingame 
(** [update_player player clst] return a updated [player] *)

val update_game : game -> coordinate list -> game 
(** [update_game game coords] return a updated [game] *)
