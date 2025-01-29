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
    "Enemy :\nName : %s\nType : %a\nStat : %a\nElements : %a\nPv remaining : %d"
    e.name pp_type_enemy e.type_enemy pp_stat_enemy e.stat pp_element_enemy
    e.element e.pv_remaining

let pp_ennemies fmt enemies =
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
  { name; type_enemy; stat; element; pv_remaining = stat.pv }

(* Enemy functions *)

let attack_enemy e d = { e with pv_remaining = max 0 (e.pv_remaining - d) }
let is_enemy_dead e = e.pv_remaining = 0
