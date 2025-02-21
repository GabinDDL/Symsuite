open Symsuite.Models

let goals_not_good_element =
  Goals.init
    ~element:[ (Element.Fire, 4); (Element.Water, 3); (Element.Light, 1) ]
    ()

let goals_one_element =
  Goals.init
    ~element:[ (Element.Water, 3); (Element.Leaf, 7); (Element.Light, 1) ]
    ()

let goals_few_element =
  Goals.init
    ~element:[ (Element.Light, 12); (Element.Leaf, 3); (Element.Dark, 5) ]
    ()

let goals_null_not_modified =
  Goals.init
    ~element:[ (Element.Light, 2); (Element.Fire, 1) ]
    ~destructible:1 ~basic_enemy:2 ~boss_enemy:1 ()

let goals_for_all_finished =
  Goals.init ~element:[ (Element.Fire, 2) ] ~destructible:1 ~boss_enemy:1 ()
