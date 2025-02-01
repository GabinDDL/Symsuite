module Stack = struct
  type 'a t = 'a list
  type 'a stack = 'a t

  let empty = []
  let push x stack = x :: stack
  let pop = function [] -> failwith "Empty stack" | x :: xs -> (x, xs)
  let peek = function [] -> None | x :: _ -> Some x
  let is_empty stack = stack = []

  let pp_stack fmt pp_element stack =
    List.iter (Format.fprintf fmt "%a;" pp_element) stack
end
