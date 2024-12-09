open Alcotest
open Symsuite.Element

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
    "Light is strong against Psycho" true
    (is_strong_against Light Psycho);
  Alcotest.(check bool)
    "Psycho is strong against Light" true
    (is_strong_against Psycho Light);
  Alcotest.(check bool)
    "Fire is not strong against Water" false
    (is_strong_against Fire Water);
  Alcotest.(check bool)
    "Water is not strong against Leaf" false
    (is_strong_against Water Leaf)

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
    "Psycho is not weak against Light" false
    (is_weak_against Psycho Light);
  Alcotest.(check bool)
    "Light is not weak against Psycho" false
    (is_weak_against Light Psycho);
  Alcotest.(check bool)
    "Water is not weak against Fire" false
    (is_weak_against Water Fire)

(* Suite des tests *)
let () =
  Alcotest.run "Element Tests"
    [
      ( "is_strong_against",
        [ test_case "Test is_strong_against" `Quick test_is_strong_against ] );
      ( "is_weak_against",
        [ test_case "Test is_weak_against" `Quick test_is_weak_against ] );
    ]
