open Element
open Enemy
open Case

type goal =
  | ElementGoal of element * int
  | DestructibleGoal of int
  | BasicEnemyGoal of int
  | BossEnemyGoal of int

(* Pretty printers *)

let pp_goal fmt = function
  | ElementGoal (element, i) ->
      Format.fprintf fmt "Element Goal : (%a, %d)" pp_element element i
  | DestructibleGoal i -> Format.fprintf fmt "Destructible Goal : (%d)" i
  | BasicEnemyGoal i -> Format.fprintf fmt "Basic Enemy Goal : (%d)" i
  | BossEnemyGoal i -> Format.fprintf fmt "Boss Enemy Goal : (%d)" i

let pp_goals fmt goals = List.iter (Format.fprintf fmt "%a;" pp_goal) goals

(* Goal functions *)

let progress_goal g clst elst =
  let g =
    List.fold_left
      (fun acc c ->
        match (acc, c) with
        | ElementGoal (element1, i), Tile { element = element2; _ } ->
            if element1 = element2 then ElementGoal (element1, max (i - 1) 0)
            else acc
        | DestructibleGoal i, Obstacle _ -> DestructibleGoal (max (i - 1) 0)
        | _ -> acc)
      g clst
  in
  List.fold_left
    (fun acc e ->
      match (acc, e) with
      | BasicEnemyGoal i, { type_enemy; _ } ->
          if type_enemy = Basic then BasicEnemyGoal (max (i - 1) 0) else acc
      | BossEnemyGoal i, { type_enemy; _ } ->
          if type_enemy = Boss then BossEnemyGoal (max (i - 1) 0) else acc
      | _ -> acc)
    g elst

let progress_goals goals clst elst =
  List.map (fun g -> progress_goal g clst elst) goals

let is_goal_finished = function
  | ElementGoal (_, i) | DestructibleGoal i | BasicEnemyGoal i | BossEnemyGoal i
    ->
      i = 0

let is_every_goals_finished goals =
  List.for_all (fun g -> is_goal_finished g) goals
