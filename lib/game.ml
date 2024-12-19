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
let init_game_content board enemies goals nb_moves =
  { board; enemies; goals; nb_moves }

let init_game_profile id name content = { id; name; content }

let init_game content player_ig =
  { content; player = player_ig; coordinate_stack = Stack.empty }

(* Game functions *)

let decrease_nb_moves game =
  {
    content =
      init_game_content game.content.board game.content.enemies
        game.content.goals
        (game.content.nb_moves - 1);
    player = game.player;
    coordinate_stack = game.coordinate_stack;
  }

let has_lost game = game.content.nb_moves <= 0
let has_won game = is_every_goals_finished game.content.goals

let get_game_state game =
  if has_won game then Win else if has_lost game then Loose else Ingame

let update_coordinate_stack coordinate game =
  let new_coodinate_stack =
    if Stack.is_in coordinate game.coordinate_stack then
      Stack.truncate coordinate game.coordinate_stack
    else Stack.push coordinate game.coordinate_stack
  in
  {
    content = game.content;
    player = game.player;
    coordinate_stack = new_coodinate_stack;
  }

let update_enemies enemies dmg =
  match enemies with
  | [] -> (None, [])
  | enemy :: t ->
      let new_enemy = attack_enemy enemy dmg in
      if is_enemy_dead new_enemy then (None, t)
      else (Some new_enemy, new_enemy :: t)

let update_board _ _ = failwith "TODO"
let update_goals _ _ _ = failwith "TODO"
let update_player _ _ = failwith "TODO"
let update_game _ _ = failwith "TODO" 
   
