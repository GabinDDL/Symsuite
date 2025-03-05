module C = Coordinate

type dimension = { width : int; height : int }

type t = {
  contents : Case.t array array;
  dim : dimension;
  barriers : ((C.t * C.t) * Obstacle.t) list;
}

(* Pretty printers *)

let pp_dim fmt dim = Format.fprintf fmt "Dim : %d / %d\n" dim.width dim.height

let pretty_print fmt b =
  (* TODO barriers *)
  let pp_line fmt a =
    Array.iter (fun e -> Format.fprintf fmt "%a " Case.pp e) a
  in
  Format.fprintf fmt "Board :\n%aContents :\n" pp_dim b.dim;
  Array.iter (fun e -> Format.fprintf fmt "%a\n" pp_line e) b.contents

(* Init functions *)

let min_width = 5
let min_height = 5
let max_width = 30
let max_height = 30

let init_dimension ?(height = min_height) ?(width = min_width) () =
  {
    width = max (min width max_width) min_width;
    height = max (min height max_height) min_height;
  }

let init _ dim =
  (* TODO Parser for level *)
  let a =
    Array.init dim.height (fun i ->
        if i = dim.height / 2 then
          Array.init dim.width (fun _ ->
              let n = Random.int 3 in
              if n <= 1 then Case.Obstacle (Obstacle.init_breakable 2)
              else Case.Obstacle Obstacle.init_unbreakable)
        else Array.init dim.width (fun _ -> Case.generate_random_element ()))
  in
  { contents = a; dim; barriers = [] }

(* Getters functions *)

let is_not_inside b coord =
  coord.C.x < 0 || coord.y < 0 || coord.C.x >= b.dim.width
  || coord.y >= b.dim.height

let get_dimension_height d = d.height
let get_dimension_width d = d.width
let get_dimension board = board.dim
let get_barriers b = b.barriers

let get_case b coord =
  if is_not_inside b coord then
    Result.error "The given coordinates are not in the board"
  else Result.ok b.contents.(coord.C.y).(coord.C.x)

let get_cases b coords =
  List.fold_left
    (fun acc coord ->
      Result.fold
        ~ok:(fun e -> (e, coord) :: acc)
        ~error:(fun _ -> acc)
        (get_case b coord))
    [] coords

let get_neighbours_coords coord =
  let open Coordinate in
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
  let open Coordinate in
  [
    { coord with x = coord.x - 1 };
    { coord with x = coord.x + 1 };
    { coord with y = coord.y - 1 };
    { coord with y = coord.y + 1 };
  ]

(* Board functions *)

let is_neighbors_coord coord1 coord2 =
  abs (coord2.C.y - coord1.C.y) <= 1 && abs (coord2.C.x - coord1.C.x) <= 1

let has_no_duplicates lst =
  let rec aux seen = function
    | [] -> true
    | hd :: tl -> if List.mem hd seen then false else aux (hd :: seen) tl
  in
  aux [] lst

let is_good_coords_of_move cases coords =
  not (List.length cases <> List.length coords || not (has_no_duplicates coords))

let is_correct_move b coords =
  let rec check_cases_sequence = function
    | [] -> true
    | (hd_case, _) :: [] ->
        Case.is_tile hd_case (* If there is juste a case, check if its a tile *)
    | (hd1_case, hd1_coord) :: (hd2_case, hd2_coord) :: tl2 ->
        if
          (* Check if there are tiles *)
          (not (Case.is_tile hd2_case))
          || (not (Case.is_tile hd1_case))
          (* Check there are neighbors *)
          || not (is_neighbors_coord hd1_coord hd2_coord)
        then false
        else
          (* Get tiles *)
          let element1 =
            Tile.get_element (Result.get_ok (Case.get_tile hd1_case))
          in
          let element2 =
            Tile.get_element (Result.get_ok (Case.get_tile hd2_case))
          in
          (* Check if they have the same element *)
          element1 = element2
          (* Continue to check the sequence *)
          && check_cases_sequence ((hd2_case, hd2_coord) :: tl2)
  in
  let cases = get_cases b coords in
  if is_good_coords_of_move cases coords then check_cases_sequence cases
  else false

let filter_move_tile element possibles_cases =
  (* Return list of cases that fit for the move *)
  List.filter_map
    (fun (case, coord) ->
      let c = Case.get_tile case in
      if Result.is_error c then None
      else
        let e = Tile.get_element (Result.get_ok c) in
        if element <> e then None else Some coord)
    possibles_cases

let get_possible_moves b coord =
  let error_case_result = Result.error "The case selected is an invalid move" in
  match get_case b coord with
  | Error _ as res -> res
  | Ok case ->
      let t = Case.get_tile case in
      if Result.is_error t then error_case_result
      else
        let element = Tile.get_element (Result.get_ok t) in
        let possibles_cases = get_cases b (get_neighbours_coords coord) in
        Result.ok (filter_move_tile element possibles_cases)

let update_square_zone f b coord =
  let coords = get_neighbours_coords coord in
  let rec aux acc = function
    | [] -> acc
    | c :: tl -> (
        if is_not_inside b c then aux acc tl
        else
          match f b c with
          | None -> aux acc tl
          | Some case -> aux ((case, c) :: acc) tl)
  in
  aux [] coords

let update_cross_zone f b coord =
  let rec update_diagonal_cases condition update_x x y acc =
    (* Update diagonal zone considering the condition and the update for x *)
    if condition b x || y >= b.dim.height then acc
    else
      let c = C.{ x; y } in
      match f b c with
      | None ->
          update_diagonal_cases condition update_x (update_x x) (y + 1) acc
      | Some case ->
          update_diagonal_cases condition update_x (update_x x) (y + 1)
            ((case, c) :: acc)
  in
  let condition_x_left b x = x >= b.dim.width in
  let condition_x_right _ x = x < 0 in

  let update_x_left x = x + 1 in
  let update_x_right x = x - 1 in

  let acc =
    (* Update left diagonal *)
    if coord.C.x < coord.y then
      update_diagonal_cases condition_x_left update_x_left 0
        (coord.y - coord.C.x) []
    else
      update_diagonal_cases condition_x_left update_x_left (coord.C.x - coord.y)
        0 []
  in
  (* Update right diagonal *)
  if b.dim.width - coord.C.x - 1 < coord.y then
    update_diagonal_cases condition_x_right update_x_right (b.dim.width - 1)
      (coord.y - (b.dim.width - coord.C.x - 1))
      acc
  else
    update_diagonal_cases condition_x_right update_x_right
      (b.dim.width - coord.C.x - 1 - coord.y)
      0 acc

let update_horizontal_zone f b coord =
  let rec aux x acc =
    if x >= b.dim.width then acc
    else
      let c = C.{ x; y = coord.y } in
      match f b c with
      | None -> aux (x + 1) acc
      | Some case -> aux (x + 1) ((case, c) :: acc)
  in
  aux 0 []

let update_vertical_zone f b coord =
  let rec aux y acc =
    if y >= b.dim.height then acc
    else
      let c = C.{ x = coord.C.x; y } in
      match f b c with
      | None -> aux (y + 1) acc
      | Some case -> aux (y + 1) ((case, c) :: acc)
  in
  aux 0 []

let update_transform element b c =
  match b.contents.(c.C.y).(c.C.x) with
  | Case.Tile t ->
      b.contents.(c.C.y).(c.C.x) <-
        Case.Tile (Tile.init element (Tile.get_boost t));
      None
  | Case.Empty ->
      b.contents.(c.C.y).(c.C.x) <- Case.Tile (Tile.init element None);
      None
  | _ -> None

let update_obstacle_after_hit b c = function
  | Case.Obstacle o ->
      let o =
        if Obstacle.is_breakable o then Obstacle.decrease_durability o else o
      in
      if Obstacle.is_broken o then (
        b.contents.(c.C.y).(c.C.x) <- Empty;
        Some (Case.Obstacle o))
      else (
        b.contents.(c.C.y).(c.C.x) <- Obstacle o;
        None)
  | _ -> None

let update_explosion _ b c =
  match b.contents.(c.C.y).(c.C.x) with
  | Case.Tile _ as case ->
      b.contents.(c.C.y).(c.C.x) <- Empty;
      Some case
  | Case.Obstacle _ as case -> update_obstacle_after_hit b c case
  | _ -> None

let update_zone f b coord = function
  | Zone.Horizontal -> update_horizontal_zone f b coord
  | Zone.Vertical -> update_vertical_zone f b coord
  | Zone.Cross -> update_cross_zone f b coord
  | Zone.Square -> update_square_zone f b coord

let update_with_booster b coord element = function
  | Booster.Explosion z -> update_zone (update_explosion element) b coord z
  | Booster.Transform z ->
      b.contents.(coord.C.y).(coord.C.x) <- Tile (Tile.init element None);
      update_zone (update_transform element) b coord z

let update_neighbors_obstacles b coord =
  let neighbours = get_strict_neighbours_coord coord in
  List.fold_left
    (fun acc e ->
      if is_not_inside b e then acc
      else
        match update_obstacle_after_hit b e b.contents.(e.C.y).(e.C.x) with
        | None -> acc
        | Some d -> (d, e) :: acc)
    [] neighbours

let update_with_coord b coord =
  match b.contents.(coord.C.y).(coord.C.x) with
  | Tile t' as t -> (
      match Tile.get_boost t' with
      | None ->
          b.contents.(coord.C.y).(coord.C.x) <- Empty;
          let obstacles = update_neighbors_obstacles b coord in
          (t, coord) :: obstacles
      | Some boost -> update_with_booster b coord (Tile.get_element t') boost)
  | _ -> []

let separate_tiles b coords =
  let rec aux accTile accExpl accTransf = function
    | [] -> (accTile, accExpl, accTransf)
    | c :: tl -> (
        match b.contents.(c.C.y).(c.C.x) with
        | Tile t -> (
            match Tile.get_boost t with
            | None -> aux (c :: accTile) accExpl accTransf tl
            | Some (Booster.Explosion _) ->
                aux accTile (c :: accExpl) accTransf tl
            | Some (Booster.Transform _) ->
                aux accTile accExpl (c :: accTransf) tl)
        | _ -> aux accTile accExpl accTransf tl)
  in
  aux [] [] [] coords

let update b coords =
  let tiles, expl, transf = separate_tiles b coords in
  let update_with_tiles =
    List.fold_left (fun acc c -> update_with_coord b c @ acc) [] tiles
  in
  let update_with_expl =
    List.fold_left
      (fun acc c -> update_with_coord b c @ acc)
      update_with_tiles expl
  in
  ( b,
    List.fold_left
      (fun acc c -> update_with_coord b c @ acc)
      update_with_expl transf )

let rec try_to_fill_with b c cf =
  match b.contents.(cf.C.y).(cf.C.x) with
  | Tile _ as t ->
      b.contents.(c.C.y).(c.C.x) <- t;
      fill_case b C.{ x = cf.C.x; y = cf.y };
      true
  | Empty ->
      b.contents.(c.C.y).(c.C.x) <- Case.generate_random_element ();
      fill_case b { x = cf.C.x; y = cf.C.y };
      true
  | _ -> false

and fill_case b c =
  (* If the case has no upper neighbor *)
  if c.y = 0 then b.contents.(c.C.y).(c.C.x) <- Case.generate_random_element ()
    (* If it's impossible to fill with the upper neighbor *)
  else if not (try_to_fill_with b c { x = c.C.x; y = c.C.y - 1 }) then
    let cf = C.{ x = c.C.x - 1; y = c.C.y - 1 } in
    (* If it's impossible to fill with the upper left neighbor *)
    if is_not_inside b cf || not (try_to_fill_with b c cf) then
      let cf = C.{ x = c.C.x + 1; y = c.C.y - 1 } in
      (* If it's impossible to fill with the upper right neighbor *)
      if is_not_inside b cf || not (try_to_fill_with b c cf) then
        b.contents.(c.C.y).(c.C.x) <- Case.generate_random_element ()

let contain_empty_upside b c =
  if c.C.y = 0 then false else b.contents.(c.C.y - 1).(c.C.x) = Empty

let fill_by_step b clst =
  let rec aux acc = function
    | [] -> (b, List.rev acc)
    | hd :: tl ->
        if contain_empty_upside b hd then aux (hd :: acc) tl
        else (
          if Case.is_empty b.contents.(hd.C.y).(hd.C.x) then fill_case b hd;
          aux acc tl)
  in
  aux [] clst

let add_booster b e boost =
  let case = Case.Tile (Tile.init e (Some boost)) in
  let rec update_first_element_tile x y =
    if x >= b.dim.width then update_first_element_tile 0 (y + 1)
    else if y >= b.dim.height then (
      b.contents.(0).(0) <- case;
      b)
    else
      match b.contents.(y).(x) with
      | Tile t when Tile.get_element t = e && Tile.get_boost t = None ->
          b.contents.(y).(x) <- case;
          b
      | _ -> update_first_element_tile (x + 1) y
  in
  update_first_element_tile 0 0
