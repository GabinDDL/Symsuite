type zone = Horizontal | Vertical | Cross | Square
type booster = Explosion of zone | Transform of zone

(* Pretty printers *)

let pp_zone _ _ = failwith "TODO"
let pp_booster _ _ = failwith "TODO"

(* Booster functions *)
