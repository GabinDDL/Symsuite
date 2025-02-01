type durability = { max_durability : int; act_durability : int }

(* To string *)

let to_string_durability = function
  | { max_durability; act_durability } ->
      Printf.sprintf "%d/%d" max_durability act_durability

(* Pretty printer *)

let pp_durability fmt dura = Format.fprintf fmt "%s" (to_string_durability dura)

(* Durability functions *)

let init_durability max_dura act_dura =
  let max_dura = max max_dura 1 in
  let act_dura = max 0 act_dura in
  let act_dura = min max_dura act_dura in
  { max_durability = max_dura; act_durability = act_dura }

let decrease_durability durability =
  {
    max_durability = durability.max_durability;
    act_durability = max 0 (durability.act_durability - 1);
  }

let increase_durability durability =
  {
    max_durability = durability.max_durability;
    act_durability =
      min durability.max_durability (durability.act_durability + 1);
  }

let is_depleted dura = dura.act_durability = 0
let get_max_durability dura = dura.max_durability
let get_act_durability dura = dura.act_durability
