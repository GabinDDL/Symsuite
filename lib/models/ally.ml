open Element
open Booster
open Collectibles
open Tile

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

let max_ally_level = 10

let pp_type_ally fmt = function
  | Brute -> Format.fprintf fmt "Brute"
  | Multiple -> Format.fprintf fmt "Multiple"

let pp_stat_ally fmt = function
  | { attack } -> Format.fprintf fmt "- Attack : %d" attack

let pp_ally_profile fmt = function
  | { name; type_ally; level; element; stat; booster; can_use_limit } ->
      Format.fprintf fmt
        "Ally profile :\n\
         - Name : %s\n\
         - Type : %a\n\
         - Level : %dElement : %a\n\
         - Stat : %a\n\
         - Booster : %a\n\
         - Limit : %d\n"
        name pp_type_ally type_ally level pp_element element pp_stat_ally stat
        pp_booster booster can_use_limit

let pp_ally_ingame fmt = function
  | { profile; use_counter } ->
      Format.fprintf fmt "Ally ingame :\n- Profile : %a\nUse counter : %d\n"
        pp_ally_profile profile use_counter

let pp_allies_profile fmt lst = List.iter (pp_ally_profile fmt) lst
let pp_allies_ingame fmt lst = List.iter (pp_ally_ingame fmt) lst

(* Init functions *)

let init_stat = function Brute -> { attack = 2 } | Multiple -> { attack = 1 }

let init_ally name type_ally element booster can_use_limit =
  {
    name;
    type_ally;
    level = 1;
    element;
    stat = init_stat type_ally;
    booster;
    can_use_limit;
  }

let init_allies_ingame allies_profile =
  List.map
    (fun profile -> { profile; use_counter = profile.can_use_limit })
    allies_profile

(* Ally functions *)

let get_copper_coins_needed_to_level_up level = 5 * level
let get_silver_coins_needed_to_level_up level = level

let can_increase_ally_level ally collectibles =
  match (ally, collectibles) with
  | { level; _ }, { copper_coins; silver_coins } ->
      if level > max_ally_level then false
      else
        copper_coins >= get_copper_coins_needed_to_level_up level
        && silver_coins >= get_silver_coins_needed_to_level_up level

let can_increase_ally_level_of allies id collectibles =
  if id < 0 then Result.error "Invalid argument"
  else
    let rec aux i = function
      | [] -> Result.error "List too short"
      | hd :: tl ->
          if i = 0 then Result.ok (can_increase_ally_level hd collectibles)
          else aux (i - 1) tl
    in
    aux id allies

let increase_ally_level ally collectibles =
  if can_increase_ally_level ally collectibles then
    ( { ally with level = ally.level + 1 },
      {
        copper_coins =
          collectibles.copper_coins
          - get_copper_coins_needed_to_level_up ally.level;
        silver_coins =
          collectibles.silver_coins
          - get_silver_coins_needed_to_level_up ally.level;
      } )
  else (ally, collectibles)

let increase_ally_level_of allies id collectibles =
  if id < 0 then Result.error "Invalid argument"
  else
    let rec aux i = function
      | [] -> Result.error "List too short"
      | hd :: tl ->
          if i = 0 then
            let hd, collectibles = increase_ally_level hd collectibles in
            Result.ok (hd :: tl, collectibles)
          else
            Result.bind
              (aux (i - 1) tl)
              (fun (tl, collectibles) -> Result.ok (hd :: tl, collectibles))
    in
    aux id allies

let update_ally ally tlst =
  List.fold_left
    (fun ( { profile = { element = element_ally; booster; _ }; use_counter },
           tile ) { element = element_tile; boost = _ } ->
      if (not (Option.is_some tile)) && element_ally = element_tile then
        let new_ally = { ally with use_counter = max (use_counter - 1) 0 } in
        if new_ally.use_counter = 0 then
          ( { ally with use_counter = ally.profile.can_use_limit },
            Some (element_ally, booster) )
        else (new_ally, None)
      else (ally, tile))
    (ally, None) tlst

let update_allies allies tlst =
  let als, tls =
    List.fold_left
      (fun (als, bls) al ->
        let al, b_opt = update_ally al tlst in
        match b_opt with
        | None -> (al :: als, bls)
        | Some b -> (al :: als, b :: bls))
      ([], []) allies
  in
  (List.rev als, tls)

let get_damage_ally_caused ally tlst el el_opt =
  let c =
    List.fold_left
      (fun acc { element; boost = _ } ->
        if ally.profile.element = element then acc + 1 else acc)
      0 tlst
  in
  let a, b = get_effectiveness_multiplicator ally.profile.element el el_opt in
  a * c / b * ally.profile.stat.attack

let get_damage_allies_caused allies tlst el el_opt =
  List.fold_left
    (fun acc a -> get_damage_ally_caused a tlst el el_opt + acc)
    0 allies
