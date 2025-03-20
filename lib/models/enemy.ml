open Parsers

type category = Boss | Basic
type stat = { pv : int; shield : int }
type elements = { element1 : Element.t; element2 : Element.t option }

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
  Format.fprintf fmt "Element 1 : %a" Element.pp el.element1;
  Option.iter (Format.fprintf fmt ";Element 2 : %a" Element.pp) el.element2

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

let init_default_enemies () = [ init "Arbos" Boss Leaf None 30 ]

let parse_category = function
  | EnemiesAST.Basic -> Basic
  | EnemiesAST.Boss -> Boss

let parse_element = function
  | EnemiesAST.Fire -> Element.Fire
  | EnemiesAST.Water -> Element.Water
  | EnemiesAST.Leaf -> Element.Leaf
  | EnemiesAST.Dark -> Element.Dark
  | EnemiesAST.Light -> Element.Light

let parse_enemies (enemies : EnemiesAST.enemy list) =
  Result.ok
    (List.map
       (fun (e : EnemiesAST.enemy) ->
         let category = parse_category e.category in
         let element1 = parse_element e.element1 in
         let element2 =
           Option.bind e.element2 (fun e -> Some (parse_element e))
         in
         init e.name category element1 element2 e.level)
       enemies)

let init_enemies level =
  let e = Fileparser.Parser.get_level_enemies level in
  let e = Result.bind e (fun enemies -> parse_enemies enemies) in
  match e with
  | Result.Ok e -> e
  | Result.Error s ->
      Format.fprintf Format.err_formatter "%s\n" s;
      Format.fprintf Format.err_formatter "Initialising default enemies...\n";
      Format.pp_print_flush Format.err_formatter ();
      init_default_enemies ()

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

let has_shield e = e.shield_remaining > 0
let is_dead e = e.pv_remaining = 0

let decrease_shield e n =
  { e with shield_remaining = max 0 (e.shield_remaining - n) }

let decrease_pv e n = { e with pv_remaining = max 0 (e.pv_remaining - n) }

let get_hurt e d =
  if has_shield e then
    let new_e = decrease_shield e d in
    if has_shield new_e then new_e
    else decrease_pv new_e (d - e.shield_remaining)
  else decrease_pv e d

let update_list enemies dmg =
  match enemies with
  | [] -> (None, [])
  | enemy :: tl ->
      let new_enemy = get_hurt enemy dmg in
      if is_dead new_enemy then (Some new_enemy, tl) else (None, new_enemy :: tl)
