open Element
open Booster

type type_ally = Brute | Multiple
type stat_ally = { attack : int }

type ally_profile = {
  name : string;
  type_ally : type_ally;
  level : int;
  element : element;
  stat : stat_ally;
  booster : booster;
  can_use_limit : int;
}

type ally_ingame = { profile : ally_profile; use_counter : int }
type allies_profile = ally_profile list
type allies_ingame = ally_ingame list

(* Pretty printers *)

let pp_ally_profile _ _ = failwith "TODO"
let pp_ally_ingame _ _ = failwith "TODO"
let pp_allies_profile _ _ = failwith "TODO"
let pp_allies_ingame _ _ = failwith "TODO"

(* Init functions *)

let init_ally _ _ _ = failwith "TODO"
let init_allies_ingame _ = failwith "TODO"

(* Ally functions *)

let can_increase_ally_level _ _ = failwith "TODO"
let can_increase_ally_level_of _ _ _ = failwith "TODO"
let increase_ally_level _ _ = failwith "TODO"
let increase_ally_level_of _ _ _ = failwith "TODO"
let update_ally _ _ = failwith "TODO"
let update_ally_of _ _ _ = failwith "TODO"
let get_damage_ally_caused _ _ _ = failwith "TODO"
let get_damage_ally_caused_of _ _ _ _ = failwith "TODO"
