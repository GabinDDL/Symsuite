open Alcotest
open Symsuite.Element
open Symsuite.Booster

(* Exemples de données fictives *)
let example_zone_horizontal = Horizontal
let example_zone_vertical = Vertical
let example_zone_cross = Cross
let example_zone_square = Square

let example_booster_explosion = Explosion Horizontal
let example_booster_transform = Transform (Cross, Fire)

(* Test de `to_string_zone` *)
let test_to_string_zone () =
  Alcotest.(check string)
    "Horizontal zone" "Horizontal" (to_string_zone example_zone_horizontal);
  Alcotest.(check string)
    "Vertical zone" "Vertical" (to_string_zone example_zone_vertical);
  Alcotest.(check string)
    "Cross zone" "Cross" (to_string_zone example_zone_cross);
  Alcotest.(check string)
    "Square zone" "Square" (to_string_zone example_zone_square)

(* Test de `to_string_booster` *)
let test_to_string_booster () =
  Alcotest.(check string)
    "Explosion booster" "Explosion(Horizontal)"
    (to_string_booster example_booster_explosion);
  Alcotest.(check string)
    "Transform booster" "Transform(Cross, Fire)"
    (to_string_booster example_booster_transform)

(* Test de `pp_zone` *)
let test_pp_zone () =
  Alcotest.(check string)
    "Pretty print Horizontal zone" "Horizontal"
    (Format.asprintf "%a" pp_zone example_zone_horizontal);
  Alcotest.(check string)
    "Pretty print Vertical zone" "Vertical"
    (Format.asprintf "%a" pp_zone example_zone_vertical);
  Alcotest.(check string)
    "Pretty print Cross zone" "Cross"
    (Format.asprintf "%a" pp_zone example_zone_cross);
  Alcotest.(check string)
    "Pretty print Square zone" "Square"
    (Format.asprintf "%a" pp_zone example_zone_square)

(* Test de `pp_booster` *)
let test_pp_booster () =
  Alcotest.(check string)
    "Pretty print Explosion booster" "Explosion(Horizontal)"
    (Format.asprintf "%a" pp_booster example_booster_explosion);
  Alcotest.(check string)
    "Pretty print Transform booster" "Transform(Cross, Fire)"
    (Format.asprintf "%a" pp_booster example_booster_transform)

(* Suite des tests *)
let () =
  Alcotest.run "Booster Tests" [
    "to_string_zone", [ test_case "Test to_string_zone" `Quick test_to_string_zone ];
    "to_string_booster", [ test_case "Test to_string_booster" `Quick test_to_string_booster ];
    "pp_zone", [ test_case "Test pp_zone" `Quick test_pp_zone ];
    "pp_booster", [ test_case "Test pp_booster" `Quick test_pp_booster ];
  ]
