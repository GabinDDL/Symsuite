open Parsers
open Lexers

let resources_directory = "resources/"
let board_directory = resources_directory ^ "boards/"

let parse_file filename parser lexer =
  let ic = open_in filename in
  let lexbuf = Lexing.from_channel ic in
  let result = parser lexer lexbuf in
  close_in ic;
  try Result.ok result with _ -> Result.error "Cannot parse the level file"

let get_level_board level =
  if level < 0 then Result.error "Wrong level number"
  else
    parse_file
      (board_directory ^ "board" ^ string_of_int level ^ ".txt")
      Parserboard.board Lexerboard.token
