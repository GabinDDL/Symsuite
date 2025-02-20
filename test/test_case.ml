open Alcotest
open Symsuite.Models

(* Cas de test : exemples fictifs *)
let example_obstacle = Obstacle.init_unbreakable

let example_tile =
  (* Remplacez par une valeur réelle de type tile *) Tile.init Fire None

(* Exemple d'instances de `case` *)
let case_obstacle = Case.Obstacle example_obstacle
let case_tile = Case.Tile example_tile
let case_empty = Case.Empty

(* Test de `is_obstacle` *)
let test_is_obstacle () =
  Alcotest.(check bool)
    "Obstacle detected" true
    (Case.is_obstacle case_obstacle);
  Alcotest.(check bool)
    "Tile is not obstacle" false
    (Case.is_obstacle case_tile);
  Alcotest.(check bool)
    "Empty is not obstacle" false
    (Case.is_obstacle case_empty)

(* Test de `is_tile` *)
let test_is_tile () =
  Alcotest.(check bool) "Tile detected" true (Case.is_tile case_tile);
  Alcotest.(check bool)
    "Obstacle is not tile" false
    (Case.is_tile case_obstacle);
  Alcotest.(check bool) "Empty is not tile" false (Case.is_tile case_empty)

(* Test de `is_empty` *)
let test_is_empty () =
  Alcotest.(check bool) "Empty detected" true (Case.is_empty case_empty);
  Alcotest.(check bool)
    "Obstacle is not empty" false
    (Case.is_empty case_obstacle);
  Alcotest.(check bool) "Tile is not empty" false (Case.is_empty case_tile)

(* Test de `get_obstacle` *)
let test_get_obstacle () =
  Alcotest.(check (result (of_pp Obstacle.pp) string))
    "Obstacle returned" (Ok example_obstacle)
    (Case.get_obstacle case_obstacle);
  Alcotest.(check (result (of_pp Obstacle.pp) string))
    "Tile is not obstacle" (Error "NotAnObstacle")
    (Case.get_obstacle case_tile);
  Alcotest.(check (result (of_pp Obstacle.pp) string))
    "Empty is not obstacle" (Error "NotAnObstacle")
    (Case.get_obstacle case_empty)

(* Test de `get_tile` *)
let test_get_tile () =
  Alcotest.(check (result (of_pp Tile.pp) string))
    "Tile returned" (Ok example_tile) (Case.get_tile case_tile);
  Alcotest.(check (result (of_pp Tile.pp) string))
    "Obstacle is not tile" (Error "NotATile")
    (Case.get_tile case_obstacle);
  Alcotest.(check (result (of_pp Tile.pp) string))
    "Empty is not tile" (Error "NotATile") (Case.get_tile case_empty)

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
