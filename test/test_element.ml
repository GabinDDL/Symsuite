open Alcotest
open Symsuite.Models.Element

(* Test de `is_strong_against` *)
let test_is_strong_against () =
  Alcotest.(check bool)
    "Fire is strong against Leaf" true
    (is_strong_against Fire Leaf);
  Alcotest.(check bool)
    "Water is strong against Fire" true
    (is_strong_against Water Fire);
  Alcotest.(check bool)
    "Leaf is strong against Water" true
    (is_strong_against Leaf Water);
  Alcotest.(check bool)
    "Light is strong against Dark" true
    (is_strong_against Light Dark);
  Alcotest.(check bool)
    "Dark is strong against Light" true
    (is_strong_against Dark Light);
  Alcotest.(check bool)
    "Fire is not strong against Water" false
    (is_strong_against Fire Water);
  Alcotest.(check bool)
    "Water is not strong against Leaf" false
    (is_strong_against Water Leaf);
  Alcotest.(check bool)
    "Water is not strong Water" false
    (is_strong_against Water Water)

(* Test de `is_weak_against` *)
let test_is_weak_against () =
  Alcotest.(check bool)
    "Leaf is weak against Fire" true
    (is_weak_against Leaf Fire);
  Alcotest.(check bool)
    "Fire is weak against Water" true
    (is_weak_against Fire Water);
  Alcotest.(check bool)
    "Water is weak against Leaf" true
    (is_weak_against Water Leaf);
  Alcotest.(check bool)
    "Water is weak against Water" true
    (is_weak_against Water Water);
  Alcotest.(check bool)
    "Dark is not weak against Light" false
    (is_weak_against Dark Light);
  Alcotest.(check bool)
    "Light is not weak against Dark" false
    (is_weak_against Light Dark);
  Alcotest.(check bool)
    "Water is not weak against Fire" false
    (is_weak_against Water Fire)

(* Test de `is_weak_against` *)
let test_get_effectiveness_multiplicator () =
  Alcotest.(check (pair int int))
    "Leaf against Fire None " (1, 2)
    (get_effectiveness_multiplicator Leaf Fire None);
  Alcotest.(check (pair int int))
    "Water against Fire Leaf " (2, 2)
    (get_effectiveness_multiplicator Water Fire (Some Leaf));
  Alcotest.(check (pair int int))
    "Water against Water Leaf " (1, 4)
    (get_effectiveness_multiplicator Water Water (Some Leaf));
  Alcotest.(check (pair int int))
    "Water against Water Leaf " (1, 4)
    (get_effectiveness_multiplicator Water Leaf (Some Water));
  Alcotest.(check (pair int int))
    "Water against Leaf Leaf " (1, 4)
    (get_effectiveness_multiplicator Water Leaf (Some Leaf));
  Alcotest.(check (pair int int))
    "Water against Neutral Leaf " (1, 2)
    (get_effectiveness_multiplicator Water Leaf (Some Neutral))

(* Suite des tests *)
let () =
  Alcotest.run "Element Tests"
    [
      ( "is_strong_against",
        [ test_case "Test is_strong_against" `Quick test_is_strong_against ] );
      ( "is_weak_against",
        [ test_case "Test is_weak_against" `Quick test_is_weak_against ] );
      ( "get_effectiveness_multiplicator",
        [
          test_case "Test get_effectiveness_multiplicator" `Quick
            test_get_effectiveness_multiplicator;
        ] );
    ]
