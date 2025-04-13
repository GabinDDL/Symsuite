open Raylib
open Models

module type S = sig
  include View.View
end

module Goalsview :
  S
    with type init_params = int * int * float
    with type draw_params = Goals.t * Textures.t = struct
  type t = { pos_x : int; pos_y : int; scale : float }
  type init_params = int * int * float
  type draw_params = Goals.t * Textures.t

  (* Goalsview functions *)

  let init (pos_x, pos_y, scale) = { pos_x; pos_y; scale }

  let draw_goal_texture gv texture nb place =
    draw_texture_ex texture
      (Vector2.create (float gv.pos_x) (float (gv.pos_y + (28 * place))))
      0.0 gv.scale Color.white;
    draw_text
      (Format.asprintf ": %d" nb)
      (gv.pos_x + 30)
      (gv.pos_y + (28 * place) + 5)
      20 Color.black

  let draw (gv : t) (goals, textures) =
    draw_text "Goals" gv.pos_x gv.pos_y 20 Color.black;
    let c =
      List.fold_left
        (fun acc (e, nb) ->
          let texture =
            match e with
            | Element.Leaf -> textures.(0)
            | Element.Light -> textures.(1)
            | Element.Water -> textures.(2)
            | Element.Fire -> textures.(3)
            | Element.Dark -> textures.(4)
            | _ -> failwith "Can display neutral element"
          in
          draw_goal_texture gv texture nb acc;
          acc + 1)
        1
        (Goals.get_element_goals goals)
    in
    let c =
      Option.fold
        ~some:(fun nb ->
          let texture = textures.(8) in
          draw_goal_texture gv texture nb c;
          c + 1)
        ~none:c
        (Goals.get_destructible_goal goals)
    in
    let c =
      Option.fold
        ~some:(fun nb ->
          let texture = textures.(9) in
          draw_goal_texture gv texture nb c;
          c + 1)
        ~none:c
        (Goals.get_basic_enemy_goal goals)
    in
    Option.fold
      ~some:(fun nb ->
        let texture = textures.(10) in
        draw_goal_texture gv texture nb c)
      ~none:()
      (Goals.get_boss_enemy_goal goals)
end
