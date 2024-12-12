type collectibles = { copper_coins : int; silver_coins : int }

let pp_collectibles fmt c =
  Format.fprintf fmt "Copper coins : %d\nSilver coins : %d" c.copper_coins
    c.silver_coins

let init_collectibles () = { copper_coins = 0; silver_coins = 0 }
let increase_copper_coins c n = { c with copper_coins = c.copper_coins + n }
let increase_silver_coins c n = { c with silver_coins = c.silver_coins + n }

let decrease_copper_coins c n =
  { c with copper_coins = max (c.copper_coins - n) 0 }

let decrease_silver_coins c n =
  { c with silver_coins = max (c.silver_coins - n) 0 }
