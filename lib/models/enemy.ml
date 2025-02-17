open Element

type type_enemy = Boss | Basic
type stat_enemy = { pv : int; shield : int }
type element_enemy = { element1 : element; element2 : element option }

type enemy = {
  name : string;
  type_enemy : type_enemy;
  stat : stat_enemy;
  element : element_enemy;
  pv_remaining : int;
  shield_remaining : int;
}

(* Pretty printers *)

let pp_type_enemy fmt t =
  let tstr = match t with Boss -> "Boss" | Basic -> "Basic" in
  Format.fprintf fmt "%s" tstr

let pp_stat_enemy fmt s =
  Format.fprintf fmt "PV : %d; Shield : %d" s.pv s.shield

let pp_element_enemy fmt el =
  Format.fprintf fmt "Element 1 : %a" pp_element el.element1;
  Option.iter (Format.fprintf fmt ";Element 2 : %a" pp_element) el.element2

let pp_enemy fmt e =
  Format.fprintf fmt
    "Enemy :\n\
     Name : %s\n\
     Type : %a\n\
     Stat : %a\n\
     Elements : %a\n\
     Pv remaining : %d\n\
     Shield remaning : %d"
    e.name pp_type_enemy e.type_enemy pp_stat_enemy e.stat pp_element_enemy
    e.element e.pv_remaining e.shield_remaining

let pp_enemies fmt enemies =
  List.iter (fun e -> Format.fprintf fmt "%a;" pp_enemy e) enemies

(* Init functions *)

let init_stat type_enemy level =
  match type_enemy with
  | Boss ->
      {
        pv = 200 * (level / 3);
        shield = (if level > 10 then 20 * level / 10 else 0);
      }
  | Basic -> { pv = 20 * (level / 3); shield = 0 }

let init_enemy name type_enemy element1 element2 level =
  let element2 =
    match element2 with
    | None -> None
    | Some e -> if e = element1 then None else element2
  in
  let stat = init_stat type_enemy level in
  let element = { element1; element2 } in
  {
    name;
    type_enemy;
    stat;
    element;
    pv_remaining = stat.pv;
    shield_remaining = stat.shield;
  }

(* Enemy functions *)

let attack_enemy e d =
  if e.shield_remaining = 0 then
    { e with pv_remaining = max 0 (e.pv_remaining - d) }
  else
    let new_shield_remaining = max 0 (e.shield_remaining - d) in
    let new_pv_remaining =
      if new_shield_remaining = 0 then
        max 0 (e.pv_remaining - (d - e.shield_remaining))
      else e.pv_remaining
    in
    {
      e with
      pv_remaining = new_pv_remaining;
      shield_remaining = new_shield_remaining;
    }

let is_enemy_dead e = e.pv_remaining = 0
