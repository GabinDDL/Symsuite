{
open Parsers.Parsergoals
exception Error of string
}

let newline = ('\010' | '\013' | "\013\010")

let digit = ['0'-'9']
let unsigned_integer = digit+

rule token = parse
 | newline {NEWLINE}
 | ";" {ENDLINE}
 | ":" {LINK}
 
 | unsigned_integer as i {NB (int_of_string i)}
 | "FIRE" {FIRE}
 | "WATER" {WATER}
 | "LEAF" {LEAF}
 | "DARK" {DARK}
 | "LIGHT" {LIGHT}
 | "OBSTACLE" {OBSTACLE}
 | "BASIC" {BASIC}
 | "BOSS" {BOSS}
 
 | (newline eof) {EOF}
 | _ {raise (Error "Goals lexing error")}
