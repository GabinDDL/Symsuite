type 'a t

val from_list : 'a list -> 'a t
val has_right : 'a t -> bool
val has_left : 'a t -> bool
val mv_left : 'a t -> 'a t
val mv_right : 'a t -> 'a t
val assoc_find : ('a * 'b) t -> 'a -> 'b option
val assoc_iter : ('b -> unit) -> ('a * 'b) t -> unit
