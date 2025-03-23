type ('s, 'a) t = 's -> 'a * 's

let return x s = (x, s)

let bind m f s =
  let a, s = m s in
  f a s

let ( >>= ) = bind
let ( let* ) = bind
let get s = (s, s)
let put s _ = ((), s)
let run m s = m s
