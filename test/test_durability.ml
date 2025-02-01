open Alcotest
open Symsuite.Models.Durability

(* Exemples de durabilité pour les tests *)
let durability_full = init_durability 10 10
let durability_partial = init_durability 10 5
let durability_zero = init_durability 10 0

(* Test de `init_durability` *)
let test_init_durability () =
  let dura = init_durability 15 10 in
  Alcotest.(check int) "Max durability initialized" 15 (get_max_durability dura);
  Alcotest.(check int)
    "Active durability initialized" 10 (get_act_durability dura)

(* Test de `decrease_durability` *)
let test_decrease_durability () =
  let decreased = decrease_durability durability_full in
  Alcotest.(check int)
    "Max durability unchanged" 10
    (get_max_durability decreased);
  Alcotest.(check int)
    "Active durability decreased" 9
    (get_act_durability decreased);
  let decreased_zero = decrease_durability durability_zero in
  Alcotest.(check int)
    "Active durability stays at zero" 0
    (get_act_durability decreased_zero)

(* Test de `increase_durability` *)
let test_increase_durability () =
  let increased = increase_durability durability_partial in
  Alcotest.(check int)
    "Max durability unchanged" 10
    (get_max_durability increased);
  Alcotest.(check int)
    "Active durability increased" 6
    (get_act_durability increased);
  let increased_max = increase_durability durability_full in
  Alcotest.(check int)
    "Active durability capped at max" 10
    (get_act_durability increased_max)

(* Test de `is_depleted` *)
let test_is_depleted () =
  Alcotest.(check bool)
    "Full durability is not depleted" false
    (is_depleted durability_full);
  Alcotest.(check bool)
    "Partial durability is not depleted" false
    (is_depleted durability_partial);
  Alcotest.(check bool)
    "Zero durability is depleted" true
    (is_depleted durability_zero)

(* Test de `get_max_durability` et `get_act_durability` *)
let test_get_durability () =
  Alcotest.(check int)
    "Max durability retrieved" 10
    (get_max_durability durability_full);
  Alcotest.(check int)
    "Active durability retrieved" 10
    (get_act_durability durability_full);
  Alcotest.(check int)
    "Max durability unchanged for partial" 10
    (get_max_durability durability_partial);
  Alcotest.(check int)
    "Active durability retrieved for partial" 5
    (get_act_durability durability_partial)

(* Suite des tests *)
let () =
  Alcotest.run "Durability Tests"
    [
      ( "init_durability",
        [ test_case "Test init_durability" `Quick test_init_durability ] );
      ( "decrease_durability",
        [ test_case "Test decrease_durability" `Quick test_decrease_durability ]
      );
      ( "increase_durability",
        [ test_case "Test increase_durability" `Quick test_increase_durability ]
      );
      ("is_depleted", [ test_case "Test is_depleted" `Quick test_is_depleted ]);
      ( "get_durability",
        [ test_case "Test get_durability" `Quick test_get_durability ] );
    ]
