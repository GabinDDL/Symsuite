module Stack : sig
  type 'a t
  type 'a stack = 'a t

  val empty : 'a stack
  val push : 'a -> 'a stack -> 'a stack
  val pop : 'a stack -> 'a * 'a stack
  val peek : 'a stack -> 'a option
  val is_empty : 'a stack -> bool
  val to_string : 'a stack -> (string -> 'a -> string) -> string
end
