module Stack = struct
  type 'a t = 'a list
  type 'a stack = 'a t

  let empty = []
  let push x stack = x :: stack
  let pop = function [] -> failwith "Empty stack" | x :: xs -> (x, xs)
  let peek = function [] -> None | x :: _ -> Some x
  let is_empty stack = stack = []

  let is_in e stack =
    let rec aux = function
      | [] -> false
      | x :: _ when x = e -> true
      | _ :: xs -> aux xs
    in
    aux stack

  let truncate e stack =
    let rec aux = function
      | [] -> stack
      | x :: xs when x = e -> xs
      | _ :: xs -> aux xs
    in
    aux stack

  let pp_stack pp_element fmt stack =
    List.iter (Format.fprintf fmt "%a;" pp_element) stack
end
