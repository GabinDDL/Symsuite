module Stack = struct
  type 'a t = 'a list
  type 'a stack = 'a t

  let empty = []
  let push x stack = x :: stack
  let pop = function [] -> failwith "Empty stack" | x :: xs -> (x, xs)
  let peek = function [] -> None | x :: _ -> Some x
  let is_empty stack = stack = []
  let to_string_stack stack f = List.fold_left f "" stack
  let pp_stack fmt f stack = Format.fprintf fmt "%s" (to_string_stack f stack)
end
