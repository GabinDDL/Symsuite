open Alcotest
open Symsuite.Models.Tile
open Symsuite.Models.Obstacle
open Symsuite.Models.Element
open Symsuite.Models.Case

(* Cas de test : exemples fictifs *)
let example_obstacle =
  (* Remplacez par une valeur réelle de type obstacle *) Unbreakable

let example_tile =
  (* Remplacez par une valeur réelle de type tile *) init_tile Fire None

(* Exemple d'instances de `case` *)
let case_obstacle = Obstacle example_obstacle
let case_tile = Tile example_tile
let case_empty = Empty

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
    "Obstacle returned" (Ok example_obstacle)
    (get_obstacle case_obstacle);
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
  Alcotest.run "Case Tests"
    [
      ("is_obstacle", [ test_case "Test is_obstacle" `Quick test_is_obstacle ]);
      ("is_tile", [ test_case "Test is_tile" `Quick test_is_tile ]);
      ("is_empty", [ test_case "Test is_empty" `Quick test_is_empty ]);
      ( "get_obstacle",
        [ test_case "Test get_obstacle" `Quick test_get_obstacle ] );
      ("get_tile", [ test_case "Test get_tile" `Quick test_get_tile ]);
    ]
