type ('s, 'a) t = 's -> 'a * 's

val return : 'a -> ('s, 'a) t
val bind : ('s, 'a) t -> ('a -> ('s, 'b) t) -> ('s, 'b) t
val ( >>= ) : ('s, 'a) t -> ('a -> ('s, 'b) t) -> ('s, 'b) t
val ( let* ) : ('s, 'a) t -> ('a -> ('s, 'b) t) -> ('s, 'b) t
val get : ('s, 's) t
val put : 's -> ('s, unit) t
val run : ('s, 'a) t -> 's -> 'a * 's
