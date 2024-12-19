open Symsuite
open Element
open Tile
open Booster
open Stack

let () =
  let t1 = init_tile Fire (Some (Explosion Horizontal)) in
  let st = Stack.empty in
  let st = Stack.push 1 st in
  match t1 with
  | _ -> ( match Stack.peek st with _ -> print_endline "Hello World")
