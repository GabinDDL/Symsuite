open Case
open Coordinate
open Obstacle
open Durability

type dimension = { width : int; height : int }

let min_width = 5
let min_height = 5
let max_width = 30
let max_height = 30

let init_dimension w h =
  {
    width = max (min w max_width) min_width;
    height = max (min h max_height) min_height;
  }

type board = {
  contents : case list list;
  dim : dimension;
  barriers : ((coordinate * coordinate) * obstacle) list;
}

let init_board _ dim =
  let rec aux i acc =
    if i = 0 then acc
    else if i = dim.height / 2 then
      List.init dim.width (fun _ ->
          let n = Random.int 3 in
          if n <= 1 then Obstacle (Breakable (init_durability 2)) else Obstacle Unbreakable)
      :: acc
    else
      aux (i - 1)
        (List.init dim.width (fun _ -> generate_random_element_case ()) :: acc)
  in
  { contents = aux dim.height []; dim; barriers = [] }

let is_not_in_board b coord =
  coord.x < 0 || coord.y < 0 || coord.x >= b.dim.width
  || coord.x >= b.dim.height

let get_case_of_board b coord =
  if is_not_in_board b coord then
    Result.error "The given coordinates are not in the board"
  else
    let error_result =
      Result.error "Incorrect board according to the dimension"
    in
    let rec aux_x i = function
      | [] -> error_result
      | hd :: tl -> if i = 0 then Result.ok hd else aux_x (i - 1) tl
    and aux_y i = function
      | [] -> error_result
      | hd :: tl -> if i = 0 then aux_x coord.x hd else aux_y (i - 1) tl
    in
    aux_y coord.y b.contents

let get_cases_of_board b coords =
  List.fold_left
    (fun acc coord ->
      let c_res = get_case_of_board b coord in
      if Result.is_error c_res then acc
      else
        let c = Result.get_ok c_res in
        (c, coord) :: acc)
    [] coords

let is_neighbors_coord coord1 coord2 =
  abs (coord2.y - coord1.y) <= 1 && abs (coord2.x - coord1.x) <= 1

let get_neighbours_coords coord =
  [
    { x = coord.x - 1; y = coord.y - 1 };
    { x = coord.x; y = coord.y - 1 };
    { x = coord.x + 1; y = coord.y - 1 };
    { x = coord.x - 1; y = coord.y };
    { x = coord.x + 1; y = coord.y };
    { x = coord.x - 1; y = coord.y + 1 };
    { x = coord.x; y = coord.y + 1 };
    { x = coord.x + 1; y = coord.y + 1 };
  ]

let has_no_duplicates lst =
  let rec aux seen = function
    | [] -> true
    | hd :: tl -> if List.mem hd seen then false else aux (hd :: seen) tl
  in
  aux [] lst

let is_correct_move b coords =
  let cases = get_cases_of_board b coords in
  if List.length cases <> List.length coords || not (has_no_duplicates coords)
  then false
  else
    let rec aux = function
      | [] -> true
      | (hd_case, _) :: [] -> is_tile hd_case
      | (hd_case, hd_coord) :: (tl1_case, tl1_coord) :: tl2 ->
          if
            (not (is_tile tl1_case))
            || (not (is_tile hd_case))
            || not (is_neighbors_coord hd_coord tl1_coord)
          then false
          else
            let element1 = (Result.get_ok (get_tile hd_case)).element in
            let element2 = (Result.get_ok (get_tile tl1_case)).element in
            element1 = element2 && aux ((tl1_case, tl1_coord) :: tl2)
    in
    aux cases

let get_possible_moves b coord =
  if is_not_in_board b coord then
    Result.error "Then given coordinates are not in the board"
  else
    let error_case_result =
      Result.error "The case selected is an invalid move"
    in
    match get_case_of_board b coord with
    | Error _ as res -> res
    | Ok case ->
        let t = get_tile case in
        if Result.is_error t then error_case_result
        else
          let element = (Result.get_ok t).element in
          let possibles_cases =
            get_cases_of_board b (get_neighbours_coords coord)
          in
          Result.ok
            (List.filter_map
               (fun (case, coord) ->
                 let c = get_tile case in
                 if Result.is_error c then None
                 else
                   let e = (Result.get_ok c).element in
                   if element <> e then None else Some coord)
               possibles_cases)

let update_board _ _ = failwith "TODO"
let add_cases _ _ = failwith "TODO"
