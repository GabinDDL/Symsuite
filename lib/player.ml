open Ally
open Collectibles

type stat_player = { attack : int }
type player_profile = { name : string; stat : stat_player }

type player = {
  profile : player_profile;
  allies : allies_profile;
  collectibles : collectibles;
}

type player_ingame = { profile : player_profile; allies : allies_ingame }

(* Pretty printers *)

let pp_stat_player fmt s = Format.fprintf fmt "Attack : %d" s.attack

let pp_player_profile fmt p =
  Format.fprintf fmt "Player profile :\nName : %s\nStat : %a" p.name
    pp_stat_player p.stat

let pp_player fmt (p : player) =
  Format.fprintf fmt "Player : %a\nAllies profile :\n%a\nCollectibles : %a"
    pp_player_profile p.profile pp_allies_profile p.allies pp_collectibles
    p.collectibles

let pp_player_ingame fmt p =
  Format.fprintf fmt "Player : %a\nAllies :\n%a" pp_player_profile p.profile
    pp_allies_ingame p.allies

(* Init functions *)

let init_stat_player () = { attack = 1 }
let init_player_profile name = { name; stat = init_stat_player () }

let init_player name =
  {
    profile = init_player_profile name;
    allies = [];
    collectibles = init_collectibles ();
  }

let init_player_ingame (p : player) =
  { profile = p.profile; allies = init_allies_ingame p.allies }

(* Player functions *)

let can_increase_level_of_ally (p : player) id =
  can_increase_ally_level_of p.allies id p.collectibles

let increase_level_of_ally (p : player) id =
  match increase_ally_level_of p.allies id p.collectibles with
  | Ok (allies, collectibles) -> Result.ok { p with allies; collectibles }
  | Error _ as e -> e

let add_ally (p : player) ally =
  if List.exists (fun a -> ally.element = a.element) p.allies then
    Result.error "There is already a same element in allies of player"
  else Result.ok { p with allies = ally :: p.allies }

let update_allies_of_player p tlst =
  let allies, tiles = update_allies p.allies tlst in
  ({ p with allies }, tiles)

let get_damage_allies_of_player_caused p tlst el el_opt =
  get_damage_allies_caused p.allies tlst el el_opt

let get_damage_player_caused p tlst = List.length tlst * p.profile.stat.attack
