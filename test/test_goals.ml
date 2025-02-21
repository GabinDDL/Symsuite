open Alcotest
open Utils.Util_goals
open Symsuite.Models

let test_init_empty () =
  let g_empty = Goals.init () in
  Alcotest.(check bool)
    "All elements None" true
    (Goals.get_element_goals g_empty = []
    && Goals.get_destructible_goal g_empty = None
    && Goals.get_basic_enemy_goal g_empty = None
    && Goals.get_boss_enemy_goal g_empty = None)

let test_init_element () =
  let g_elements =
    Goals.init ~element:[ (Element.Fire, 1); (Element.Leaf, 2) ] ()
  in
  Alcotest.(check bool)
    "Elements good" true
    (Goals.get_element_goals g_elements
     = [ (Element.Fire, 1); (Element.Leaf, 2) ]
    && Goals.get_destructible_goal g_elements = None
    && Goals.get_basic_enemy_goal g_elements = None
    && Goals.get_boss_enemy_goal g_elements = None)

let test_init_same_elements () =
  let g_few_same_elements =
    Goals.init
      ~element:
        [
          (Element.Leaf, 1);
          (Element.Leaf, 2);
          (Element.Water, 3);
          (Element.Fire, 6);
          (Element.Light, 2);
          (Element.Water, 2);
        ]
      ()
  in
  Alcotest.(check bool)
    "Don't have same elements" true
    (Goals.get_element_goals g_few_same_elements
     = [
         (Element.Leaf, 1);
         (Element.Water, 3);
         (Element.Fire, 6);
         (Element.Light, 2);
       ]
    && Goals.get_destructible_goal g_few_same_elements = None
    && Goals.get_basic_enemy_goal g_few_same_elements = None
    && Goals.get_boss_enemy_goal g_few_same_elements = None)

let test_init_null_elements () =
  let g_null_elements =
    Goals.init
      ~element:
        [
          (Element.Light, 0);
          (Element.Leaf, 1);
          (Element.Water, -3);
          (Element.Fire, 6);
          (Element.Water, 2);
          (Element.Fire, 0);
        ]
      ()
  in
  Alcotest.(check bool)
    "Don't have negative or null elements" true
    (Goals.get_element_goals g_null_elements
     = [ (Element.Leaf, 1); (Element.Fire, 6); (Element.Water, 2) ]
    && Goals.get_destructible_goal g_null_elements = None
    && Goals.get_basic_enemy_goal g_null_elements = None
    && Goals.get_boss_enemy_goal g_null_elements = None)

let test_init_simple_goals () =
  let g_simple_goals =
    Goals.init ~destructible:3 ~basic_enemy:7 ~boss_enemy:1 ()
  in
  Alcotest.(check bool)
    "All goals" true
    (Goals.get_element_goals g_simple_goals = []
    && Goals.get_destructible_goal g_simple_goals = Some 3
    && Goals.get_basic_enemy_goal g_simple_goals = Some 7
    && Goals.get_boss_enemy_goal g_simple_goals = Some 1)

let test_init_null_goals () =
  let g_simple_goals =
    Goals.init ~destructible:(-1) ~basic_enemy:0 ~boss_enemy:(-4) ()
  in
  Alcotest.(check bool)
    "Null goals" true
    (Goals.get_element_goals g_simple_goals = []
    && Goals.get_destructible_goal g_simple_goals = None
    && Goals.get_basic_enemy_goal g_simple_goals = None
    && Goals.get_boss_enemy_goal g_simple_goals = None)

let test_progress_not_good_element () =
  let new_goals =
    Goals.progress goals_not_good_element
      [
        Tile (Tile.init_tile Element.Dark None);
        Tile
          (Tile.init_tile Element.Leaf
             (Some (Booster.Explosion Booster.Horizontal)));
        Tile (Tile.init_tile Element.Leaf None);
        Tile (Tile.init_tile Element.Dark None);
        Case.Obstacle Obstacle.Unbreakable;
        Tile (Tile.init_tile Element.Dark None);
        Tile (Tile.init_tile Element.Neutral None);
      ]
      []
  in
  Alcotest.(check bool)
    "Goal not progress" true
    (new_goals = goals_not_good_element)

let test_progress_one_element () =
  let new_goals =
    Goals.progress goals_one_element
      [ Tile (Tile.init_tile Element.Water None) ]
      []
  in
  Alcotest.(check bool)
    "Test one element" true
    (Goals.get_element_goals new_goals
    = [ (Element.Water, 2); (Element.Leaf, 7); (Element.Light, 1) ]);
  let new_goals =
    Goals.progress new_goals [ Tile (Tile.init_tile Element.Water None) ] []
  in
  Alcotest.(check bool)
    "Test one element" true
    (Goals.get_element_goals new_goals
    = [ (Element.Water, 1); (Element.Leaf, 7); (Element.Light, 1) ]);

  let new_goals =
    Goals.progress new_goals [ Tile (Tile.init_tile Element.Leaf None) ] []
  in
  Alcotest.(check bool)
    "Test one element" true
    (Goals.get_element_goals new_goals
    = [ (Element.Water, 1); (Element.Leaf, 6); (Element.Light, 1) ])

let test_progress_few_elements () =
  let new_goals =
    Goals.progress goals_few_element
      [
        Tile (Tile.init_tile Element.Leaf None);
        Tile (Tile.init_tile Element.Leaf None);
        Tile (Tile.init_tile Element.Light None);
        Tile (Tile.init_tile Element.Dark None);
        Tile (Tile.init_tile Element.Light None);
        Tile (Tile.init_tile Element.Dark None);
        Tile (Tile.init_tile Element.Leaf None);
        Tile (Tile.init_tile Element.Light None);
        Tile (Tile.init_tile Element.Light None);
      ]
      []
  in
  Alcotest.(check bool)
    "Test few elements" true
    (Goals.get_element_goals new_goals
    = [ (Element.Light, 8); (Element.Leaf, 0); (Element.Dark, 3) ])

let test_progress_null_not_modified () =
  let new_goals =
    Goals.progress goals_null_not_modified
      [
        Tile (Tile.init_tile Element.Fire None);
        Tile (Tile.init_tile Element.Light None);
        Tile (Tile.init_tile Element.Fire None);
        Obstacle (Obstacle.init_breakable_obstacle 3);
        Tile (Tile.init_tile Element.Fire None);
        Tile (Tile.init_tile Element.Light None);
        Obstacle (Obstacle.init_breakable_obstacle 1);
      ]
      [
        Enemy.init "Test1" Enemy.Boss Element.Fire (Some Element.Water) 1;
        Enemy.init "Test2" Enemy.Boss Element.Water None 1;
        Enemy.init "Test3" Enemy.Basic Element.Light None 1;
        Enemy.init "Test4" Enemy.Boss Element.Fire None 1;
        Enemy.init "Test5" Enemy.Basic Element.Dark None 1;
      ]
  in
  Alcotest.(check bool)
    "Test null not modified" true
    (Goals.get_element_goals new_goals
     = [ (Element.Light, 0); (Element.Fire, 0) ]
    && Goals.get_destructible_goal new_goals = Some 0
    && Goals.get_basic_enemy_goal new_goals = Some 0
    && Goals.get_boss_enemy_goal new_goals = Some 0)

let test_is_all_finished () =
  Alcotest.(check bool)
    "Test not finished" false
    (Goals.is_all_finished goals_for_all_finished);
  let new_goals =
    Goals.progress goals_for_all_finished
      [
        Tile (Tile.init_tile Element.Fire None);
        Obstacle (Obstacle.init_breakable_obstacle 1);
      ]
      []
  in
  Alcotest.(check bool)
    "Test not finished" false
    (Goals.is_all_finished new_goals);
  let new_goals =
    Goals.progress new_goals []
      [ Enemy.init "Test4" Enemy.Boss Element.Fire None 1 ]
  in
  Alcotest.(check bool)
    "Test not finished" false
    (Goals.is_all_finished new_goals);

  let new_goals =
    Goals.progress new_goals
      [ Tile (Tile.init_tile Element.Fire None) ]
      [ Enemy.init "Test4" Enemy.Boss Element.Fire None 1 ]
  in
  Alcotest.(check bool) "Test finished" true (Goals.is_all_finished new_goals)

let () =
  Alcotest.run "Goals Tests"
    [
      ( "init",
        [
          test_case "Test init empty" `Quick test_init_empty;
          test_case "Test init element" `Quick test_init_element;
          test_case "Test init same elements" `Quick test_init_same_elements;
          test_case "Test init null elements" `Quick test_init_null_elements;
          test_case "Test init simple goals" `Quick test_init_simple_goals;
          test_case "Test init null goals" `Quick test_init_null_goals;
        ] );
      ( "progress",
        [
          test_case "Test progress not good element" `Quick
            test_progress_not_good_element;
          test_case "Test progress one element" `Quick test_progress_one_element;
          test_case "Test progress few elements" `Quick
            test_progress_few_elements;
          test_case "Test progress null not modified" `Quick
            test_progress_null_not_modified;
        ] );
      ( "is_all_finished",
        [ test_case "Test is_all_finished" `Quick test_is_all_finished ] );
    ]
