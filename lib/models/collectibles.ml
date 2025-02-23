type t = { copper_coins : int; silver_coins : int }

(* Pretty printers *)

let pretty_print fmt c =
  Format.fprintf fmt "Copper coins : %d\nSilver coins : %d" c.copper_coins
    c.silver_coins

(* Init functions *)

let init () = { copper_coins = 0; silver_coins = 0 }

(* Getter functions *)

let get_copper_coins_number c = c.copper_coins
let get_silver_coins_number c = c.silver_coins

(* Collectibles functions *)

let increase_copper_coins c n =
  if n > 0 then { c with copper_coins = c.copper_coins + n } else c

let increase_silver_coins c n =
  if n > 0 then { c with silver_coins = c.silver_coins + n } else c

let decrease_copper_coins c n =
  if n > 0 then { c with copper_coins = max (c.copper_coins - n) 0 } else c

let decrease_silver_coins c n =
  if n > 0 then { c with silver_coins = max (c.silver_coins - n) 0 } else c
