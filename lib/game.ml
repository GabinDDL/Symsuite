open Enemy
open Board
open Goal
open Stack
open Coordinate
open Player

type state = Loose | Win | Ingame

type game_content = {
  board : board;
  enemies : enemy list;
  goals : goal list;
  nb_moves : int;
}

type game_profile = { id : int; name : string; content : game_content }

(** Type used to represent a game's profile with its [id], [name], [board], [ennemies], [goals], [nb_moves] *)

type game = {
  content : game_content;
  player : player_ingame;
  coordinate_stack : coordinate Stack.t;
}

(* To string *)

let to_string_game_content _ = failwith "TODO"
let to_string_game_profile _ = failwith "TODO"
let to_string_game _ = failwith "TODO"

(* Pretty printers *)

let pp_game_content _ _ = failwith "TODO"
let pp_game_profile _ _ = failwith "TODO"
let pp_game _ _ = failwith "TODO"

(* Init functions *)
let init_game_content _ _ _ _ = failwith "TODO"
let init_game_profile _ _ _ = failwith "TODO"
let init_game _ _ = failwith "TODO"

(* Game functions *)

let decrease_nb_moves _ = failwith "TODO"
let is_loose _ = failwith "TODO"
let is_win _ = failwith "TODO"
let get_game_state _ = failwith "TODO"
let update_coordinate_stack _ _ = failwith "TODO"
let update_enemies _ _ = failwith "TODO"
let update_board _ _ = failwith "TODO"
let update_goals _ _ _ = failwith "TODO"
let update_player _ _ = failwith "TODO"
let update_game _ _ = failwith "TODO"
