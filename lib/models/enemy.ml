open Element

type category = Boss | Basic
type stat = { pv : int; shield : int }
type elements = { element1 : element; element2 : element option }

type t = {
  name : string;
  category : category;
  stat : stat;
  elements : elements;
  pv_remaining : int;
  shield_remaining : int;
}

(* Pretty printers *)

let pp_category fmt t =
  let tstr = match t with Boss -> "Boss" | Basic -> "Basic" in
  Format.fprintf fmt "%s" tstr

let pp_stat fmt s = Format.fprintf fmt "PV : %d; Shield : %d" s.pv s.shield

let pp_elements fmt el =
  Format.fprintf fmt "Element 1 : %a" pp_element el.element1;
  Option.iter (Format.fprintf fmt ";Element 2 : %a" pp_element) el.element2

let pretty_print fmt e =
  Format.fprintf fmt
    "Enemy :\n\
     Name : %s\n\
     Type : %a\n\
     Stat : %a\n\
     Elements : %a\n\
     Pv remaining : %d\n\
     Shield remaning : %d"
    e.name pp_category e.category pp_stat e.stat pp_elements e.elements
    e.pv_remaining e.shield_remaining

let pp_list fmt enemies =
  List.iter (fun e -> Format.fprintf fmt "%a;" pretty_print e) enemies

(* Init functions *)

let init_stat type_enemy level =
  match type_enemy with
  | Boss ->
      {
        pv = 200 * (level / 3);
        shield = (if level > 10 then 20 * level / 10 else 0);
      }
  | Basic -> { pv = 20 * (level / 3); shield = 0 }

let init_elements element1 element2 =
  match element2 with
  | None -> { element1; element2 = None }
  | Some e ->
      if e = element1 then { element1; element2 = None }
      else { element1; element2 }

let init name category element1 element2 level =
  let stat = init_stat category level in
  let elements = init_elements element1 element2 in
  {
    name;
    category;
    stat;
    elements;
    pv_remaining = stat.pv;
    shield_remaining = stat.shield;
  }

(* Getter functions *)

let get_name e = e.name
let get_category e = e.category
let get_element1 e = e.elements.element1
let get_possible_element2 e = e.elements.element2
let get_pv e = e.stat.pv
let get_pv_remaining e = e.pv_remaining
let get_shield e = e.stat.shield
let get_shield_remaining e = e.shield_remaining

(* Enemy functions *)

let get_hurt e d =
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

let is_dead e = e.pv_remaining = 0

let update_list enemies dmg =
  match enemies with
  | [] -> (None, [])
  | enemy :: t ->
      let new_enemy = get_hurt enemy dmg in
      if is_dead new_enemy then (None, t)
      else (Some new_enemy, new_enemy :: t)
