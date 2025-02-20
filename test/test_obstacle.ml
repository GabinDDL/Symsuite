open Alcotest
open Symsuite.Models

(* Exemples d'obstacles pour les tests *)
let durability_full = Durability.init 10 10
let durability_partial = Durability.init 10 5
let durability_zero = Durability.init 10 0
let breakable_obstacle = Obstacle.Breakable durability_full
let breakable_obstacle_partial = Obstacle.Breakable durability_partial
let unbreakable_obstacle = Obstacle.Unbreakable

(* Test de `init_breakable_obstacle` *)
let test_init_breakable_obstacle () =
  let obs = Obstacle.init_breakable 15 in
  Alcotest.(check int)
    "Max durability for breakable obstacle" 15
    (Durability.get_max_durability
       (match obs with Breakable d -> d | _ -> assert false));
  Alcotest.(check int)
    "Active durability for breakable obstacle" 15
    (Durability.get_act_durability
       (match obs with Breakable d -> d | _ -> assert false))

(* Test de `decrease_obstacle_durability` *)
let test_decrease_obstacle_durability () =
  let decreased = Obstacle.decrease_durability breakable_obstacle in
  Alcotest.(check int)
    "Max durability unchanged" 10
    (Durability.get_max_durability
       (match decreased with Breakable d -> d | _ -> assert false));
  Alcotest.(check int)
    "Active durability decreased" 9
    (Durability.get_act_durability
       (match decreased with Breakable d -> d | _ -> assert false));
  let decreased_zero =
    Obstacle.decrease_durability (Breakable durability_zero)
  in
  Alcotest.(check int)
    "Active durability stays at zero" 0
    (Durability.get_act_durability
       (match decreased_zero with Breakable d -> d | _ -> assert false))

(* Test de `increase_obstacle_durability` *)
let test_increase_obstacle_durability () =
  let increased = Obstacle.increase_durability breakable_obstacle_partial in
  Alcotest.(check int)
    "Max durability unchanged" 10
    (Durability.get_max_durability
       (match increased with Breakable d -> d | _ -> assert false));
  Alcotest.(check int)
    "Active durability increased" 6
    (Durability.get_act_durability
       (match increased with Breakable d -> d | _ -> assert false));
  let increased_max = Obstacle.increase_durability breakable_obstacle in
  Alcotest.(check int)
    "Active durability capped at max" 10
    (Durability.get_act_durability
       (match increased_max with Breakable d -> d | _ -> assert false))

(* Test de `is_broken` *)
let test_is_broken () =
  Alcotest.(check bool)
    "Breakable not broken" false
    (Obstacle.is_broken breakable_obstacle);
  Alcotest.(check bool)
    "Unbreakable not broken" false
    (Obstacle.is_broken unbreakable_obstacle);
  Alcotest.(check bool)
    "Breakable broken" true
    (Obstacle.is_broken (Breakable durability_zero))

(* Test de `is_breakable` *)
let test_is_breakable () =
  Alcotest.(check bool)
    "Breakable obstacle" true
    (Obstacle.is_breakable breakable_obstacle);
  Alcotest.(check bool)
    "Unbreakable obstacle" false
    (Obstacle.is_breakable unbreakable_obstacle)

(* Test de `trigger_obstacle` *)
let test_trigger_obstacle () =
  let boosted_breakable =
    Obstacle.trigger breakable_obstacle (Explosion Horizontal)
  in
  Alcotest.(check (option (of_pp Obstacle.pp)))
    "Trigger explosion on breakable"
    (Some (Breakable (Durability.init 10 9)))
    boosted_breakable;

  let unboosted =
    Obstacle.trigger breakable_obstacle (Transform (Cross, Fire))
  in
  Alcotest.(check (option (of_pp Obstacle.pp)))
    "Trigger transform on breakable" (Some breakable_obstacle) unboosted;

  let boosted_unbreakable =
    Obstacle.trigger unbreakable_obstacle (Booster.Explosion Zone.Vertical)
  in
  Alcotest.(check (option (of_pp Obstacle.pp)))
    "Trigger explosion on unbreakable" (Some unbreakable_obstacle)
    boosted_unbreakable

(* Test de `get_durability` *)
let test_get_durability () =
  Alcotest.(check (option int))
    "Durability of breakable" (Some 10)
    (Obstacle.get_durability breakable_obstacle);
  Alcotest.(check (option int))
    "Durability of unbreakable" None
    (Obstacle.get_durability unbreakable_obstacle)

(* Suite des tests *)
let () =
  Alcotest.run "Obstacle Tests"
    [
      ( "init_breakable_obstacle",
        [
          test_case "Test init_breakable_obstacle" `Quick
            test_init_breakable_obstacle;
        ] );
      ( "decrease_obstacle_durability",
        [
          test_case "Test decrease_obstacle_durability" `Quick
            test_decrease_obstacle_durability;
        ] );
      ( "increase_obstacle_durability",
        [
          test_case "Test increase_obstacle_durability" `Quick
            test_increase_obstacle_durability;
        ] );
      ("is_broken", [ test_case "Test is_broken" `Quick test_is_broken ]);
      ( "is_breakable",
        [ test_case "Test is_breakable" `Quick test_is_breakable ] );
      ( "trigger_obstacle",
        [ test_case "Test trigger_obstacle" `Quick test_trigger_obstacle ] );
      ( "get_durability",
        [ test_case "Test get_durability" `Quick test_get_durability ] );
    ]
