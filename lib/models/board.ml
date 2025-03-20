module C = Coordinate
open State
open Parsers

type dimension = { width : int; height : int }
type t = { content : Case.t list list; dim : dimension (* TODO add Barriers *) }

(* Auxiliary functions *)

let pp_dim fmt dim = Format.fprintf fmt "Dim : %d / %d\n" dim.width dim.height

let pretty_print fmt =
  let rec pretty_print_content = function
    | [] -> return ()
    | _ as lst ->
        if lst = [] then return ()
        else
          let hds = List.map List.hd lst in
          let tls = List.map List.tl lst in
          List.iter (fun e -> Format.fprintf fmt "%a a" Case.pp e) hds;
          Format.fprintf fmt "\n";
          pretty_print_content tls
  in
  let* board = get in
  Format.fprintf fmt "Board :\n%aContent :\n" pp_dim board.dim;
  pretty_print_content board.content

let rec fold_left_m f acc lst =
  match lst with
  | [] -> return acc
  | hd :: tl ->
      let* acc_lst = f acc hd in
      fold_left_m f acc_lst tl

(* Init functions *)

let min_width = 5
let min_height = 5
let max_width = 15
let max_height = 15

let init_dimension ?(height = min_height) ?(width = min_width) () =
  {
    width = max (min width max_width) min_width;
    height = max (min height max_height) min_height;
  }

let rec transpose list =
  match list with
  | [] -> []
  | [] :: tll -> transpose tll
  | (hd :: tl) :: tll ->
      (hd :: List.map List.hd tll) :: transpose (tl :: List.map List.tl tll)

let rec change_parsing_board acc_lines acc_line line board =
  match (line, board) with
  | [], [] -> transpose (List.rev (acc_line :: acc_lines))
  | [], hd :: tl ->
      change_parsing_board (List.rev acc_line :: acc_lines) [] hd tl
  | BoardAST.Void :: tl, _ ->
      change_parsing_board acc_lines (Case.Void :: acc_line) tl board
  | BoardAST.Element :: tl, _ ->
      change_parsing_board acc_lines
        (Case.generate_random_element () :: acc_line)
        tl board
  | BoardAST.BreakableObstacle i :: tl, _ ->
      change_parsing_board acc_lines
        (Case.Obstacle (Obstacle.init_breakable i) :: acc_line)
        tl board
  | BoardAST.UnbreakableObstacle :: tl, _ ->
      change_parsing_board acc_lines
        (Case.Obstacle Obstacle.init_unbreakable :: acc_line)
        tl board

let parse_board b =
  let height = List.length b in
  if height < min_height || height > max_height then
    Result.error "Wrong number of row for board"
  else
    match b with
    | [] -> Result.error "Wrong empty board"
    | hd :: _ ->
        let width = List.length hd in
        if
          List.exists
            (fun row ->
              let w = List.length row in
              w < min_width || w > max_width || w <> width)
            b
        then Result.error "Wrong number of column for board"
        else
          Result.ok
            {
              content = change_parsing_board [] [] [] b;
              dim = init_dimension ~height ~width ();
            }

let init_default_board () =
  let dim =
    init_dimension ~height:Config.Globals.grid_size
      ~width:Config.Globals.grid_size ()
  in
  let l =
    List.init dim.width (fun _ ->
        List.init dim.height (fun i ->
            if i = dim.height / 2 then
              let n = Random.int 3 in
              if n <= 1 then Case.Obstacle (Obstacle.init_breakable 2)
              else Case.Obstacle Obstacle.init_unbreakable
            else Case.generate_random_element ()))
  in
  { content = l; dim }

let init level =
  let b = Fileparser.Parser.get_level_board level in
  let b = Result.bind b (fun board -> parse_board board) in
  match b with
  | Result.Ok b -> b
  | Result.Error s ->
      Format.fprintf Format.err_formatter "%s\n" s;
      Format.fprintf Format.err_formatter "Initialising default level...\n";
      Format.pp_print_flush Format.err_formatter ();
      init_default_board ()

(* Error results *)

let error_not_in_board = Result.error "The given coordinate is not in the board"

let error_board_struct =
  Result.error "There is an error inside the board structure"

(* Getters functions *)

let is_not_inside coord =
  let* board = get in
  return
    (coord.C.x < 0 || coord.y < 0
    || coord.C.x >= board.dim.width
    || coord.y >= board.dim.height)

let get_dimension_height d = d.height
let get_dimension_width d = d.width

let get_dimension =
  let* board = get in
  return board.dim

let get_case coord =
  let* not_inside = is_not_inside coord in
  if not_inside then return error_not_in_board
  else
    try
      let* board = get in
      let col = List.nth board.content coord.C.x in
      return (Result.ok (List.nth col coord.C.y))
    with Failure _ -> return error_board_struct

let get_cases coords =
  fold_left_m
    (fun acc coord ->
      let* res = get_case coord in
      Result.fold
        ~ok:(fun e -> return ((e, coord) :: acc))
        ~error:(fun _ -> return acc)
        res)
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

(* Setter functions *)

let set_case_on_column columns y case =
  let rec set_column c y =
    match c with
    | [] -> error_board_struct
    | hd :: tl ->
        if y = 0 then Result.ok (case :: tl)
        else
          Result.bind (set_column tl (y - 1)) (fun cs -> Result.ok (hd :: cs))
  in
  set_column columns y

let set_case coord case =
  let* not_inside = is_not_inside coord in
  if not_inside then return error_not_in_board
  else
    let rec set_row r x =
      match r with
      | [] -> error_board_struct
      | hd :: tl ->
          if x = 0 then
            Result.bind (set_case_on_column hd coord.C.y case) (fun c ->
                Result.ok (c :: tl))
          else Result.bind (set_row tl (x - 1)) (fun rs -> Result.ok (hd :: rs))
    in
    let* board = get in
    match set_row board.content coord.C.x with
    | Result.Error _ as e -> return e
    | Result.Ok content ->
        let* () = put { board with content } in
        return (Result.ok ())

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

let is_correct_move coords =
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
  let* cases = get_cases coords in
  if is_good_coords_of_move cases coords then
    return (check_cases_sequence cases)
  else return false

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

let get_possible_moves coord =
  let error_case_result = Result.error "The case selected is an invalid move" in
  let* case = get_case coord in
  match case with
  | Error _ as res -> return res
  | Ok case ->
      let t = Case.get_tile case in
      if Result.is_error t then return error_case_result
      else
        let element = Tile.get_element (Result.get_ok t) in
        let* possibles_cases = get_cases (get_neighbours_coords coord) in
        return (Result.ok (filter_move_tile element possibles_cases))

let update_square_zone f coord =
  let coords = get_neighbours_coords coord in
  let rec aux acc = function
    | [] -> return acc
    | c :: tl -> (
        let* not_inside = is_not_inside c in
        if not_inside then aux acc tl
        else
          let* res = f c in
          match res with
          | None -> aux acc tl
          | Some case -> aux ((case, c) :: acc) tl)
  in
  aux [] coords

let update_cross_zone f coord =
  let rec update_diagonal_cases condition update_x x y acc =
    (* Update diagonal zone considering the condition and the update for x *)
    let* board = get in
    let* cond = condition x in
    if cond || y >= board.dim.height then return acc
    else
      let c = C.{ x; y } in
      let* res = f c in
      match res with
      | None ->
          update_diagonal_cases condition update_x (update_x x) (y + 1) acc
      | Some case ->
          update_diagonal_cases condition update_x (update_x x) (y + 1)
            ((case, c) :: acc)
  in
  let condition_x_left x =
    let* board = get in
    return (x >= board.dim.width)
  in
  let condition_x_right x = return (x < 0) in

  let update_x_left x = x + 1 in
  let update_x_right x = x - 1 in

  let* acc =
    (* Update left diagonal *)
    if coord.C.x < coord.y then
      update_diagonal_cases condition_x_left update_x_left 0
        (coord.y - coord.C.x) []
    else
      update_diagonal_cases condition_x_left update_x_left (coord.C.x - coord.y)
        0 []
  in
  (* Update right diagonal *)
  let* board = get in
  if board.dim.width - coord.C.x - 1 < coord.y then
    update_diagonal_cases condition_x_right update_x_right (board.dim.width - 1)
      (coord.y - (board.dim.width - coord.C.x - 1))
      acc
  else
    update_diagonal_cases condition_x_right update_x_right
      (board.dim.width - coord.C.x - 1 - coord.y)
      0 acc

let update_horizontal_zone f coord =
  let rec aux x acc =
    let* board = get in
    if x >= board.dim.width then return acc
    else
      let c = C.{ x; y = coord.y } in
      let* res = f c in
      match res with
      | None -> aux (x + 1) acc
      | Some case -> aux (x + 1) ((case, c) :: acc)
  in
  aux 0 []

let update_vertical_zone f coord =
  let rec aux y acc =
    let* board = get in
    if y >= board.dim.height then return acc
    else
      let c = C.{ x = coord.C.x; y } in
      let* res = f c in
      match res with
      | None -> aux (y + 1) acc
      | Some case -> aux (y + 1) ((case, c) :: acc)
  in
  aux 0 []

let update_transform element c =
  let* case = get_case c in
  match case with
  | Result.Ok (Case.Tile t) ->
      let* _ = set_case c (Case.Tile (Tile.init element (Tile.get_boost t))) in
      return None
  | Result.Ok Case.Empty ->
      let* _ = set_case c (Case.Tile (Tile.init element None)) in
      return None
  | _ -> return None

let update_obstacle_after_hit c = function
  | Case.Obstacle o ->
      let o =
        if Obstacle.is_breakable o then Obstacle.decrease_durability o else o
      in
      if Obstacle.is_broken o then
        let* _ = set_case c Empty in
        return (Some (Case.Obstacle o))
      else
        let* _ = set_case c (Obstacle o) in
        return None
  | _ -> return None

let update_explosion _ c =
  let* case = get_case c in
  match case with
  | Result.Ok (Case.Tile tile) ->
      let* _ = set_case c Empty in
      return (Some (Case.Tile tile))
  | Result.Ok (Case.Obstacle obst) ->
      update_obstacle_after_hit c (Case.Obstacle obst)
  | _ -> return None

let update_zone f coord = function
  | Zone.Horizontal -> update_horizontal_zone f coord
  | Zone.Vertical -> update_vertical_zone f coord
  | Zone.Cross -> update_cross_zone f coord
  | Zone.Square -> update_square_zone f coord

let update_with_booster coord element = function
  | Booster.Explosion z -> update_zone (update_explosion element) coord z
  | Booster.Transform z ->
      let* _ = set_case coord (Case.Tile (Tile.init element None)) in
      update_zone (update_transform element) coord z

let update_neighbors_obstacles coord =
  let neighbours = get_strict_neighbours_coord coord in
  fold_left_m
    (fun acc e ->
      let* not_inside = is_not_inside e in
      if not_inside then return acc
      else
        let* case = get_case e in
        match case with
        | Result.Error _ -> return acc
        | Result.Ok r -> (
            let* res = update_obstacle_after_hit e r in
            match res with
            | None -> return acc
            | Some d -> return ((d, e) :: acc)))
    [] neighbours

let update_with_coord coord =
  let* case = get_case coord in
  match case with
  | Result.Ok (Tile t) -> (
      match Tile.get_boost t with
      | None ->
          let* _ = set_case coord Empty in
          let* obstacles = update_neighbors_obstacles coord in
          return ((Case.Tile t, coord) :: obstacles)
      | Some boost -> update_with_booster coord (Tile.get_element t) boost)
  | _ -> return []

let separate_tiles coords =
  let rec aux accTile accExpl accTransf = function
    | [] -> return (accTile, accExpl, accTransf)
    | c :: tl -> (
        let* case = get_case c in
        match case with
        | Result.Ok (Case.Tile t) -> (
            match Tile.get_boost t with
            | None -> aux (c :: accTile) accExpl accTransf tl
            | Some (Booster.Explosion _) ->
                aux accTile (c :: accExpl) accTransf tl
            | Some (Booster.Transform _) ->
                aux accTile accExpl (c :: accTransf) tl)
        | _ -> aux accTile accExpl accTransf tl)
  in
  aux [] [] [] coords

let update coords =
  let* tiles, expl, transf = separate_tiles coords in
  let* update_with_tiles =
    fold_left_m
      (fun acc c ->
        let* coords = update_with_coord c in
        return (coords @ acc))
      [] tiles
  in
  let* update_with_expl =
    fold_left_m
      (fun acc c ->
        let* coords = update_with_coord c in
        return (coords @ acc))
      update_with_tiles expl
  in
  fold_left_m
    (fun acc c ->
      let* coords = update_with_coord c in
      return (coords @ acc))
    update_with_expl transf

let rec try_to_fill_with c cf =
  let* case = get_case cf in
  match case with
  | Result.Ok (Tile t) ->
      let* _ = set_case c (Tile t) in
      let* () = fill_case C.{ x = cf.C.x; y = cf.y } in
      return true
  | Result.Ok Empty ->
      let* _ = set_case c (Case.generate_random_element ()) in
      let* () = fill_case { x = cf.C.x; y = cf.C.y } in
      return true
  | _ -> return false

and fill_case c =
  (* Si la case n'a pas de voisin supérieur, on la remplit directement *)
  if c.y = 0 then
    let* _ = set_case c (Case.generate_random_element ()) in
    return ()
  else
    (* On tente d'abord de remplir avec le voisin directement au-dessus *)
    let* upper_filled = try_to_fill_with c { x = c.C.x; y = c.C.y - 1 } in
    if upper_filled then return ()
    else
      (* Sinon, on essaie avec le voisin en haut à gauche *)
      let cf_left = C.{ x = c.C.x - 1; y = c.C.y - 1 } in
      let* left_inside = is_not_inside cf_left >>= fun b -> return (not b) in
      let* left_filled = try_to_fill_with c cf_left in
      if left_inside && left_filled then return ()
      else
        (* Sinon, on essaie avec le voisin en haut à droite *)
        let cf_right = C.{ x = c.C.x + 1; y = c.C.y - 1 } in
        let* right_inside =
          is_not_inside cf_right >>= fun b -> return (not b)
        in
        let* right_filled = try_to_fill_with c cf_right in
        if right_inside && right_filled then return ()
        else
          (* Si aucune tentative n'a fonctionné, on remplit avec un élément aléatoire *)
          let* _ = set_case c (Case.generate_random_element ()) in
          return ()

let contain_empty_upside c =
  if c.C.y = 0 then return false
  else
    let* case = get_case (Coordinate.init c.C.x (c.C.y - 1)) in
    match case with Result.Ok c -> return (c = Empty) | _ -> return false

let fill_by_step clst =
  let rec aux accM lst =
    let* acc = accM in
    match lst with
    | [] -> return (List.rev acc)
    | hd :: tl -> (
        let* contain = contain_empty_upside hd in
        if contain then aux (return (hd :: acc)) tl
        else
          let* case = get_case hd in
          match case with
          | Result.Ok c ->
              if Case.is_empty c then
                let* () = fill_case hd in
                aux (return acc) tl
              else aux (return acc) tl
          | _ -> aux (return acc) tl)
  in
  aux (return []) clst

let add_booster e boost =
  let case = Case.Tile (Tile.init e (Some boost)) in
  let rec update_first_element_tile x y =
    let* b = get in
    if x >= b.dim.width then update_first_element_tile 0 (y + 1)
    else if y >= b.dim.height then
      let* _ = set_case C.{ x = 0; y = 0 } case in
      return ()
    else
      let* case = get_case C.{ x; y } in
      match case with
      | Result.Ok (Tile t)
        when Tile.get_element t = e && Tile.get_boost t = None ->
          let* _ = set_case C.{ x; y } (Tile t) in
          return ()
      | _ -> update_first_element_tile (x + 1) y
  in
  update_first_element_tile 0 0
