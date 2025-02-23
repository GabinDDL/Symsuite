open Alcotest
open Utils.Util_tile
open Symsuite.Models

(* Test of `init_tile` *)
let test_init_tile () =
  let tile = Tile.init example_element example_booster_some in
  Alcotest.(check string)
    "Init tile element" "[element: Fire; boost: Transform(Horizontal, Water)]"
    (Tile.to_string tile);
  let tile_none = Tile.init example_element example_booster_none in
  Alcotest.(check string)
    "Init tile without booster" " [element: Fire; boost: None]"
    (Tile.to_string tile_none)

(* Test of `trigger_tile` *)
let test_trigger_tile () =
  (* Case where the booster has Explosion type *)
  let explosion_booster = Booster.Explosion Zone.Horizontal in
  Alcotest.(check (option (of_pp Tile.pp)))
    "Explosion removes tile" None
    (Tile.trigger example_tile_some explosion_booster);

  (* Case where the booster has Transform type *)
  let transform_booster = Booster.Transform (Zone.Horizontal, Element.Water) in
  let expected_tile = Tile.init Water None in
  Alcotest.(check (option (of_pp Tile.pp)))
    "Transform modifies tile" (Some expected_tile)
    (Tile.trigger example_tile_some transform_booster);

  (* Case where the booster is inexistant (None) *)
  Alcotest.(check (option (of_pp Tile.pp)))
    "No booster does nothing" None
    (Tile.trigger example_tile_none explosion_booster)


(* Tests Cases *)
let () =
  Alcotest.run "Tile Tests"
    [
      ("init_tile", [ test_case "Test init_tile" `Quick test_init_tile ]);
      ( "trigger_tile",
        [ test_case "Test trigger_tile" `Quick test_trigger_tile ] );
    ]
