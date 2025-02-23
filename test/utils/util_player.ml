open Symsuite.Models

let player_init = Player.init "Test"

let ally_to_add1 =
  Ally.init_profile "Ally1" Ally.Multiple Element.Fire
    (Booster.Explosion Zone.Horizontal) 1

let ally_to_add2 =
  Ally.init_profile "Ally2" Ally.Multiple Element.Dark
    (Booster.Transform (Zone.Square, Element.Dark))
    2

let ally_to_add3 =
  Ally.init_profile "Ally3" Ally.Brute Element.Light
    (Booster.Explosion Zone.Cross) 3

let same_ally_element_to_add_1 =
  Ally.init_profile "Ally_same1" Ally.Brute Element.Dark
    (Booster.Transform (Zone.Cross, Element.Dark))
    4

let same_ally_element_to_add_2 =
  Ally.init_profile "Ally_same2" Ally.Multiple Element.Light
    (Booster.Transform (Zone.Square, Element.Water))
    4
