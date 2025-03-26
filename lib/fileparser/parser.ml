open Parsers
open Lexers

let resources_directory = "resources/"
let board_directory = resources_directory ^ "boards/"
let enemies_directory = resources_directory ^ "enemies/"
let nbmoves_directory = resources_directory ^ "nbmoves/"
let goals_directory = resources_directory ^ "goals/"

let parse_file filename parser lexer =
  try
    let ic = open_in filename in
    let lexbuf = Lexing.from_channel ic in
    let result = parser lexer lexbuf in
    close_in ic;
    Result.ok result
  with _ -> Result.error "Cannot parse the level file"

let get_level_board level =
  if level < 0 then Result.error "Wrong level number"
  else
    parse_file
      (board_directory ^ "board" ^ string_of_int level ^ ".txt")
      Parserboard.board Lexerboard.token

let get_level_enemies level =
  if level < 0 then Result.error "Wrong level number"
  else
    parse_file
      (enemies_directory ^ "enemies" ^ string_of_int level ^ ".txt")
      Parserenemies.enemies Lexerenemies.token

let get_level_nbmoves level =
  if level < 0 then Result.error "Wrong level number"
  else
    parse_file
      (nbmoves_directory ^ "nbmoves" ^ string_of_int level ^ ".txt")
      Parsernbmoves.nbmoves Lexernbmoves.token

let get_level_goals level =
  if level < 0 then Result.error "Wrong level number"
  else
    parse_file
      (goals_directory ^ "goals" ^ string_of_int level ^ ".txt")
      Parsergoals.goals Lexergoals.token
