module Stack (Elem : sig
  type t
end) =
struct
  type t = Elem.t
  type stack = t list

  let empty : stack = []
  let push (x : t) (s : stack) : stack = x :: s

  let pop (s : stack) : t * stack =
    match s with [] -> failwith "Stack is empty" | x :: xs -> (x, xs)

  let peek (s : stack) : t option = match s with [] -> None | x :: _ -> Some x
  let is_empty (s : stack) : bool = s = []
end
