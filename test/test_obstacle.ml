open Alcotest
open Symsuite.Durability
open Symsuite.Booster
open Symsuite.Obstacle

(* Exemples d'obstacles pour les tests *)
let durability_full = { max_durability = 10; act_durability = 10 }
let durability_partial = { max_durability = 10 ; act_durability = 5}
let durability_zero = { max_durability = 10; act_durability = 0 }

let breakable_obstacle = Breakable durability_full
let breakable_obstacle_partial = Breakable durability_partial
let unbreakable_obstacle = Unbreakable

(* Test de `to_string_obstacle` *)
let test_to_string_obstacle () =
  Alcotest.(check string)
    "Breakable obstacle to string" "breakable(10/10)"
    (to_string_obstacle breakable_obstacle);
  Alcotest.(check string)
    "Unbreakable obstacle to string" "unbreakable"
    (to_string_obstacle unbreakable_obstacle)

(* Test de `pp_obstacle` *)
let test_pp_obstacle () =
  Alcotest.(check string)
    "Pretty print breakable obstacle" "breakable(10/10)"
    (Format.asprintf "%a" pp_obstacle breakable_obstacle);
  Alcotest.(check string)
    "Pretty print unbreakable obstacle" "unbreakable"
    (Format.asprintf "%a" pp_obstacle unbreakable_obstacle)

(* Test de `init_breakable_obstacle` *)
let test_init_breakable_obstacle () =
  let obs = init_breakable_obstacle 15 in
  Alcotest.(check int) "Max durability for breakable obstacle" 15
    (get_max_durability (match obs with Breakable d -> d | _ -> assert false));
  Alcotest.(check int) "Active durability for breakable obstacle" 15
    (get_act_durability (match obs with Breakable d -> d | _ -> assert false))

(* Test de `decrease_obstacle_durability` *)
let test_decrease_obstacle_durability () =
  let decreased = decrease_obstacle_durability breakable_obstacle in
  Alcotest.(check int) "Max durability unchanged" 10
    (get_max_durability (match decreased with Breakable d -> d | _ -> assert false));
  Alcotest.(check int) "Active durability decreased" 9
    (get_act_durability (match decreased with Breakable d -> d | _ -> assert false));
  let decreased_zero = decrease_obstacle_durability (Breakable durability_zero) in
  Alcotest.(check int) "Active durability stays at zero" 0
    (get_act_durability (match decreased_zero with Breakable d -> d | _ -> assert false))

(* Test de `increase_obstacle_durability` *)
let test_increase_obstacle_durability () =
  let increased = increase_obstacle_durability breakable_obstacle_partial in
  Alcotest.(check int) "Max durability unchanged" 10
    (get_max_durability (match increased with Breakable d -> d | _ -> assert false));
  Alcotest.(check int) "Active durability increased" 6
    (get_act_durability (match increased with Breakable d -> d | _ -> assert false));
  let increased_max = increase_obstacle_durability breakable_obstacle in
  Alcotest.(check int) "Active durability capped at max" 10
    (get_act_durability (match increased_max with Breakable d -> d | _ -> assert false))

(* Test de `is_broken` *)
let test_is_broken () =
  Alcotest.(check bool) "Breakable not broken" false (is_broken breakable_obstacle);
  Alcotest.(check bool) "Unbreakable not broken" false (is_broken unbreakable_obstacle);
  Alcotest.(check bool) "Breakable broken" true (is_broken (Breakable durability_zero))

(* Test de `is_breakable` *)
let test_is_breakable () =
  Alcotest.(check bool) "Breakable obstacle" true (is_breakable breakable_obstacle);
  Alcotest.(check bool) "Unbreakable obstacle" false (is_breakable unbreakable_obstacle)

(* Test de `trigger_obstacle` *)
let test_trigger_obstacle () =
  let boosted_breakable = trigger_obstacle breakable_obstacle (Explosion Horizontal) in
  Alcotest.(check (option (of_pp pp_obstacle))) "Trigger explosion on breakable"
    (Some (Breakable { max_durability = 10; act_durability = 9 }))
    boosted_breakable;

  let unboosted = trigger_obstacle breakable_obstacle (Transform (Cross, Fire)) in
  Alcotest.(check (option (of_pp pp_obstacle))) "Trigger transform on breakable"
    (Some breakable_obstacle) unboosted;

  let boosted_unbreakable = trigger_obstacle unbreakable_obstacle (Explosion Vertical) in
  Alcotest.(check (option (of_pp pp_obstacle))) "Trigger explosion on unbreakable"
    (Some unbreakable_obstacle) boosted_unbreakable

(* Test de `get_durability` *)
let test_get_durability () =
  Alcotest.(check (option int)) "Durability of breakable" (Some 10)
    (get_durability breakable_obstacle);
  Alcotest.(check (option int)) "Durability of unbreakable" None
    (get_durability unbreakable_obstacle)

(* Suite des tests *)
let () =
  Alcotest.run "Obstacle Tests" [
    "to_string_obstacle", [ test_case "Test to_string_obstacle" `Quick test_to_string_obstacle ];
    "pp_obstacle", [ test_case "Test pp_obstacle" `Quick test_pp_obstacle ];
    "init_breakable_obstacle", [ test_case "Test init_breakable_obstacle" `Quick test_init_breakable_obstacle ];
    "decrease_obstacle_durability", [ test_case "Test decrease_obstacle_durability" `Quick test_decrease_obstacle_durability ];
    "increase_obstacle_durability", [ test_case "Test increase_obstacle_durability" `Quick test_increase_obstacle_durability ];
    "is_broken", [ test_case "Test is_broken" `Quick test_is_broken ];
    "is_breakable", [ test_case "Test is_breakable" `Quick test_is_breakable ];
    "trigger_obstacle", [ test_case "Test trigger_obstacle" `Quick test_trigger_obstacle ];
    "get_durability", [ test_case "Test get_durability" `Quick test_get_durability ];
  ]
