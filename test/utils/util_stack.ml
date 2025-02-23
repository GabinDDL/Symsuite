open Symsuite.Models

(* Fictives examples *)
let example_coord_stack =
  let st = Stack.empty in
  let st = Stack.push Coordinate.{ x = 1; y = 2 } st in
  let st = Stack.push Coordinate.{ x = 2; y = 1 } st in
  Stack.push Coordinate.{ x = 10; y = 20 } st

let example_empty_stack = Stack.empty
