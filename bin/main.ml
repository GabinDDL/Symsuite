open Symsuite
open Element
open Tile
open Booster

let () =
  let t1 = { element = Fire; boost = Some (Explosion Horizontal) } in
  match t1 with _ -> print_endline "Hello World"
