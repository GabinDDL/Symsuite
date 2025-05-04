type 'a t = 'a list * 'a list

let from_list l = ([], l)
let has_right = function _, [] -> false | _ -> true
let has_left = function [], _ -> false | _ -> true

let mv_left = function
  | [], _ -> failwith "Already right"
  | a :: p, l -> (p, a :: l)

let mv_right = function
  | _, [] -> failwith "Already left"
  | p, a :: l -> (a :: p, l)

let rec assoc_find_left l s =
  match l with
  | [], _ -> None
  | (k, e) :: _, _ -> if k = s then Some e else assoc_find_left (mv_left l) s

let rec assoc_find_right l s =
  match l with
  | _, [] -> None
  | _, (k, e) :: _ -> if k = s then Some e else assoc_find_right (mv_right l) s

let assoc_find l s =
  match assoc_find_right l s with
  | Some e -> Some e
  | None -> assoc_find_left l s

let rec assoc_iter_left f l =
  match l with
  | [], _ -> ()
  | (_, e) :: _, _ ->
      f e;
      assoc_iter_left f (mv_left l)

let rec assoc_iter_right f l =
  match l with
  | _, [] -> ()
  | _, (_, e) :: _ ->
      f e;
      assoc_iter_right f (mv_right l)

let assoc_iter f l =
  assoc_iter_left f l;
  assoc_iter_right f l
