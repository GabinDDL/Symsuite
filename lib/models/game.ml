type state = Lost | Won | Ingame

type content = {
  board : Board.t;
  enemies : Enemy.t list;
  goals : Goals.t;
  nb_moves : int;
}

type profile = { id : int; name : string; content : content }

type t = {
  content : content;
  player : Player.ingame_content;
  coordinate_stack : Coordinate.t Stack.t;
}

(* Pretty printers *)

let pp_state fmt = function
  | Lost -> Format.fprintf fmt "Lost"
  | Won -> Format.fprintf fmt "Win"
  | Ingame -> Format.fprintf fmt "Ingame"

let pp_content fmt = function
  | { board; enemies; goals; nb_moves } ->
      Format.fprintf fmt
        "@[<v>{@;board = %a;@;enemies = %a;@;goals = %a;@;nb_moves = %d;@;}@]"
        (fun fmt board ->
          let _, _ = State.run (Board.pretty_print fmt) board in
          ())
        board Enemy.pp_list enemies Goals.pretty_print goals nb_moves

let pp_profile formatter = function
  | { id; name; content } ->
      Format.fprintf formatter
        "@[<v>{ id = %d;@ name = \"%s\";@ content = @[%a@] }@]" id name
        pp_content content

let pp formatter = function
  | { content; player; coordinate_stack } ->
      Format.fprintf formatter
        "@[<v>{ content = @[%a@];@ player = @[%a@];@ coordinate_stack = @[%a@] \
         }@]"
        pp_content content Player.pp_ingame_content player
        (Stack.pp Coordinate.pp) coordinate_stack

(* Init functions *)
let init_content board enemies goals nb_moves =
  { board; enemies; goals; nb_moves }

let init_profile id name content = { id; name; content }

let init content player_ig =
  { content; player = player_ig; coordinate_stack = Stack.empty }

(* Game functions *)

let decrease_nb_moves game =
  {
    content =
      init_content game.content.board game.content.enemies game.content.goals
        (game.content.nb_moves - 1);
    player = game.player;
    coordinate_stack = game.coordinate_stack;
  }

let has_lost game = game.content.nb_moves <= 0
let has_won game = Goals.is_all_finished game.content.goals

let get_game_state game =
  if has_won game then Won else if has_lost game then Lost else Ingame

let update_coordinate_stack coordinate game =
  let new_coodinate_stack =
    let hd = Stack.peek game.coordinate_stack in
    match hd with
    | Some el when Coordinate.equal el coordinate -> game.coordinate_stack
    | _ ->
        if Stack.is_in coordinate game.coordinate_stack then
          Stack.truncate coordinate game.coordinate_stack
        else Stack.push coordinate game.coordinate_stack
  in
  let correct_move, _ =
    State.run (Board.is_correct_move new_coodinate_stack) game.content.board
  in
  if correct_move then
    {
      content = game.content;
      player = game.player;
      coordinate_stack = new_coodinate_stack;
    }
  else game

let get_coordinate_stack_length game = Stack.length game.coordinate_stack

let update game =
  if List.length game.coordinate_stack < 3 then
    ({ game with coordinate_stack = [] }, [])
  else
    let cases_and_coords, new_board =
      State.run (Board.update game.coordinate_stack) game.content.board
    in
    let cases, coords =
      List.fold_left
        (fun (acc1, acc2) (case, coord) -> (case :: acc1, coord :: acc2))
        ([], []) cases_and_coords
    in
    let coords =
      List.sort
        (fun c1 c2 ->
          if c1.Coordinate.y < c2.Coordinate.y then 1
          else if c1.Coordinate.y > c2.Coordinate.y then -1
          else Int.compare c1.Coordinate.x c2.Coordinate.x)
        coords
    in
    let tiles, _ = Case.split_cases cases in
    let new_player, boosts = Player.update_content game.player tiles in

    let new_board =
      List.fold_left
        (fun acc (element, boost) ->
          let (), new_board = State.run (Board.add_booster element boost) acc in
          new_board)
        new_board boosts
    in
    let damages =
      Player.get_damages_caused game.player tiles game.content.enemies
    in
    let new_enemy, new_enemies =
      Enemy.update_list game.content.enemies damages
    in
    let new_enemy =
      match new_enemy with Some enemy -> [ enemy ] | None -> []
    in
    let new_goals = Goals.progress game.content.goals cases new_enemy in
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
  let coords, b = State.run (Board.fill_by_step coords) game.content.board in
  ({ game with content = { game.content with board = b } }, coords)

let clear_coordinate_stack game = { game with coordinate_stack = [] }
let get_goals g = g.content.goals
let get_board g = g.content.board
let get_nb_moves g = g.content.nb_moves
let get_enemies g = g.content.enemies
let get_coordinate_stack g = g.coordinate_stack
let get_allies g = Player.get_allies_of_content g.player
let get_content_from_profile (gp : profile) = gp.content
let get_id_from_profile (gp : profile) = gp.id
