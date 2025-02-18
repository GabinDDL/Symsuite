open Element
open Booster
open Collectibles
open Tile

type category = Brute | Multiple

type stat = { attack : int }
(** Type used to represents stat of an ally like [attack] *)

type profile = {
  name : string;
  category : category;
  level : int;
  element : element;
  stat : stat;
  booster : booster;
  can_use_limit : int;
}

type ingame_content = { profile : profile; use_counter : int }

(* Pretty printers *)

let max_ally_level = 10

let pp_category fmt = function
  | Brute -> Format.fprintf fmt "Brute"
  | Multiple -> Format.fprintf fmt "Multiple"

let pp_stat fmt = function
  | { attack } -> Format.fprintf fmt "- Attack : %d" attack

let pp_profile fmt = function
  | { name; category; level; element; stat; booster; can_use_limit } ->
      Format.fprintf fmt
        "Ally profile :\n\
         - Name : %s\n\
         - Type : %a\n\
         - Level : %dElement : %a\n\
         - Stat : %a\n\
         - Booster : %a\n\
         - Limit : %d\n"
        name pp_category category level pp_element element pp_stat stat
        pp_booster booster can_use_limit

let pp_ingame_content fmt = function
  | { profile; use_counter } ->
      Format.fprintf fmt
        "Ally ingame content :\n- Profile : %a\nUse counter : %d\n" pp_profile
        profile use_counter

let pp_profile_list fmt lst = List.iter (pp_profile fmt) lst
let pp_ingame_content_list fmt lst = List.iter (pp_ingame_content fmt) lst

(* Init functions *)

let init_stat = function Brute -> { attack = 2 } | Multiple -> { attack = 1 }

let init_profile name category element booster can_use_limit =
  {
    name;
    category;
    level = 1;
    element;
    stat = init_stat category;
    booster;
    can_use_limit;
  }

let init_ingame_contents profiles =
  List.map
    (fun profile -> { profile; use_counter = profile.can_use_limit })
    profiles

(* Getter functions *)

let get_name p = p.name
let get_category p = p.category
let get_level p = p.level
let get_element p = p.element
let get_booster p = p.booster
let get_can_use_limit p = p.can_use_limit
let get_profile c = c.profile
let get_use_counter c = c.use_counter

(* Ally functions *)

let get_copper_coins_needed_to_level_up level = 5 * level
let get_silver_coins_needed_to_level_up level = level

let can_increase_level profile collectibles =
  match (profile, collectibles) with
  | { level; _ }, { copper_coins; silver_coins } ->
      if level > max_ally_level then false
      else
        copper_coins >= get_copper_coins_needed_to_level_up level
        && silver_coins >= get_silver_coins_needed_to_level_up level

let can_increase_level_of profiles id collectibles =
  if id < 0 then Result.error "Invalid argument"
  else
    let rec aux i = function
      | [] -> Result.error "List too short"
      | hd :: tl ->
          if i = 0 then Result.ok (can_increase_level hd collectibles)
          else aux (i - 1) tl
    in
    aux id profiles

let increase_level profile collectibles =
  if can_increase_level profile collectibles then
    ( { profile with level = profile.level + 1 },
      {
        copper_coins =
          collectibles.copper_coins
          - get_copper_coins_needed_to_level_up profile.level;
        silver_coins =
          collectibles.silver_coins
          - get_silver_coins_needed_to_level_up profile.level;
      } )
  else (profile, collectibles)

let increase_level_of profiles id collectibles =
  if id < 0 then Result.error "Invalid argument"
  else
    let rec aux i = function
      | [] -> Result.error "List too short"
      | hd :: tl ->
          if i = 0 then
            let hd, collectibles = increase_level hd collectibles in
            Result.ok (hd :: tl, collectibles)
          else
            Result.bind
              (aux (i - 1) tl)
              (fun (tl, collectibles) -> Result.ok (hd :: tl, collectibles))
    in
    aux id profiles

let update_content content tlst =
  List.fold_left
    (fun ( { profile = { element = element_ally; booster; _ }; use_counter },
           tile ) { element = element_tile; boost = _ } ->
      if (not (Option.is_some tile)) && element_ally = element_tile then
        let new_content =
          { content with use_counter = max (use_counter - 1) 0 }
        in
        if new_content.use_counter = 0 then
          ( { content with use_counter = content.profile.can_use_limit },
            Some (element_ally, booster) )
        else (new_content, None)
      else (content, tile))
    (content, None) tlst

let update_content_list contents tlst =
  let als, tls =
    List.fold_left
      (fun (als, bls) al ->
        let al, b_opt = update_content al tlst in
        match b_opt with
        | None -> (al :: als, bls)
        | Some b -> (al :: als, b :: bls))
      ([], []) contents
  in
  (List.rev als, tls)

let get_damages_caused content tlst el el_opt =
  let c =
    List.fold_left
      (fun acc { element; boost = _ } ->
        if content.profile.element = element then acc + 1 else acc)
      0 tlst
  in
  let a, b =
    get_effectiveness_multiplicator content.profile.element el el_opt
  in
  a * c / b * content.profile.stat.attack

let get_damages_caused_of_list contents tlst el el_opt =
  List.fold_left
    (fun acc a -> get_damages_caused a tlst el el_opt + acc)
    0 contents
