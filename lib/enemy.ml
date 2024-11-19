open Element

type type_enemy = Boss | Basic
type stat_enemy = { pv : int; shield : int }

type enemy = {
  name : string;
  type_enemy : type_enemy;
  stat : stat_enemy;
  resistance : element list;
  weakness : element list;
  pv_remaining : int;
}

(* Pretty printers *)

let pp_enemy _ _ = failwith "TODO"
let pp_ennemies _ _ = failwith "TODO"

(* Init functions *)

let init_enemy _ _ _ _ = failwith "TODO"

(* Enemy functions *)

let attack_enemy _ _ = failwith "TODO"
let is_enemy_dead _ = failwith "TODO"
