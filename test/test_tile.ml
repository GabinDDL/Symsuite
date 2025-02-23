open Alcotest
open Symsuite.Models

(* Exemples de données fictives pour les tests *)
let example_element = Element.Fire

let example_booster_some =
  Some (Booster.Transform (Zone.Horizontal, Element.Water))

let example_booster_none = None
let example_tile_some = Tile.init example_element example_booster_some
let example_tile_none = Tile.init example_element example_booster_none

(* Test de `init_tile` *)
let test_init_tile () =
  let tile = Tile.init example_element example_booster_some in
  Alcotest.(check string)
    "Init tile element" "[element: Fire; boost: Transform(Horizontal, Water)]"
    (Tile.to_string tile);
  let tile_none = Tile.init example_element example_booster_none in
  Alcotest.(check string)
    "Init tile without booster" " [element: Fire; boost: None]"
    (Tile.to_string tile_none)

(* Test de `trigger_tile` *)
let test_trigger_tile () =
  (* Cas où le booster est de type Explosion *)
  let explosion_booster = Booster.Explosion Zone.Horizontal in
  Alcotest.(check (option (of_pp Tile.pp)))
    "Explosion removes tile" None
    (Tile.trigger example_tile_some explosion_booster);

  (* Cas où le booster est de type Transform *)
  let transform_booster = Booster.Transform (Zone.Horizontal, Element.Water) in
  let expected_tile = Tile.init Water None in
  Alcotest.(check (option (of_pp Tile.pp)))
    "Transform modifies tile" (Some expected_tile)
    (Tile.trigger example_tile_some transform_booster);

  (* Cas où le booster est inexistant (None) *)
  Alcotest.(check (option (of_pp Tile.pp)))
    "No booster does nothing" None
    (Tile.trigger example_tile_none explosion_booster)

(* Suite des tests *)
let () =
  Alcotest.run "Tile Tests"
    [
      ("init_tile", [ test_case "Test init_tile" `Quick test_init_tile ]);
      ( "trigger_tile",
        [ test_case "Test trigger_tile" `Quick test_trigger_tile ] );
    ]
