open Alcotest
open Symsuite.Models.Stack
open Symsuite.Models.Coordinate

(* Cas de test : exemples fictifs *)
let example_coord_stack =
  let st = Stack.empty in
  let st = Stack.push { x = 1; y = 2 } st in
  let st = Stack.push { x = 2; y = 1 } st in
  Stack.push { x = 10; y = 20 } st

let example_empty_stack = Stack.empty

let test_is_empty () =
  Alcotest.(check bool)
    "Stack.is_empty" true
    (Stack.is_empty example_empty_stack);
  Alcotest.(check bool)
    "Stack.is_empty" false
    (Stack.is_empty example_coord_stack)

let test_is_in () =
  Alcotest.(check bool)
    "Stack.is_in" true
    (Stack.is_in { x = 1; y = 2 } example_coord_stack);
  Alcotest.(check bool)
    "Stack.is_in" false
    (Stack.is_in { x = 27; y = 2 } example_coord_stack)

let test_truncate () =
  Alcotest.(check (of_pp (Stack.pp_stack pp_coordinate)))
    "Stack.truncate" Stack.empty
    (Stack.truncate { x = 1; y = 2 } example_coord_stack);
  Alcotest.(check (of_pp (Stack.pp_stack pp_coordinate)))
    "Stack.truncate" example_coord_stack
    (Stack.truncate { x = 1; y = 22 } example_coord_stack);
  Alcotest.(check (of_pp (Stack.pp_stack pp_coordinate)))
    "Stack.truncate"
    (snd (Stack.pop (snd (Stack.pop example_coord_stack))))
    (Stack.truncate { x = 2; y = 1 } example_coord_stack)

(* Suite des tests *)
let () =
  Alcotest.run "Stack Tests"
    [
      ("is_empty", [ test_case "Test is_empty" `Quick test_is_empty ]);
      ("is_in", [ test_case "Test is_in" `Quick test_is_in ]);
      ("truncate", [ test_case "Test truncate" `Quick test_truncate ]);
    ]
