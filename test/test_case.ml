open Alcotest
open Symsuite.Tile
open Symsuite.Obstacle
open Symsuite.Element
open Symsuite.Case

(* Cas de test : exemples fictifs *)
let example_obstacle = (* Remplacez par une valeur réelle de type obstacle *) Unbreakable
let example_tile = (* Remplacez par une valeur réelle de type tile *) init_tile Fire None

(* Exemple d'instances de `case` *)
let case_obstacle = Obstacle example_obstacle
let case_tile = Tile example_tile
let case_empty = Empty

(* Test de `to_string_case` *)
let test_to_string_case () =
  Alcotest.(check string)
    "Obstacle string" (to_string_obstacle example_obstacle) 
    (to_string_case case_obstacle);
  Alcotest.(check string)
    "Tile string" (to_string_tile example_tile) 
    (to_string_case case_tile);
  Alcotest.(check string)
    "Empty string" "Empty" 
    (to_string_case case_empty)

(* Test de `pp_case` *)
let test_pp_case () =
  Alcotest.(check string)
    "Pretty print Obstacle" (to_string_obstacle example_obstacle)
    (Format.asprintf "%a" pp_case case_obstacle);
  Alcotest.(check string)
    "Pretty print Tile" (to_string_tile example_tile)
    (Format.asprintf "%a" pp_case case_tile);
  Alcotest.(check string)
    "Pretty print Empty" "Empty"
    (Format.asprintf "%a" pp_case case_empty)

(* Test de `is_obstacle` *)
let test_is_obstacle () =
  Alcotest.(check bool) "Obstacle detected" true (is_obstacle case_obstacle);
  Alcotest.(check bool) "Tile is not obstacle" false (is_obstacle case_tile);
  Alcotest.(check bool) "Empty is not obstacle" false (is_obstacle case_empty)

(* Test de `is_tile` *)
let test_is_tile () =
  Alcotest.(check bool) "Tile detected" true (is_tile case_tile);
  Alcotest.(check bool) "Obstacle is not tile" false (is_tile case_obstacle);
  Alcotest.(check bool) "Empty is not tile" false (is_tile case_empty)

(* Test de `is_empty` *)
let test_is_empty () =
  Alcotest.(check bool) "Empty detected" true (is_empty case_empty);
  Alcotest.(check bool) "Obstacle is not empty" false (is_empty case_obstacle);
  Alcotest.(check bool) "Tile is not empty" false (is_empty case_tile)

(* Test de `get_obstacle` *)
let test_get_obstacle () =
  Alcotest.(check (result (of_pp pp_obstacle) string))
    "Obstacle returned" (Ok example_obstacle) (get_obstacle case_obstacle);
  Alcotest.(check (result (of_pp pp_obstacle) string))
    "Tile is not obstacle" (Error "NotAnObstacle") (get_obstacle case_tile);
  Alcotest.(check (result (of_pp pp_obstacle) string))
    "Empty is not obstacle" (Error "NotAnObstacle") (get_obstacle case_empty)

(* Test de `get_tile` *)
let test_get_tile () =
  Alcotest.(check (result (of_pp pp_tile) string))
    "Tile returned" (Ok example_tile) (get_tile case_tile);
  Alcotest.(check (result (of_pp pp_tile) string))
    "Obstacle is not tile" (Error "NotATile") (get_tile case_obstacle);
  Alcotest.(check (result (of_pp pp_tile) string))
    "Empty is not tile" (Error "NotATile") (get_tile case_empty)

(* Suite des tests *)
let () =
  Alcotest.run "Case Tests" [
    "to_string_case", [ test_case "Test to_string_case" `Quick test_to_string_case ];
    "pp_case", [ test_case "Test pp_case" `Quick test_pp_case ];
    "is_obstacle", [ test_case "Test is_obstacle" `Quick test_is_obstacle ];
    "is_tile", [ test_case "Test is_tile" `Quick test_is_tile ];
    "is_empty", [ test_case "Test is_empty" `Quick test_is_empty ];
    "get_obstacle", [ test_case "Test get_obstacle" `Quick test_get_obstacle ];
    "get_tile", [ test_case "Test get_tile" `Quick test_get_tile ];
  ]
