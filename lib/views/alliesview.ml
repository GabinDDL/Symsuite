open Models.Element
open Raylib

type t = { pos_x : int; pos_y : int; scale : int }

(* Init functions *)

let init pos_x pos_y scale = { pos_x; pos_y; scale }

(* Getter functions *)

let get_pos_x v = v.pos_x
let get_pos_y v = v.pos_y
let get_scale v = v.scale

(* Alliesview functions *)

let draw_ally ally_ingame x_pos y_pos scale =
  let profile = Models.Ally.get_profile ally_ingame in
  draw_text
    (Format.asprintf "name: %s \ntype: %a\nCounter: %d"
       (Models.Ally.get_name profile)
       pp_element
       (Models.Ally.get_element profile)
       (Models.Ally.get_use_counter ally_ingame))
    x_pos y_pos scale Color.white

let draw (av : t) allies _ =
  let rec aux allies pos_x pos_y =
    match allies with
    | [] -> ()
    | a :: b ->
        draw_ally a pos_x pos_y av.scale;
        aux b (pos_x + 120) pos_y
  in
  aux allies av.pos_x av.pos_y
