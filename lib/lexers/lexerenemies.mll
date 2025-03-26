{
open Parsers.Parserenemies
exception Error of string
}

let newline = ('\010' | '\013' | "\013\010")

let digit = ['0'-'9']
let unsigned_integer = digit+

let name = ['A'-'Z']['a'-'z']+

rule token = parse
 | newline {NEWLINE}
 | ";" {ENDLINE}
 | "," {SEPARATOR}
 
 | name as n {NAME n}
 | unsigned_integer as i {LEVEL (int_of_string i)}
 | "BASIC" {BASIC}
 | "BOSS" {BOSS}
 | "FIRE" {FIRE}
 | "WATER" {WATER}
 | "LEAF" {LEAF}
 | "LIGHT" {LIGHT}
 | "DARK" {DARK}
 
 | (newline eof) {EOF}
 | _ {raise (Error "Enemies lexing error")}
