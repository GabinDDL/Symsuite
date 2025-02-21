open Element
open Case

type t = {
  element : (element * int) list;
  destructible : int option;
  basic_enemy : int option;
  boss_enemy : int option;
}

(* Pretty printers *)

let pp_element_goals fmt lst =
  if List.is_empty lst then () else Format.fprintf fmt "Element :\n";
  List.iter (fun (e, i) -> Format.fprintf fmt "- (%a, %d)\n" pp_element e i) lst

let pp_int_goal str fmt = function
  | None -> ()
  | Some i -> Format.fprintf fmt "%s : %d\n" str i

let pretty_print fmt g =
  Format.fprintf fmt "Goals :\n%a%a%a%a\n" pp_element_goals g.element
    (pp_int_goal "Destructible")
    g.destructible
    (pp_int_goal "Basic enemy")
    g.basic_enemy (pp_int_goal "Boss enemy") g.boss_enemy

(* Init functions *)

let is_good_init_int_goal i = i > 0
let get_good_init_int_goal g = if is_good_init_int_goal g then Some g else None

let get_good_element_goal glst =
  let rec aux acc = function
    | [] -> List.rev acc
    | (e, i) :: tl ->
        if List.exists (fun (element, _) -> e = element) acc || i <= 0 then
          aux acc tl
        else aux ((e, i) :: acc) tl
  in
  aux [] glst

let init ?(element = []) ?(destructible = -1) ?(basic_enemy = -1)
    ?(boss_enemy = -1) () =
  {
    element = get_good_element_goal element;
    destructible = get_good_init_int_goal destructible;
    basic_enemy = get_good_init_int_goal basic_enemy;
    boss_enemy = get_good_init_int_goal boss_enemy;
  }

(* Getters functions *)

let get_element_goals g = g.element
let get_destructible_goal g = g.destructible
let get_basic_enemy_goal g = g.basic_enemy
let get_boss_enemy_goal g = g.boss_enemy

(* Goals functions *)

let progress_element_goal clst (e, i) =
  let rec aux acc lst =
    if acc = 0 then (e, acc)
    else
      match lst with
      | [] -> (e, acc)
      | Tile { element; _ } :: tl when element = e -> aux (acc - 1) tl
      | _ :: tl -> aux acc tl
  in
  aux i clst

let progress_destructible_goal clst i =
  let rec aux acc lst =
    if acc = 0 then acc
    else
      match lst with
      | [] -> acc
      | Obstacle _ :: tl -> aux (acc - 1) tl
      | _ :: tl -> aux acc tl
  in
  aux i clst

let progress_enemy_goal c elst i =
  let rec aux acc lst =
    if acc = 0 then acc
    else
      match lst with
      | [] -> acc
      | e :: tl ->
          if Enemy.get_category e = c then aux (acc - 1) tl else aux acc tl
  in
  aux i elst

let progress g clst elst =
  {
    element = List.map (progress_element_goal clst) g.element;
    destructible =
      Option.bind g.destructible (fun i ->
          Some (progress_destructible_goal clst i));
    basic_enemy =
      Option.bind g.basic_enemy (fun i ->
          Some (progress_enemy_goal Basic elst i));
    boss_enemy =
      Option.bind g.boss_enemy (fun i -> Some (progress_enemy_goal Boss elst i));
  }

let is_int_goal_finished = Option.fold ~none:true ~some:(fun i -> i = 0)

let is_all_finished goals =
  List.for_all (fun (_, i) -> i = 0) goals.element
  && is_int_goal_finished goals.destructible
  && is_int_goal_finished goals.basic_enemy
  && is_int_goal_finished goals.boss_enemy
