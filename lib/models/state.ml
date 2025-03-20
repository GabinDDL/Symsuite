type ('s, 'a) t = 's -> 'a * 's

let return x = fun s -> (x, s)

let bind m f =
 fun s ->
  let a, s = m s in
  f a s

let ( >>= ) = bind
let ( let* ) = bind
let get = fun s -> (s, s)
let put s = fun _ -> ((), s)
let run m s = m s
