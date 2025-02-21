open Alcotest
open Utils.Util_enemy
open Symsuite.Models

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
    [ ("kill_enemy", [ test_case "Test kill_enemy" `Quick test_kill_enemy ]) ]
