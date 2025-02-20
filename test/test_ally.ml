open Alcotest
open Utils.Util_ally
open Symsuite.Models

(* Test of `init_profile`*)

let test_init_profile () =
  let a =
    Ally.init_profile "test" Ally.Brute Element.Fire
      (Booster.Transform (Booster.Horizontal, Element.Fire))
      (Ally.min_can_use_limit + 10)
  in
  let a_less_min_limit =
    Ally.init_profile "test2" Ally.Multiple Element.Leaf
      (Booster.Explosion Booster.Cross)
      (Ally.min_can_use_limit - 10)
  in
  Alcotest.(check int) "Init level 1" 1 (Ally.get_level a);
  Alcotest.(check int)
    "Init can_use_limit"
    (Ally.min_can_use_limit + 10)
    (Ally.get_can_use_limit a);
  Alcotest.(check int)
    "Init can_use_limit less to the min" Ally.min_can_use_limit
    (Ally.get_can_use_limit a_less_min_limit)

(* Test of `update_content` *)

let test_update_content_not_modified () =
  let use_counter = Ally.get_use_counter ally_to_not_modify in
  let new_ally, boost =
    Ally.update_content ally_to_not_modify tiles_to_not_modify
  in
  Alcotest.(check int)
    "Check update content not modify use counter" use_counter
    (Ally.get_use_counter new_ally);
  Alcotest.(check bool)
    "Check update content returns no booster" true (None = boost)

let test_update_content_modify_one_element () =
  let use_counter = Ally.get_use_counter ally_to_modify_one in
  let new_ally, boost =
    Ally.update_content ally_to_modify_one tiles_to_modify_one
  in
  Alcotest.(check int)
    "Check update content modify use_counter by one" (use_counter - 1)
    (Ally.get_use_counter new_ally);
  Alcotest.(check bool)
    "Check update content returns no booster" true (None = boost)

let test_update_content_modify_few_elements () =
  let use_counter = Ally.get_use_counter ally_to_modify_few in
  let new_ally, boost =
    Ally.update_content ally_to_modify_few tiles_to_modify_few
  in
  Alcotest.(check int)
    "Check update content modify use_counter by few" (use_counter - 6)
    (Ally.get_use_counter new_ally);
  Alcotest.(check bool)
    "Check update content returns no booster" true (None = boost)

let test_update_content_modify_reinitialisation_and_get_booster () =
  let profile = Ally.get_profile ally_to_modify_and_reinitialize in
  let new_ally, boost =
    Ally.update_content ally_to_modify_and_reinitialize tiles_to_modify_few
  in
  Alcotest.(check int)
    "Check update content modify use_counter by few"
    (Ally.get_can_use_limit profile)
    (Ally.get_use_counter new_ally);
  Alcotest.(check bool)
    "Check update content returns no booster" true
    (Some (Ally.get_element profile, Ally.get_booster profile) = boost)

(* Tests cases *)
let () =
  Alcotest.run "Ally Tests"
    [
      ( "init_profile",
        [ test_case "Test init_profile" `Quick test_init_profile ] );
      ( "update_content",
        [
          test_case "Test update content not modified" `Quick
            test_update_content_not_modified;
          test_case "Test update content modify one element" `Quick
            test_update_content_modify_one_element;
          test_case "Test update content modify few elements" `Quick
            test_update_content_modify_few_elements;
          test_case
            "Test update content modify reinitialisation and get booster" `Quick
            test_update_content_modify_reinitialisation_and_get_booster;
        ] );
    ]
