open Enemy
open Board
open Goal
open Stack
open Coordinate
open Player
open Case
open Ally

type state = Loose | Win | Ingame

type game_content = {
  board : board;
  enemies : enemy list;
  goals : goal list;
  nb_moves : int;
}

type game_profile = { id : int; name : string; content : game_content }

type game = {
  content : game_content;
  player : player_ingame;
  coordinate_stack : coordinate Stack.t;
}

(* Pretty printers *)

let pp_game_content fmt = function
  | { board; enemies; goals; nb_moves } ->
      Format.fprintf fmt
        "@[<v>{@;board = %a;@;enemies = %a;@;goals = %a;@;nb_moves = %d;@;}@]"
        pp_board board pp_enemies enemies pp_goals goals nb_moves

let pp_game_profile formatter = function
  | { id; name; content } ->
      Format.fprintf formatter
        "@[<v>{ id = %d;@ name = \"%s\";@ content = @[%a@] }@]" id name
        pp_game_content content

let pp_game formatter = function
  | { content; player; coordinate_stack } ->
      Format.fprintf formatter
        "@[<v>{ content = @[%a@];@ player = @[%a@];@ coordinate_stack = @[%a@] \
         }@]"
        pp_game_content content pp_player_ingame player
        (Stack.pp_stack pp_coordinate)
        coordinate_stack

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
    let hd = Stack.peek game.coordinate_stack in
    match hd with
    | Some el when equal el coordinate -> game.coordinate_stack
    | _ ->
        if Stack.is_in coordinate game.coordinate_stack then
          Stack.truncate coordinate game.coordinate_stack
        else Stack.push coordinate game.coordinate_stack
  in
  if is_correct_move game.content.board new_coodinate_stack then
    {
      content = game.content;
      player = game.player;
      coordinate_stack = new_coodinate_stack;
    }
  else game

let update_enemies enemies dmg =
  match enemies with
  | [] -> (None, [])
  | enemy :: t ->
      let new_enemy = attack_enemy enemy dmg in
      if is_enemy_dead new_enemy then (None, t)
      else (Some new_enemy, new_enemy :: t)

let update_player p tiles =
  let new_allies, boosts = update_allies p.allies tiles in
  ({ p with allies = new_allies }, boosts)

let update_game game =
  if List.length game.coordinate_stack < 3 then
    ({ game with coordinate_stack = [] }, [])
  else
    let new_board, cases_and_coords =
      update_board game.content.board game.coordinate_stack
    in
    let cases, coords =
      List.fold_left
        (fun (acc1, acc2) (case, coord) -> (case :: acc1, coord :: acc2))
        ([], []) cases_and_coords
    in
    let coords =
      List.sort
        (fun c1 c2 ->
          if c1.y < c2.y then 1
          else if c1.y > c2.y then -1
          else Int.compare c1.x c2.x)
        coords
    in
    let tiles, _ = split_cases cases in
    let new_player, boosts = update_player game.player tiles in
    let new_board =
      List.fold_left
        (fun acc (element, boost) -> add_booster acc element boost)
        new_board boosts
    in
    let damages = get_damage_player_caused game.player tiles in
    let new_enemy, new_enemies = update_enemies game.content.enemies damages in
    let new_enemy =
      match new_enemy with Some enemy -> [ enemy ] | None -> []
    in
    let new_goals = progress_goals game.content.goals cases new_enemy in
    let new_content =
      {
        board = new_board;
        enemies = new_enemies;
        goals = new_goals;
        nb_moves = max (game.content.nb_moves - 1) 0;
      }
    in
    ( { content = new_content; player = new_player; coordinate_stack = [] },
      coords )

let fill_game_board game coords =
  let b, coords = fill_board_by_step game.content.board coords in
  ({ game with content = { game.content with board = b } }, coords)

let get_goals g = g.content.goals
let get_board g = g.content.board
let get_nb_moves g = g.content.nb_moves
let get_enemies g = g.content.enemies
let get_coordinate_stack g = g.coordinate_stack
let get_allies g = g.player.allies
