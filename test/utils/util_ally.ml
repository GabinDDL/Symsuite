open Symsuite.Models

let tiles_to_not_modify =
  [
    Tile.init_tile Element.Leaf None;
    Tile.init_tile Element.Fire None;
    Tile.init_tile Element.Leaf None;
    Tile.init_tile Element.Water None;
    Tile.init_tile Element.Neutral None;
    Tile.init_tile Element.Leaf None;
    Tile.init_tile Element.Dark None;
    Tile.init_tile Element.Water None;
    Tile.init_tile Element.Neutral None;
    Tile.init_tile Element.Neutral None;
    Tile.init_tile Element.Leaf None;
    Tile.init_tile Element.Leaf None;
  ]

let tiles_to_modify_one =
  [
    Tile.init_tile Element.Fire None;
    Tile.init_tile Element.Water None;
    Tile.init_tile Element.Leaf None;
  ]

let tiles_to_modify_few =
  [
    Tile.init_tile Element.Dark None;
    Tile.init_tile Element.Fire None;
    Tile.init_tile Element.Dark None;
    Tile.init_tile Element.Leaf None;
    Tile.init_tile Element.Dark None;
    Tile.init_tile Element.Neutral None;
    Tile.init_tile Element.Neutral None;
    Tile.init_tile Element.Neutral None;
    Tile.init_tile Element.Dark None;
    Tile.init_tile Element.Dark None;
    Tile.init_tile Element.Neutral None;
    Tile.init_tile Element.Neutral None;
    Tile.init_tile Element.Dark None;
    Tile.init_tile Element.Neutral None;
    Tile.init_tile Element.Neutral None;
  ]

let get_content profile =
  match Ally.init_ingame_contents [ profile ] with
  | hd :: [] -> hd
  | _ -> assert false

let ally_to_not_modify =
  let profile =
    Ally.init_profile "Ally to not modify" Ally.Multiple Element.Light
      (Booster.Explosion Booster.Vertical)
      (Ally.min_can_use_limit + List.length tiles_to_not_modify)
  in
  get_content profile

let ally_to_modify_one =
  let profile =
    Ally.init_profile "Ally to modify one" Ally.Brute Element.Water
      (Booster.Explosion Booster.Horizontal)
      (Ally.min_can_use_limit + List.length tiles_to_modify_one)
  in
  get_content profile

let ally_to_modify_few =
  let profile =
    Ally.init_profile "Ally to modify few" Ally.Brute Element.Dark
      (Booster.Explosion Booster.Cross)
      (Ally.min_can_use_limit + List.length tiles_to_modify_few)
  in
  get_content profile


let ally_to_modify_and_reinitialize =
  let profile =
    Ally.init_profile "Ally to modify and reinitialize" Ally.Brute Element.Dark
      (Booster.Explosion Booster.Cross)
      (Ally.min_can_use_limit + 3)
  in
  get_content profile
