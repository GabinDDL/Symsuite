open Symsuite.Models

(* Fictives examples *)
let example_element = Element.Fire

let example_booster_some =
  Some (Booster.Transform (Zone.Horizontal, Element.Water))

let example_booster_none = None
let example_tile_some = Tile.init example_element example_booster_some
let example_tile_none = Tile.init example_element example_booster_none
