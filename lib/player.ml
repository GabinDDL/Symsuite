open Ally
open Collectibles

type stat_player = { attack : int }
type player_profile = { name : string; level : int; stat : stat_player }

type player = {
  profile : player_profile;
  allies : allies_profile;
  collectibles : collectibles;
}

type player_ingame = { profile : player_profile; allies : allies_ingame }

(* Pretty printers *)

let pp_player _ _ = failwith "TODO"
let pp_player_ingame _ _ = failwith "TODO"

(* Init functions *)

let init_player _ = failwith "TODO"
let init_player_ingame _ = failwith "TODO"

(* Player functions *)

let increase_level _ = failwith "TODO"
let can_increase_level_of_ally _ _ = failwith "TODO"
let increase_level_of_ally _ _ = failwith "TODO"
let add_ally _ _ = failwith "TODO"
let can_use_ally _ _ = failwith "TODO"
let use_ally _ _ = failwith "TODO"
let get_damage_ally_of_player_caused _ _ _ = failwith "TODO"
let get_damage_player_caused _ _ _ = failwith "TODO"
