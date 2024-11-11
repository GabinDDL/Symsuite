open Element

type goal =
  | ElementGoal of element * int
  | DestructibleGoal of int
  | BasicEnemyGoal of int
  | BossEnemyGoal of int

(* Pretty printers *)

let pp_goal _ _ = failwith "TODO"
let pp_goals _ _ = failwith "TODO"

(* Init functions *)

let init_goals _ = failwith "TODO"

(* Goal functions *)

let progress_goal _ _ _ = failwith "TODO"
let progress_goals _ _ _ = failwith "TODO"
let is_goal_finished _ = failwith "TODO"
let is_every_goals_finished _ = failwith "TODO"
