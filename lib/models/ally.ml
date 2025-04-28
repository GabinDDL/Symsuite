type category = Brute | Multiple

type stat = { attack : int }
(** Type used to represents stat of an ally like [attack] *)

type profile = {
  name : string;
  category : category;
  level : int;
  element : Element.t;
  stat : stat;
  booster : Booster.t;
  can_use_limit : int;
}

type ingame_content = { profile : profile; use_counter : int }

let max_ally_level = 10
let min_can_use_limit = 1

(* Pretty printers *)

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
         - Level : %d\n\
         - Element : %a\n\
         - Stat : %a\n\
         - Booster : %a\n\
         - Limit : %d\n"
        name pp_category category level Element.pp element pp_stat stat
        Booster.pp booster can_use_limit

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
    can_use_limit = max min_can_use_limit can_use_limit;
  }

let init_ingame_contents profiles =
  List.map
    (fun profile -> { profile; use_counter = profile.can_use_limit })
    profiles

let init_allies () =
  [
    init_profile "Iris" Brute Water (Explosion Horizontal) 10;
    init_profile "Amazone" Multiple Fire (Transform Vertical) 10;
    init_profile "Aries" Multiple Leaf (Explosion Cross) 10;
    init_profile "Apollon" Multiple Light (Transform Square) 10;
    init_profile "Hades" Multiple Dark (Transform Cross) 10;
  ]

(* Getter functions *)

let get_name p = p.name
let get_category p = p.category
let get_level p = p.level
let get_element p = p.element
let get_booster p = p.booster
let get_can_use_limit p = p.can_use_limit
let get_profile c = c.profile
let get_use_counter c = c.use_counter
let get_attack p = p.stat.attack
let get_stat p = p.stat
(* Ally functions *)

let get_copper_coins_needed_to_level_up level = 5 * level
let get_silver_coins_needed_to_level_up level = level

let can_increase_level collectibles profile =
  if profile.level >= max_ally_level then false
  else
    (* Check if collectibles contains the good amount of coins *)
    Collectibles.get_copper_coins_number collectibles
    >= get_copper_coins_needed_to_level_up profile.level
    && Collectibles.get_silver_coins_number collectibles
       >= get_silver_coins_needed_to_level_up profile.level

let get_applied_ith i f lst =
  let rec aux i = function
    | [] -> Result.error "List too short"
    | hd :: tl -> if i = 0 then Result.ok (f hd) else aux (i - 1) tl
  in
  if i < 0 then Result.error "Invalid argument" else aux i lst

let can_increase_level_of id collectibles profiles =
  get_applied_ith id (can_increase_level collectibles) profiles

let increase_level collectibles profile =
  if can_increase_level collectibles profile then
    (* Returns the profile with level incremented and collectibles
       with coins used *)
    ( {
        profile with
        level = profile.level + 1;
        stat = { attack = profile.stat.attack + ((profile.level + 1) * 3 / 2) };
      },
      Collectibles.decrease_silver_coins
        (Collectibles.decrease_copper_coins collectibles
           (get_copper_coins_needed_to_level_up profile.level))
        profile.level )
  else (profile, collectibles)

let change_booster_type profile =
  let new_booster =
    match profile.booster with
    | Booster.Explosion z -> Booster.Transform z
    | Booster.Transform z -> Booster.Explosion z
  in
  { profile with booster = new_booster }

let change_booster_zone profile =
  let new_booster =
    match profile.booster with
    | Booster.Explosion Zone.Horizontal -> Booster.Explosion Zone.Vertical
    | Booster.Transform Zone.Horizontal -> Booster.Transform Zone.Vertical
    | Booster.Explosion Zone.Vertical -> Booster.Explosion Zone.Cross
    | Booster.Transform Zone.Vertical -> Booster.Transform Zone.Cross
    | Booster.Explosion Zone.Cross -> Booster.Explosion Zone.Square
    | Booster.Transform Zone.Cross -> Booster.Transform Zone.Square
    | Booster.Explosion Zone.Square -> Booster.Explosion Zone.Horizontal
    | Booster.Transform Zone.Square -> Booster.Transform Zone.Horizontal
  in
  { profile with booster = new_booster }

let apply_ith_and_get_result i f lst =
  (* Search the ith element and return the list with the new ith element and result of function *)
  let rec aux i = function
    | [] -> Result.error "List too short"
    | hd :: tl ->
        if i = 0 then
          let hd, res = f hd in
          Result.ok (hd :: tl, res)
        else
          Result.bind
            (aux (i - 1) tl)
            (fun (tl, res) -> Result.ok (hd :: tl, res))
  in
  if i < 0 then Result.error "Invalid argument" else aux i lst

let increase_level_of id collectibles profiles =
  apply_ith_and_get_result id (increase_level collectibles) profiles

let change_ith idx f lst =
  let rec aux i = function
    | [] -> Result.error "List too short"
    | hd :: tl ->
        if i = 0 then
          let hd = f hd in
          Result.ok (hd :: tl)
        else Result.bind (aux (i - 1) tl) (fun tl -> Result.ok (hd :: tl))
  in
  if idx < 0 then Result.error "Invalid argument" else aux idx lst

let change_booster_type_of id profiles =
  change_ith id change_booster_type profiles

let change_booster_zone_of id profiles =
  change_ith id change_booster_zone profiles

let is_use_counter_null content = content.use_counter = 0

let reinitialize_use_counter content =
  { content with use_counter = content.profile.can_use_limit }

let decrement_use_counter content =
  { content with use_counter = max (content.use_counter - 1) 0 }

let update_counter content =
  let new_content = decrement_use_counter content in
  if is_use_counter_null new_content then
    ( reinitialize_use_counter new_content,
      Some (content.profile.element, content.profile.booster) )
  else (new_content, None)

let update_content content tlst =
  List.fold_left
    (fun (ally, tile) tile' ->
      (* Update the content until the end or the generation of a booster *)
      match tile with
      | None when ally.profile.element = Tile.get_element tile' ->
          update_counter ally
      | _ -> (ally, tile))
    (content, None) tlst

let update_content_list contents tlst =
  let als, tls =
    List.fold_left
      (fun (als, bls) al ->
        let al, b_opt = update_content al tlst in
        (* Get allies updated and every boosts possibly generated *)
        Option.fold
          ~none:(al :: als, bls)
          ~some:(fun b -> (al :: als, b :: bls))
          b_opt)
      ([], []) contents
  in
  (List.rev als, tls)

let count_same_element_of_tiles element tlst =
  List.fold_left
    (fun acc tile -> if element = Tile.get_element tile then acc + 1 else acc)
    0 tlst

let get_damages_caused content tlst el el_opt =
  let c = count_same_element_of_tiles content.profile.element tlst in
  let a, b =
    Element.get_effectiveness_multiplicator content.profile.element el el_opt
  in
  a * c / b * content.profile.stat.attack

let get_damages_caused_of_list contents tlst el el_opt =
  List.fold_left
    (fun acc a -> get_damages_caused a tlst el el_opt + acc)
    0 contents

let is_level_max profile = profile.level >= max_ally_level
