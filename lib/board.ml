open Case
open Coordinate
open Obstacle

type dimension = { width : int; height : int }

let init_dimension _ _ = failwith "TODO"

type board = {
  contents : case list list;
  dim : dimension;
  barriers : ((coordinate * coordinate) * obstacle) list;
}

let init_board _ _ = failwith "TODO"
let get_element _ _ = failwith "TODO"
let get_possible_move _ _ = failwith "TODO"
let is_correct_move _ _ = failwith "TODO"
let update_board _ _ = failwith "TODO"
let generate_element _ _ = failwith "TODO"
