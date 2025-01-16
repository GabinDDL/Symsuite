module Stack : sig
  type 'a t = 'a list
  type 'a stack = 'a t

  val empty : 'a stack
  val push : 'a -> 'a stack -> 'a stack
  val pop : 'a stack -> 'a * 'a stack
  val peek : 'a stack -> 'a option
  val is_empty : 'a stack -> bool
  val truncate : 'a -> 'a stack -> 'a stack
  val is_in : 'a -> 'a stack -> bool

  val pp_stack :
    (Format.formatter -> 'a -> unit) -> Format.formatter -> 'a stack -> unit
end
