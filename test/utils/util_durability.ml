open Symsuite.Models

(* Durability exemples *)
let durability_full = Durability.init 10 10
let durability_partial = Durability.init 10 5
let durability_zero = Durability.init 10 0
