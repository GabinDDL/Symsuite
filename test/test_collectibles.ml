open Alcotest
open Symsuite.Models

(* Test of `init` *)

let test_init () =
  let c = Collectibles.init () in
  Alcotest.(check int)
    "Init copper coin of collectibles" 0
    (Collectibles.get_copper_coins_number c);

  Alcotest.(check int)
    "Init silver coin of collectibles" 0
    (Collectibles.get_silver_coins_number c)

let test_increase_copper_coins () =
  let c = Collectibles.init () in
  let c = Collectibles.increase_copper_coins c 10 in
  Alcotest.(check int)
    "Increase copper coins of collectibles" 10
    (Collectibles.get_copper_coins_number c);
  let c = Collectibles.increase_copper_coins c 20 in
  Alcotest.(check int)
    "Increase copper coins of collectibles" 30
    (Collectibles.get_copper_coins_number c);
  let c = Collectibles.increase_copper_coins c (-5) in
  Alcotest.(check int)
    "Increase copper coins of collectibles" 30
    (Collectibles.get_copper_coins_number c)

let test_increase_silver_coins () =
  let c = Collectibles.init () in
  let c = Collectibles.increase_silver_coins c 10 in
  Alcotest.(check int)
    "Increase silver coins of collectibles" 10
    (Collectibles.get_silver_coins_number c);
  let c = Collectibles.increase_silver_coins c 20 in
  Alcotest.(check int)
    "Increase silver coins of collectibles" 30
    (Collectibles.get_silver_coins_number c);
  let c = Collectibles.increase_silver_coins c (-5) in
  Alcotest.(check int)
    "Increase silver coins of collectibles on negative value" 30
    (Collectibles.get_silver_coins_number c)

let test_decrease_copper_coins () =
  let c = Collectibles.init () in
  let c = Collectibles.increase_copper_coins c 100 in
  let c = Collectibles.decrease_copper_coins c 30 in
  Alcotest.(check int)
    "Decrease copper coins of collectibles" 70
    (Collectibles.get_copper_coins_number c);
  let c = Collectibles.decrease_copper_coins c (-5) in
  Alcotest.(check int)
    "Decrease copper coins of collectibles on negative value" 70
    (Collectibles.get_copper_coins_number c);
  let c = Collectibles.decrease_copper_coins c 100 in
  Alcotest.(check int)
    "Decrease copper coins of collectibles and not be negative" 0
    (Collectibles.get_copper_coins_number c)

let test_decrease_silver_coins () =
  let c = Collectibles.init () in
  let c = Collectibles.increase_silver_coins c 100 in
  let c = Collectibles.decrease_silver_coins c 30 in
  Alcotest.(check int)
    "Decrease silver coins of collectibles" 70
    (Collectibles.get_silver_coins_number c);
  let c = Collectibles.decrease_silver_coins c (-5) in
  Alcotest.(check int)
    "Decrease silver coins of collectibles on negative value" 70
    (Collectibles.get_silver_coins_number c);
  let c = Collectibles.decrease_silver_coins c 100 in
  Alcotest.(check int)
    "Decrease silver coins of collectibles and not be negative" 0
    (Collectibles.get_silver_coins_number c)

let () =
  Alcotest.run "Collectibles Tests"
    [
      ("init", [ test_case "Test init" `Quick test_init ]);
      ( "increase_copper_coins",
        [
          test_case "Test increase_copper_coins" `Quick
            test_increase_copper_coins;
        ] );
      ( "increase_silver_coins",
        [
          test_case "Test increase_silver_coins" `Quick
            test_increase_silver_coins;
        ] );
      ( "decrease_copper_coins",
        [
          test_case "Test decrease_copper_coins" `Quick
            test_decrease_copper_coins;
        ] );
      ( "decrease_silver_coins",
        [
          test_case "Test decrease_silver_coins" `Quick
            test_decrease_silver_coins;
        ] );
    ]
