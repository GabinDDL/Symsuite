open Symsuite.Models

let tiles_to_not_modify =
  [
    Tile.init Element.Leaf None;
    Tile.init Element.Fire None;
    Tile.init Element.Leaf None;
    Tile.init Element.Water None;
    Tile.init Element.Neutral None;
    Tile.init Element.Leaf None;
    Tile.init Element.Dark None;
    Tile.init Element.Water None;
    Tile.init Element.Neutral None;
    Tile.init Element.Neutral None;
    Tile.init Element.Leaf None;
    Tile.init Element.Leaf None;
  ]

let tiles_to_modify_one =
  [
    Tile.init Element.Fire None;
    Tile.init Element.Water None;
    Tile.init Element.Leaf None;
  ]

let tiles_to_modify_few =
  [
    Tile.init Element.Dark None;
    Tile.init Element.Fire None;
    Tile.init Element.Dark None;
    Tile.init Element.Leaf None;
    Tile.init Element.Dark None;
    Tile.init Element.Neutral None;
    Tile.init Element.Neutral None;
    Tile.init Element.Neutral None;
    Tile.init Element.Dark None;
    Tile.init Element.Dark None;
    Tile.init Element.Neutral None;
    Tile.init Element.Neutral None;
    Tile.init Element.Dark None;
    Tile.init Element.Neutral None;
    Tile.init Element.Neutral None;
  ]

let get_content profile =
  match Ally.init_ingame_contents [ profile ] with
  | hd :: [] -> hd
  | _ -> assert false

let ally_to_not_modify =
  let profile =
    Ally.init_profile "Ally to not modify" Ally.Multiple Element.Light
      (Booster.Explosion Zone.Vertical)
      (Ally.min_can_use_limit + List.length tiles_to_not_modify)
  in
  get_content profile

let ally_to_modify_one =
  let profile =
    Ally.init_profile "Ally to modify one" Ally.Brute Element.Water
      (Booster.Explosion Zone.Horizontal)
      (Ally.min_can_use_limit + List.length tiles_to_modify_one)
  in
  get_content profile

let ally_to_modify_few =
  let profile =
    Ally.init_profile "Ally to modify few" Ally.Brute Element.Dark
      (Booster.Explosion Zone.Cross)
      (Ally.min_can_use_limit + List.length tiles_to_modify_few)
  in
  get_content profile

let ally_to_modify_and_reinitialize =
  let profile =
    Ally.init_profile "Ally to modify and reinitialize" Ally.Brute Element.Dark
      (Booster.Explosion Zone.Cross)
      (Ally.min_can_use_limit + 3)
  in
  get_content profile
