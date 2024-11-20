type dimension = { width : int; height : int }

let init_dimension _ _ = failwith "TODO"

module Board = struct
  type 'a t = { contents : 'a list list; dim : dimension }

  let init_board _ _ = failwith "TODO"
  let get_element _ _ = failwith "TODO"
  let get_possible_move _ _ _ = failwith "TODO"
  let is_correct_move _ _ _ = failwith "TODO"
  let update_board _ _ = failwith "TODO"
  let generate_element _ _ = failwith "TODO"
end
