type stat = { attack : int }
(** Type used to characterized base stat of player like [attack] *)

type profile = { name : string; stat : stat; level : int }

type t = {
  profile : profile;
  allies : Ally.profile list;
  collectibles : Collectibles.t;
}

type ingame_content = { profile : profile; allies : Ally.ingame_content list }

(* Pretty printers *)

let pp_stat fmt s = Format.fprintf fmt "Attack : %d" s.attack

let pp_profile fmt p =
  Format.fprintf fmt "Player profile :\nName : %s\nLevel : %d\nStat : %a" p.name
    p.level pp_stat p.stat

let pretty_print fmt (p : t) =
  Format.fprintf fmt "Player : %a\nAllies profile :\n%a\nCollectibles : %a"
    pp_profile p.profile Ally.pp_profile_list p.allies Collectibles.pretty_print
    p.collectibles

let pp_ingame_content fmt p =
  Format.fprintf fmt "Player : %a\nAllies :\n%a" pp_profile p.profile
    Ally.pp_ingame_content_list p.allies

(* Init functions *)

let init_stat () = { attack = 1 }
let init_profile name = { name; level = 1; stat = init_stat () }

let init name =
  {
    profile = init_profile name;
    allies = [];
    collectibles = Collectibles.init ();
  }

let init_ingame_content (p : t) =
  { profile = p.profile; allies = Ally.init_ingame_contents p.allies }

(* Getter functions *)

let get_name p = p.name
let get_profile (p : t) = p.profile
let get_profile_of_content (c : ingame_content) = c.profile
let get_allies (p : t) = p.allies
let get_allies_of_content (c : ingame_content) = c.allies
let get_collectibles p = p.collectibles
let get_number_of_allies (p : t) = List.length p.allies
let get_level (p : t) = p.profile.level
(* Player functions *)

let can_increase_level_of_ally (p : t) id =
  Ally.can_increase_level_of id p.collectibles p.allies

let increase_level_of_ally (p : t) id =
  match Ally.increase_level_of id p.collectibles p.allies with
  | Ok (allies, collectibles) -> Result.ok { p with allies; collectibles }
  | Error _ as e -> e

let change_booster_type_of_ally (p : t) id =
  match Ally.change_booster_type_of id p.allies with
  | Ok allies -> Result.ok { p with allies }
  | Error _ as e -> e

let change_booster_zone_of_ally (p : t) id =
  match Ally.change_booster_zone_of id p.allies with
  | Ok allies -> Result.ok { p with allies }
  | Error _ as e -> e

let add_ally (p : t) ally =
  let ally_element = Ally.get_element ally in
  if List.exists (fun a -> ally_element = Ally.get_element a) p.allies then
    Result.error "There is already a same element in allies of player"
  else Result.ok { p with allies = ally :: p.allies }

let update_content p tlst =
  let new_allies, boosts = Ally.update_content_list p.allies tlst in
  ({ p with allies = new_allies }, boosts)

let get_damage_allies_caused p tlst el el_opt =
  Ally.get_damages_caused_of_list p.allies tlst el el_opt

let get_damage_allies_cause_on_first_enemy p tlst enemies =
  match enemies with
  | [] -> 0
  | e :: _ ->
      get_damage_allies_caused p tlst (Enemy.get_element1 e)
        (Enemy.get_possible_element2 e)

let get_damage_player_caused p tlst = List.length tlst * p.profile.stat.attack

let get_damages_caused p tlst enemies =
  get_damage_player_caused p tlst
  + get_damage_allies_cause_on_first_enemy p tlst enemies

let increase_collectibles player collectibles =
  let clts =
    Collectibles.increase_silver_coins player.collectibles
      (Collectibles.get_silver_coins_number collectibles)
  in
  let clts =
    Collectibles.increase_copper_coins clts
      (Collectibles.get_copper_coins_number collectibles)
  in
  { player with collectibles = clts }

let decrease_silver_coins player value =
  if Collectibles.get_silver_coins_number player.collectibles >= value then
    {
      player with
      collectibles =
        Collectibles.decrease_silver_coins player.collectibles value;
    }
  else player

let increase_level (player : t) =
  let new_profile = { player.profile with level = player.profile.level + 1 } in
  { player with profile = new_profile }
