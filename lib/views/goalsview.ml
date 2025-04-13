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

  let draw_goal_texture gv texture_opt nb place =
    Option.iter
      (fun texture ->
        draw_texture_ex texture
          (Vector2.create (float gv.pos_x) (float (gv.pos_y + (28 * place))))
          0.0 gv.scale Color.white)
      texture_opt;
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
          let texture_opt =
            match e with
            | Element.Leaf -> Textures.find textures Textures.leaf
            | Element.Light -> Textures.find textures Textures.light
            | Element.Water -> Textures.find textures Textures.water
            | Element.Fire -> Textures.find textures Textures.fire
            | Element.Dark -> Textures.find textures Textures.dark
            | _ -> failwith "Can display neutral element"
          in
          draw_goal_texture gv texture_opt nb acc;
          acc + 1)
        1
        (Goals.get_element_goals goals)
    in
    let c =
      Option.fold
        ~some:(fun nb ->
          let texture_opt = Textures.find textures Textures.obstacle in
          draw_goal_texture gv texture_opt nb c;
          c + 1)
        ~none:c
        (Goals.get_destructible_goal goals)
    in
    let c =
      Option.fold
        ~some:(fun nb ->
          let texture_opt = Textures.find textures Textures.basic_enemy in
          draw_goal_texture gv texture_opt nb c;
          c + 1)
        ~none:c
        (Goals.get_basic_enemy_goal goals)
    in
    Option.fold
      ~some:(fun nb ->
        let texture_opt = Textures.find textures Textures.boss_enemy in
        draw_goal_texture gv texture_opt nb c)
      ~none:()
      (Goals.get_boss_enemy_goal goals)
end
