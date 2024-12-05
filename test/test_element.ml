open Alcotest
open Symsuite.Element

(* Exemples d'éléments pour les tests *)
let element_water = Water
let element_fire = Fire
let element_leaf = Leaf
let element_light = Light
let element_psycho = Psycho

(* Test de `to_string_element` *)
let test_to_string_element () =
  Alcotest.(check string)
    "Water to string" "Water" (to_string_element element_water);
  Alcotest.(check string)
    "Fire to string" "Fire" (to_string_element element_fire);
  Alcotest.(check string)
    "Leaf to string" "Leaf" (to_string_element element_leaf);
  Alcotest.(check string)
    "Light to string" "Light" (to_string_element element_light);
  Alcotest.(check string)
    "Psycho to string" "Psycho" (to_string_element element_psycho)

(* Test de `pp_element` *)
let test_pp_element () =
  Alcotest.(check string)
    "Pretty print Water" "Water" (Format.asprintf "%a" pp_element element_water);
  Alcotest.(check string)
    "Pretty print Fire" "Fire" (Format.asprintf "%a" pp_element element_fire);
  Alcotest.(check string)
    "Pretty print Leaf" "Leaf" (Format.asprintf "%a" pp_element element_leaf);
  Alcotest.(check string)
    "Pretty print Light" "Light" (Format.asprintf "%a" pp_element element_light);
  Alcotest.(check string)
    "Pretty print Psycho" "Psycho" (Format.asprintf "%a" pp_element element_psycho)

(* Test de `is_strong_against` *)
let test_is_strong_against () =
  Alcotest.(check bool)
    "Fire is strong against Leaf" true (is_strong_against Fire Leaf);
  Alcotest.(check bool)
    "Water is strong against Fire" true (is_strong_against Water Fire);
  Alcotest.(check bool)
    "Leaf is strong against Water" true (is_strong_against Leaf Water);
  Alcotest.(check bool)
    "Light is strong against Psycho" true (is_strong_against Light Psycho);
  Alcotest.(check bool)
    "Psycho is strong against Light" true (is_strong_against Psycho Light);
  Alcotest.(check bool)
    "Fire is not strong against Water" false (is_strong_against Fire Water);
  Alcotest.(check bool)
    "Water is not strong against Leaf" false (is_strong_against Water Leaf)

(* Test de `is_weak_against` *)
let test_is_weak_against () =
  Alcotest.(check bool)
    "Leaf is weak against Fire" true (is_weak_against Leaf Fire);
  Alcotest.(check bool)
    "Fire is weak against Water" true (is_weak_against Fire Water);
  Alcotest.(check bool)
    "Water is weak against Leaf" true (is_weak_against Water Leaf);
  Alcotest.(check bool)
    "Psycho is not weak against Light" false (is_weak_against Psycho Light);
  Alcotest.(check bool)
    "Light is not weak against Psycho" false (is_weak_against Light Psycho);
  Alcotest.(check bool)
    "Water is not weak against Fire" false (is_weak_against Water Fire)

(* Suite des tests *)
let () =
  Alcotest.run "Element Tests" [
    "to_string_element", [ test_case "Test to_string_element" `Quick test_to_string_element ];
    "pp_element", [ test_case "Test pp_element" `Quick test_pp_element ];
    "is_strong_against", [ test_case "Test is_strong_against" `Quick test_is_strong_against ];
    "is_weak_against", [ test_case "Test is_weak_against" `Quick test_is_weak_against ];
  ]
