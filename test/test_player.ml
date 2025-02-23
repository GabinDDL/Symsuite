open Alcotest
open Symsuite.Models
open Utils.Util_player

let test_init () =
  let p = Player.init "Test" in
  Alcotest.(check bool) "Init allies empty" true (Player.get_allies p = []);
  let c = Player.get_collectibles p in
  Alcotest.(check bool)
    "Init collectibles coins null" true
    (Collectibles.get_copper_coins_number c = 0
    && Collectibles.get_silver_coins_number c = 0)

let test_add_ally_modified () =
  let new_player = Player.add_ally player_init ally_to_add1 in
  Alcotest.(check bool) "Not error" true (not (Result.is_error new_player));
  Result.iter
    (fun p ->
      Alcotest.(check bool)
        "Contains ally" true
        (Player.get_allies p = [ ally_to_add1 ]))
    new_player;
  let new_player =
    Result.bind new_player (fun p -> Player.add_ally p ally_to_add2)
  in
  Alcotest.(check bool) "Not error" true (not (Result.is_error new_player));
  Result.iter
    (fun p ->
      Alcotest.(check bool)
        "Contains 2 ally" true
        (List.length (Player.get_allies p) = 2))
    new_player;
  let new_player =
    Result.bind new_player (fun p -> Player.add_ally p ally_to_add3)
  in
  Alcotest.(check bool) "Not error" true (not (Result.is_error new_player));
  Result.iter
    (fun p ->
      Alcotest.(check bool)
        "Contains 3 ally" true
        (List.length (Player.get_allies p) = 3))
    new_player

let test_add_ally_same_elements () =
  let p = Player.add_ally player_init ally_to_add1 in
  let p = Result.bind p (fun p -> Player.add_ally p ally_to_add2) in
  let p = Result.bind p (fun p -> Player.add_ally p ally_to_add3) in
  let perror =
    Result.bind p (fun p -> Player.add_ally p same_ally_element_to_add_1)
  in
  Alcotest.(check bool) "Error" true (Result.is_error perror);
  let perror =
    Result.bind p (fun p -> Player.add_ally p same_ally_element_to_add_2)
  in
  Alcotest.(check bool) "Error" true (Result.is_error perror)

let () =
  Alcotest.run "Player Tests"
    [
      ("init", [ test_case "Test init" `Quick test_init ]);
      ( "add_ally",
        [
          test_case "Test add ally modified" `Quick test_add_ally_modified;
          test_case "Test add ally same elements" `Quick
            test_add_ally_same_elements;
        ] );
    ]
