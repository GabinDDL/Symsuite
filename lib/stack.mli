module Stack (Elem : sig
  type t
end) : sig
  type t = Elem.t
  type stack = t list

  val empty : stack
  val push : t -> stack -> stack
  val pop : stack -> t * stack
  val peek : stack -> t option
  val is_empty : stack -> bool
end
