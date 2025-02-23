open Alcotest
open Utils.Util_enemy
open Symsuite.Models

let test_init_element () =
  let e_test = Enemy.init "Test" Basic Element.Fire (Some Element.Water) 1 in
  Alcotest.(check bool)
    "Check good type 2" true
    (Enemy.get_element1 e_test = Element.Fire
    && Enemy.get_possible_element2 e_test = Some Element.Water);

  let e_test = Enemy.init "Test" Basic Element.Light (Some Element.Light) 1 in
  Alcotest.(check bool)
    "Check good type 2" true
    (Enemy.get_element1 e_test = Element.Light
    && Enemy.get_possible_element2 e_test = None)

let test_kill_enemy () =
  let e_dead, lst =
    Enemy.update_list [ enemy_to_kill ] (Enemy.get_pv enemy_to_kill)
  in
  Alcotest.(check bool) "Check update returns killed enemy" true (None <> e_dead);
  Alcotest.(check bool) "Check list is empty" true ([] = lst);
  Option.iter
    (fun e_dead ->
      Alcotest.(check bool) "Check is enemy dead" true (Enemy.is_dead e_dead))
    e_dead

let () =
  Alcotest.run "Enemies Tests"
    [
      ("kill_enemy", [ test_case "Test kill_enemy" `Quick test_kill_enemy ]);
      ( "init_element",
        [ test_case "Test init_element" `Quick test_init_element ] );
    ]
