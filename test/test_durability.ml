open Alcotest
open Symsuite.Durability

(* Exemples de durabilité pour les tests *)
let durability_full = { max_durability = 10; act_durability = 10 }
let durability_partial = { max_durability = 10; act_durability = 5 }
let durability_zero = { max_durability = 10; act_durability = 0 }

(* Test de `to_string_durability` *)
let test_to_string_durability () =
  Alcotest.(check string)
    "Full durability to string" "10/10" (to_string_durability durability_full);
  Alcotest.(check string)
    "Partial durability to string" "10/5" (to_string_durability durability_partial);
  Alcotest.(check string)
    "Zero durability to string" "10/0" (to_string_durability durability_zero)

(* Test de `pp_durability` *)
let test_pp_durability () =
  Alcotest.(check string)
    "Pretty print full durability" "10/10"
    (Format.asprintf "%a" pp_durability durability_full);
  Alcotest.(check string)
    "Pretty print partial durability" "10/5"
    (Format.asprintf "%a" pp_durability durability_partial);
  Alcotest.(check string)
    "Pretty print zero durability" "10/0"
    (Format.asprintf "%a" pp_durability durability_zero)

(* Test de `init_durability` *)
let test_init_durability () =
  let dura = init_durability 15 in
  Alcotest.(check int) "Max durability initialized" 15 dura.max_durability;
  Alcotest.(check int) "Active durability initialized" 15 dura.act_durability

(* Test de `decrease_durability` *)
let test_decrease_durability () =
  let decreased = decrease_durability durability_full in
  Alcotest.(check int) "Max durability unchanged" 10 decreased.max_durability;
  Alcotest.(check int) "Active durability decreased" 9 decreased.act_durability;
  let decreased_zero = decrease_durability durability_zero in
  Alcotest.(check int) "Active durability stays at zero" 0 decreased_zero.act_durability

(* Test de `increase_durability` *)
let test_increase_durability () =
  let increased = increase_durability durability_partial in
  Alcotest.(check int) "Max durability unchanged" 10 increased.max_durability;
  Alcotest.(check int) "Active durability increased" 6 increased.act_durability;
  let increased_max = increase_durability durability_full in
  Alcotest.(check int)
    "Active durability capped at max"
    10 increased_max.act_durability

(* Test de `is_depleted` *)
let test_is_depleted () =
  Alcotest.(check bool) "Full durability is not depleted" false (is_depleted durability_full);
  Alcotest.(check bool) "Partial durability is not depleted" false (is_depleted durability_partial);
  Alcotest.(check bool) "Zero durability is depleted" true (is_depleted durability_zero)

(* Test de `get_max_durability` et `get_act_durability` *)
let test_get_durability () =
  Alcotest.(check int)
    "Max durability retrieved" 10 (get_max_durability durability_full);
  Alcotest.(check int)
    "Active durability retrieved" 10 (get_act_durability durability_full);
  Alcotest.(check int)
    "Max durability unchanged for partial" 10 (get_max_durability durability_partial);
  Alcotest.(check int)
    "Active durability retrieved for partial" 5 (get_act_durability durability_partial)

(* Suite des tests *)
let () =
  Alcotest.run "Durability Tests" [
    "to_string_durability", [ test_case "Test to_string_durability" `Quick test_to_string_durability ];
    "pp_durability", [ test_case "Test pp_durability" `Quick test_pp_durability ];
    "init_durability", [ test_case "Test init_durability" `Quick test_init_durability ];
    "decrease_durability", [ test_case "Test decrease_durability" `Quick test_decrease_durability ];
    "increase_durability", [ test_case "Test increase_durability" `Quick test_increase_durability ];
    "is_depleted", [ test_case "Test is_depleted" `Quick test_is_depleted ];
    "get_durability", [ test_case "Test get_durability" `Quick test_get_durability ];
  ]
