open Alcotest
open Utils.Util_stack
open Symsuite.Models

(* Test of `is_empty` *)
let test_is_empty () =
  Alcotest.(check bool)
    "Stack.is_empty" true
    (Stack.is_empty example_empty_stack);
  Alcotest.(check bool)
    "Stack.is_empty" false
    (Stack.is_empty example_coord_stack)

(* Test of `is_in` *)
let test_is_in () =
  Alcotest.(check bool)
    "Stack.is_in" true
    (Stack.is_in Coordinate.{ x = 1; y = 2 } example_coord_stack);
  Alcotest.(check bool)
    "Stack.is_in" false
    (Stack.is_in Coordinate.{ x = 27; y = 2 } example_coord_stack)

(* Test of `truncate` *)
let test_truncate () =
  Alcotest.(check (of_pp (Stack.pp Coordinate.pp)))
    "Stack.truncate" Stack.empty
    (Stack.truncate Coordinate.{ x = 1; y = 2 } example_coord_stack);
  Alcotest.(check (of_pp (Stack.pp Coordinate.pp)))
    "Stack.truncate" example_coord_stack
    (Stack.truncate Coordinate.{ x = 1; y = 22 } example_coord_stack);
  Alcotest.(check (of_pp (Stack.pp Coordinate.pp)))
    "Stack.truncate"
    (snd (Stack.pop (snd (Stack.pop example_coord_stack))))
    (Stack.truncate Coordinate.{ x = 2; y = 1 } example_coord_stack)

(* Tests cases *)
let () =
  Alcotest.run "Stack Tests"
    [
      ("is_empty", [ test_case "Test is_empty" `Quick test_is_empty ]);
      ("is_in", [ test_case "Test is_in" `Quick test_is_in ]);
      ("truncate", [ test_case "Test truncate" `Quick test_truncate ]);
    ]
