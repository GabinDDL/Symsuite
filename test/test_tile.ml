open Alcotest
open Symsuite.Element
open Symsuite.Booster
open Symsuite.Tile

(* Exemples de données fictives pour les tests *)
let example_element = Fire
let example_booster_some = Some (Transform (Horizontal, Water))
let example_booster_none = None

let example_tile_some = init_tile example_element example_booster_some
let example_tile_none = init_tile example_element example_booster_none

(* Test de `to_string_tile` *)
let test_to_string_tile () =
  Alcotest.(check string)
    "Tile with booster" "[element: Fire; boost: Transform(Horizontal, Water)]"
    (to_string_tile example_tile_some);
  Alcotest.(check string)
    "Tile without booster" " [element: Fire; boost: None]"
    (to_string_tile example_tile_none)

(* Test de `pp_tile` *)
let test_pp_tile () =
  Alcotest.(check string)
    "Pretty print tile with booster" "[element: Fire; boost: Transform(Horizontal, Water)]"
    (Format.asprintf "%a" pp_tile example_tile_some);
  Alcotest.(check string)
    "Pretty print tile without booster" " [element: Fire; boost: None]"
    (Format.asprintf "%a" pp_tile example_tile_none)

(* Test de `init_tile` *)
let test_init_tile () =
  let tile = init_tile example_element example_booster_some in
  Alcotest.(check string)
    "Init tile element" "[element: Fire; boost: Transform(Horizontal, Water)]"
    (to_string_tile tile);
  let tile_none = init_tile example_element example_booster_none in
  Alcotest.(check string)
    "Init tile without booster" " [element: Fire; boost: None]"
    (to_string_tile tile_none)

(* Test de `trigger_tile` *)
let test_trigger_tile () =
  (* Cas où le booster est de type Explosion *)
  let explosion_booster = Explosion Horizontal in
  Alcotest.(check (option (of_pp pp_tile)))
    "Explosion removes tile" None
    (trigger_tile example_tile_some explosion_booster);

  (* Cas où le booster est de type Transform *)
  let transform_booster = Transform (Horizontal, Water) in
  let expected_tile = init_tile Water None in
  Alcotest.(check (option (of_pp pp_tile)))
    "Transform modifies tile" (Some expected_tile)
    (trigger_tile example_tile_some transform_booster);

  (* Cas où le booster est inexistant (None) *)
  Alcotest.(check (option (of_pp pp_tile)))
    "No booster does nothing" None
    (trigger_tile example_tile_none explosion_booster)

(* Suite des tests *)
let () =
  Alcotest.run "Tile Tests" [
    "to_string_tile", [ test_case "Test to_string_tile" `Quick test_to_string_tile ];
    "pp_tile", [ test_case "Test pp_tile" `Quick test_pp_tile ];
    "init_tile", [ test_case "Test init_tile" `Quick test_init_tile ];
    "trigger_tile", [ test_case "Test trigger_tile" `Quick test_trigger_tile ];
  ]
