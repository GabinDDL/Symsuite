
{
open Parsers.Parsernbmoves
exception Error of string
}

let newline = ('\010' | '\013' | "\013\010")

let digit = ['0'-'9']
let unsigned_integer = digit+

rule token = parse
 | unsigned_integer as i {NBMOVES (int_of_string i)}
 
 | (newline eof) {EOF}
 | _ {raise (Error "Nbmoves lexing error")}
