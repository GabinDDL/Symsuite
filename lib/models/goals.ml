open Parsers

type t = {
  element : (Element.t * int) list;
  destructible : int option;
  basic_enemy : int option;
  boss_enemy : int option;
}

(* Pretty printers *)

let pp_element_goals fmt lst =
  if lst = [] then () else Format.fprintf fmt "Element :\n";
  List.iter (fun (e, i) -> Format.fprintf fmt "- (%a, %d)\n" Element.pp e i) lst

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

let parse_obstacle_goal g =
  let rec aux rgoals acc gls =
    match (acc, gls) with
    | _, [] -> (rgoals, acc)
    | -1, GoalsAST.Obstacle n :: tl ->
        if is_good_init_int_goal n then aux rgoals n tl else aux rgoals (-1) tl
    | n1, GoalsAST.Obstacle n2 :: tl ->
        if is_good_init_int_goal n1 then aux rgoals (max n1 n2) tl
        else aux rgoals acc tl
    | _, hd :: tl -> aux (hd :: rgoals) acc tl
  in
  aux [] (-1) g

let parse_enemy_goal g c =
  let rec aux rgoals acc gls =
    match (acc, gls) with
    | _, [] -> (rgoals, acc)
    | -1, GoalsAST.Enemy (e, n) :: tl when e = c ->
        if is_good_init_int_goal n then aux rgoals n tl else aux rgoals (-1) tl
    | n1, GoalsAST.Enemy (e, n2) :: tl when e = c ->
        if is_good_init_int_goal n1 then aux rgoals (max n1 n2) tl
        else aux rgoals acc tl
    | _, hd :: tl -> aux (hd :: rgoals) acc tl
  in
  aux [] (-1) g

let parse_element = function
  | GoalsAST.Fire -> Element.Fire
  | GoalsAST.Water -> Element.Water
  | GoalsAST.Leaf -> Element.Leaf
  | GoalsAST.Dark -> Element.Dark
  | GoalsAST.Light -> Element.Light

let parse_element_goals g =
  let rec aux rgoals acc gls =
    match gls with
    | [] -> (rgoals, acc)
    | GoalsAST.Element (e, n) :: tl ->
        if is_good_init_int_goal n then
          aux rgoals ((parse_element e, n) :: acc) tl
        else aux rgoals acc tl
    | hd :: tl -> aux (hd :: rgoals) acc tl
  in
  aux [] [] g

let init_default_goals () =
  init ~element:[ (Fire, 2); (Leaf, 3) ] ~destructible:2 ()

let parse_goals g =
  let rgoals, obst = parse_obstacle_goal g in
  let rgoals, basen = parse_enemy_goal rgoals GoalsAST.Basic in
  let rgoals, bossn = parse_enemy_goal rgoals GoalsAST.Boss in
  let _, el = parse_element_goals rgoals in
  Result.ok
    (init ~element:el ~destructible:obst ~basic_enemy:basen ~boss_enemy:bossn ())

let init_goals level =
  let g = Fileparser.Parser.get_level_goals level in
  let g = Result.bind g (fun goals -> parse_goals goals) in
  match g with
  | Result.Ok g -> g
  | Result.Error s ->
      Format.fprintf Format.err_formatter "%s\n" s;
      Format.fprintf Format.err_formatter
        "Initialising default goals level...\n";
      Format.pp_print_flush Format.err_formatter ();
      init_default_goals ()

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
      | Case.Tile t :: tl when Tile.get_element t = e -> aux (acc - 1) tl
      | _ :: tl -> aux acc tl
  in
  aux i clst

let progress_destructible_goal clst i =
  let rec aux acc lst =
    if acc = 0 then acc
    else
      match lst with
      | [] -> acc
      | Case.Obstacle _ :: tl -> aux (acc - 1) tl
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
