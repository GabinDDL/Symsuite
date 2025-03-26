{
open Parsers.Parserboard
exception Error of string
}

let newline = ('\010' | '\013' | "\013\010")

let digit = ['0'-'9']
let unsigned_integer = digit+

rule token = parse
 | newline {NEWLINE}
 | ";" {ENDLINE}
 | "," {SEPARATOR}
 
 | "V" {VOID}
 | "U" {UNBREAKABLE}
 | "E" {ELEMENT}
 | unsigned_integer as n {BREAKABLE (int_of_string n)}
 
 | (newline eof) {EOF}
 | _ {raise (Error "Board lexing error")}
