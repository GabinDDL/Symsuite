open Raylib

module type S = sig
  type action =
    | Upgrade_A0
    | Upgrade_A1
    | Upgrade_A2
    | Upgrade_A3
    | Upgrade_A4
    | Menu
    | None

  include View.ControllerView with type action := action
end

module Alliesmanagementview :
  S
    with type init_params = Models.Player.t
    with type draw_params = Models.Player.t * string * Texture.t array = struct
  type action =
    | Upgrade_A0
    | Upgrade_A1
    | Upgrade_A2
    | Upgrade_A3
    | Upgrade_A4
    | Menu
    | None

  type t = {
    buttons : action Button.t list;
    upgrade_buttons : action Button.t list;
  }

  type init_params = Models.Player.t
  type draw_params = Models.Player.t * string * Texture.t array

  let init _ =
    let b_menu = Button.init 0 0 80 50 "MENU" Menu in
    let b_upg0 = Button.init 25 380 50 50 "UP" Upgrade_A0 in
    let b_upg1 = Button.init 125 380 50 50 "UP" Upgrade_A1 in
    let b_upg2 = Button.init 225 380 50 50 "UP" Upgrade_A2 in
    let b_upg3 = Button.init 325 380 50 50 "UP" Upgrade_A3 in
    let b_upg4 = Button.init 425 380 50 50 "UP" Upgrade_A4 in

    let buttons = [ b_menu ] in
    let upgrade_buttons = [ b_upg0; b_upg1; b_upg2; b_upg3; b_upg4 ] in
    { buttons; upgrade_buttons }

  let draw_background (_ : t) textures =
    let texture = textures.(0) in
    draw_texture_ex texture (Vector2.create 0. 0.) 0. 1. Color.white

  let draw_ally player profile x_pos y_pos idx scale textures =
    let element = Models.Ally.get_element profile in
    let texture =
      match element with
      | Leaf -> textures.(1)
      | Light -> textures.(2)
      | Water -> textures.(3)
      | Fire -> textures.(4)
      | Dark -> textures.(5)
      | _ -> failwith "Don't have neutral textures"
    in
    draw_texture_ex texture
      (Vector2.create (float x_pos) (float y_pos))
      0.
      (float scale /. 13.5)
      Color.white;
    draw_text
      (Format.asprintf "Level: %d" (Models.Ally.get_level profile))
      x_pos (y_pos + 50) scale Color.white;
    draw_text
      (Format.asprintf "Stat :\n %a" Models.Ally.pp_stat
         (Models.Ally.get_stat profile))
      (x_pos - 10) (y_pos + 80) scale Color.white;
    let color =
      match Models.Player.can_increase_level_of_ally player idx with
      | Ok true -> Color.create 180 255 180 255
      | _ -> Color.red
    in
    if Models.Ally.is_level_max profile then
      draw_text "lvl MAX" x_pos (y_pos + 150) scale color
    else
      draw_text
        (Format.asprintf "Cost :\n Silver : %d \n Copper : %d"
           (Models.Ally.get_silver_coins_needed_to_level_up
              (Models.Ally.get_level profile))
           (Models.Ally.get_copper_coins_needed_to_level_up
              (Models.Ally.get_level profile)))
        (x_pos - 10) (y_pos + 120) scale color

  let rec draw_allies player x y idx lst textures =
    match lst with
    | ap :: tl ->
        draw_ally player ap x y idx 14 textures;
        draw_allies player (x + 100) y (idx + 1) tl textures
    | [] -> ()

  let draw_upgrade_button player idx button textures =
    match Models.Player.can_increase_level_of_ally player idx with
    | Ok true ->
        Button.draw textures
          (fun _ ->
            Raygui.set_style (Button `Base_color_normal)
              (Button.color_to_int 100 250 100 100))
          button
    | _ -> ()

  let rec draw_upgrade_buttons player lst idx textures =
    match lst with
    | button :: tl ->
        draw_upgrade_button player idx button textures;
        draw_upgrade_buttons player tl (idx + 1) textures
    | [] -> ()

  let draw (mv : t) (p, error_msg, textures) =
    begin_drawing ();
    clear_background Color.raywhite;
    draw_background mv textures;
    Button.draw_list mv.buttons
      (fun _ ->
        Raygui.set_style (Button `Base_color_normal)
          (Button.color_to_int 200 200 200 100))
      textures;
    draw_text
      (Format.asprintf "%a" Models.Collectibles.pretty_print
         (Models.Player.get_collectibles p))
      10 80 20 Color.black;
    draw_allies p 15 200 0 (Models.Player.get_allies p) textures;
    draw_upgrade_buttons p mv.upgrade_buttons 0 textures;
    draw_text error_msg 300 10 14 Color.black;

    end_drawing ()

  let handle_event (mv : t) =
    let mouse_x = get_mouse_x () in
    let mouse_y = get_mouse_y () in
    if is_mouse_button_released MouseButton.Left then
      try
        Button.trigger_list
          (mv.buttons @ mv.upgrade_buttons)
          (Vector2.create (float mouse_x) (float mouse_y))
      with _ -> None
    else None
end
