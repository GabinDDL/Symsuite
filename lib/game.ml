open Enemy
open Board
open Goal
open Stack
open Coordinate
open Case
open Player

type state = Loose | Win | Ingame

type game_profil = {
  id : int;
  name : string;
  board : case Board.t;
  enemies : enemy list;
  goals : goal list;
  nb_moves : int;
}

type game = {
  profil : game_profil;
  player : player_ingame;
  coordinate_stack : coordinate Stack.t;
}

(* Pretty printers *)

let pp_game_profil _ _ = failwith "TODO"
let pp_game _ _ = failwith "TODO"

(* Init functions *)

let init_game_profil _ _ _ _ _ = failwith "TODO"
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
