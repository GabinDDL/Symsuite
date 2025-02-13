open Case
open Coordinate
open Obstacle
open Durability
open Booster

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
  contents : case array array;
  dim : dimension;
  barriers : ((coordinate * coordinate) * obstacle) list;
}

let init_board _ dim =
  let a =
    Array.init dim.height (fun i ->
        if i = dim.height / 2 then
          Array.init dim.width (fun _ ->
              let n = Random.int 3 in
              if n <= 1 then Obstacle (Breakable (init_durability 2 2))
              else Obstacle Unbreakable)
        else Array.init dim.width (fun _ -> generate_random_element_case ()))
  in
  { contents = a; dim; barriers = [] }

let is_not_in_board b coord =
  coord.x < 0 || coord.y < 0 || coord.x >= b.dim.width
  || coord.y >= b.dim.height

let get_barriers b = b.barriers

let get_case_of_board b coord =
  if is_not_in_board b coord then
    Result.error "The given coordinates are not in the board"
  else Result.ok b.contents.(coord.y).(coord.x)

let get_cases_of_board b coords =
  List.fold_left
    (fun acc coord ->
      Result.fold
        ~ok:(fun e -> (e, coord) :: acc)
        ~error:(fun _ -> acc)
        (get_case_of_board b coord))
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

let get_strict_neighbours_coord coord =
  [
    { coord with x = coord.x - 1 };
    { coord with x = coord.x + 1 };
    { coord with y = coord.y - 1 };
    { coord with y = coord.y + 1 };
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

let update_square_zone f b coord =
  let coords = get_neighbours_coords coord in
  let rec aux acc = function
    | [] -> acc
    | c :: tl -> (
        if is_not_in_board b c then aux acc tl
        else
          match f b c with
          | None -> aux acc tl
          | Some case -> aux ((case, c) :: acc) tl)
  in
  aux [] coords

let update_cross_zone f b coord =
  let rec aux_left x y acc =
    if x >= b.dim.width || y >= b.dim.height then acc
    else
      let c = { x; y = coord.y } in
      match f b c with
      | None -> aux_left (x + 1) (y + 1) acc
      | Some case -> aux_left (x + 1) (y + 1) ((case, c) :: acc)
  in
  let rec aux_right x y acc =
    if x < 0 || y >= b.dim.height then acc
    else
      let c = { x; y = coord.y } in
      match f b c with
      | None -> aux_right (x - 1) (y + 1) acc
      | Some case -> aux_right (x - 1) (y + 1) ((case, c) :: acc)
  in
  let acc =
    if coord.x < coord.y then aux_left 0 (coord.y - coord.x) []
    else aux_left (coord.x - coord.y) 0 []
  in
  if b.dim.width - coord.x - 1 < coord.y then
    aux_right (b.dim.width - 1) (coord.y - (b.dim.width - coord.x - 1)) acc
  else aux_right (b.dim.width - 1 - coord.y) 0 acc

let update_horizontal_zone f b coord =
  let rec aux x acc =
    if x >= b.dim.width then acc
    else
      let c = { x; y = coord.y } in
      match f b c with
      | None -> aux (x + 1) acc
      | Some case -> aux (x + 1) ((case, c) :: acc)
  in
  aux 0 []

let update_vertical_zone f b coord =
  let rec aux y acc =
    if y >= b.dim.height then acc
    else
      let c = { x = coord.x; y } in
      match f b c with
      | None -> aux (y + 1) acc
      | Some case -> aux (y + 1) ((case, c) :: acc)
  in
  aux 0 []

let update_transform e b c =
  match b.contents.(c.y).(c.x) with
  | Tile t ->
      b.contents.(c.y).(c.x) <- Tile { t with element = e };
      None
  | _ -> None

let update_obstacle_after_hit b c = function
  | Obstacle o ->
      Format.printf "Test2\n";
      Format.print_flush ();
      let o = if is_breakable o then decrease_obstacle_durability o else o in
      if is_broken o then (
        b.contents.(c.y).(c.x) <- Empty;
        Some (Obstacle o))
      else (
        b.contents.(c.y).(c.x) <- Obstacle o;
        None)
  | _ -> None

let update_explosion b c =
  match b.contents.(c.y).(c.x) with
  | Tile _ as case ->
      b.contents.(c.y).(c.x) <- Empty;
      Some case
  | Obstacle _ as case -> update_obstacle_after_hit b c case
  | _ -> None

let update_zone f b coord = function
  | Horizontal -> update_horizontal_zone f b coord
  | Vertical -> update_vertical_zone f b coord
  | Cross -> update_cross_zone f b coord
  | Square -> update_square_zone f b coord

let update_board_with_booster b coord = function
  | Explosion z -> update_zone update_explosion b coord z
  | Transform (z, e) -> update_zone (update_transform e) b coord z

let update_board_with_coord b coord =
  match b.contents.(coord.y).(coord.x) with
  | Tile { element = _; boost = None } as t ->
      b.contents.(coord.y).(coord.x) <- Empty;
      let neighbours = get_strict_neighbours_coord coord in
      let obstacles =
        List.fold_left
          (fun acc e ->
            if is_not_in_board b e then acc
            else
              match
                update_obstacle_after_hit b e b.contents.(e.y).(e.x)
              with
              | None -> acc
              | Some d -> (d, e) :: acc)
          [] neighbours
      in
      (t, coord) :: obstacles
  | Tile { element = _; boost = Some boost } ->
      update_board_with_booster b coord boost
  | _ -> []

let update_board b coords =
  Format.printf "Test\n";
  Format.print_flush ();
  (b, List.fold_left (fun acc c -> update_board_with_coord b c @ acc) [] coords)

let rec fill_up_board b c =
  if c.y = 0 then b.contents.(c.y).(c.x) <- generate_random_element_case ()
  else
    let try_to_fill_with cf =
      match b.contents.(cf.y).(cf.x) with
      | Tile _ as t ->
          b.contents.(c.y).(c.x) <- t;
          fill_up_board b { x = cf.x; y = cf.y };
          true
      | Empty ->
          b.contents.(c.y).(c.x) <- generate_random_element_case ();
          fill_up_board b { x = cf.x; y = cf.y };
          true
      | _ -> false
    in
    if not (try_to_fill_with { x = c.x; y = c.y - 1 }) then
      let cf = { x = c.x - 1; y = c.y - 1 } in
      if (not (is_not_in_board b cf)) && not (try_to_fill_with cf) then
        let cf = { x = c.x + 1; y = c.y - 1 } in
        if (not (is_not_in_board b cf)) && not (try_to_fill_with cf) then
          b.contents.(c.y).(c.x) <- generate_random_element_case ()

let fill_board_by_step b clst =
  let rec visit_coords c = function
    | [] -> (b, [])
    | hd :: tl as clst ->
        if hd.y = c.y then (
          fill_up_board b c;
          visit_coords c tl)
        else (b, clst)
  in
  match clst with [] -> (b, []) | hd :: tl -> visit_coords hd tl

let add_booster b e boost =
  let case = Tile { element = e; boost = Some boost } in
  let rec aux x y =
    if x >= b.dim.width then aux 0 (y + 1)
    else if y >= b.dim.height then (
      b.contents.(y).(x) <- case;
      b)
    else
      match b.contents.(x).(y) with
      | Tile { element = et; boost = None } when et = e ->
          b.contents.(y).(x) <- case;
          b
      | _ -> aux (x + 1) y
  in
  aux 0 0

let pp_dim fmt dim = Format.fprintf fmt "Dim : %d / %d\n" dim.width dim.height

let pp_board fmt b =
  (* TODO barriers *)
  let pp_line fmt a =
    Array.iter (fun e -> Format.fprintf fmt "%a " pp_case e) a
  in
  Format.fprintf fmt "Board :\n%aContents :\n" pp_dim b.dim;
  Array.iter (fun e -> Format.fprintf fmt "%a\n" pp_line e) b.contents

let get_dimension board = board.dim
