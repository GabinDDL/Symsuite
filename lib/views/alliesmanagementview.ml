open Raylib

module type S = sig
  type action =
    | Upgrade_A0
    | Change_booster_zone_A0
    | Change_booster_type_A0
    | Upgrade_A1
    | Change_booster_type_A1
    | Change_booster_zone_A1
    | Upgrade_A2
    | Change_booster_type_A2
    | Change_booster_zone_A2
    | Upgrade_A3
    | Change_booster_type_A3
    | Change_booster_zone_A3
    | Upgrade_A4
    | Change_booster_type_A4
    | Change_booster_zone_A4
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
    | Change_booster_zone_A0
    | Change_booster_type_A0
    | Upgrade_A1
    | Change_booster_type_A1
    | Change_booster_zone_A1
    | Upgrade_A2
    | Change_booster_type_A2
    | Change_booster_zone_A2
    | Upgrade_A3
    | Change_booster_type_A3
    | Change_booster_zone_A3
    | Upgrade_A4
    | Change_booster_type_A4
    | Change_booster_zone_A4
    | Menu
    | None

  type t = {
    buttons : action Button.t list;
    upgrade_buttons : action Button.t list;
    change_booster_buttons : action Button.t list;
  }

  type init_params = Models.Player.t
  type draw_params = Models.Player.t * string * Texture.t array

  let init _ =
    let b_menu = Button.init 0 0 80 50 "MENU" Menu in
    let b_upg0 = Button.init 25 380 50 50 "UP" Upgrade_A0 in
    let b_chb0 = Button.init 12 470 60 60 "" Change_booster_type_A0 in
    let b_chzb0 = Button.init 12 550 60 60 "" Change_booster_zone_A0 in
    let b_upg1 = Button.init 125 380 50 50 "UP" Upgrade_A1 in
    let b_chb1 = Button.init 112 470 60 60 "" Change_booster_type_A1 in
    let b_chzb1 = Button.init 112 550 60 60 "" Change_booster_zone_A1 in
    let b_upg2 = Button.init 225 380 50 50 "UP" Upgrade_A2 in
    let b_chb2 = Button.init 212 470 60 60 "" Change_booster_type_A2 in
    let b_chzb2 = Button.init 212 550 60 60 "" Change_booster_zone_A2 in
    let b_upg3 = Button.init 325 380 50 50 "UP" Upgrade_A3 in
    let b_chb3 = Button.init 312 470 60 60 "" Change_booster_type_A3 in
    let b_chzb3 = Button.init 312 550 60 60 "" Change_booster_zone_A3 in
    let b_upg4 = Button.init 425 380 50 50 "UP" Upgrade_A4 in
    let b_chb4 = Button.init 412 470 60 60 "" Change_booster_type_A4 in
    let b_chzb4 = Button.init 412 550 60 60 "" Change_booster_zone_A4 in

    let buttons = [ b_menu ] in
    let upgrade_buttons = [ b_upg0; b_upg1; b_upg2; b_upg3; b_upg4 ] in
    let change_booster_buttons =
      [
        b_chb0;
        b_chzb0;
        b_chb1;
        b_chzb1;
        b_chb2;
        b_chzb2;
        b_chb3;
        b_chzb3;
        b_chb4;
        b_chzb4;
      ]
    in
    { buttons; upgrade_buttons; change_booster_buttons }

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
    let booster = Models.Ally.get_booster profile in
    let texture_zone =
      let open Models.Booster in
      match booster with
      | Explosion Horizontal | Transform Horizontal -> textures.(6)
      | Explosion Vertical | Transform Vertical -> textures.(7)
      | Explosion Cross | Transform Cross -> textures.(8)
      | Explosion Square | Transform Square -> textures.(9)
    in
    let texture_type =
      match (element, booster) with
      | Leaf, Explosion _ -> textures.(10)
      | Leaf, Transform _ -> textures.(11)
      | Light, Explosion _ -> textures.(12)
      | Light, Transform _ -> textures.(13)
      | Water, Explosion _ -> textures.(14)
      | Water, Transform _ -> textures.(15)
      | Fire, Explosion _ -> textures.(16)
      | Fire, Transform _ -> textures.(17)
      | Dark, Explosion _ -> textures.(18)
      | Dark, Transform _ -> textures.(19)
      | _ -> failwith "Don't have neutral textures"
    in
    draw_texture_ex texture
      (Vector2.create (float x_pos) (float y_pos))
      0.
      (float scale /. 13.5)
      Color.white;
    draw_texture_ex texture_type
      (Vector2.create (float x_pos) (float y_pos +. 273.))
      0.
      (float scale /. 13.5)
      Color.white;
    draw_texture_ex texture_zone
      (Vector2.create (float x_pos) (float y_pos +. 353.))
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

  let draw_upgrade_button player idx button =
    match Models.Player.can_increase_level_of_ally player idx with
    | Ok true ->
        Button.draw_button_wcolor button (Button.color_to_int 100 250 100 100)
    | _ -> ()

  let rec draw_upgrade_buttons player lst idx =
    match lst with
    | button :: tl ->
        draw_upgrade_button player idx button;
        draw_upgrade_buttons player tl (idx + 1)
    | [] -> ()

  let draw (mv : t) (p, error_msg, textures) =
    begin_drawing ();
    clear_background Color.raywhite;
    draw_background mv textures;
    Button.draw_list mv.buttons (fun _ ->
        Raygui.set_style (Button `Base_color_normal)
          (Button.color_to_int 200 200 200 100));
    Button.draw_list mv.change_booster_buttons (fun _ ->
        Raygui.set_style (Button `Base_color_normal)
          (Button.color_to_int 200 200 200 100));
    draw_text
      (Format.asprintf "%a" Models.Collectibles.pretty_print
         (Models.Player.get_collectibles p))
      10 80 20 Color.black;
    draw_allies p 15 200 0 (Models.Player.get_allies p) textures;
    draw_upgrade_buttons p mv.upgrade_buttons 0;
    draw_text error_msg 300 10 14 Color.black;

    end_drawing ()

  let handle_event (mv : t) =
    let mouse_x = get_mouse_x () in
    let mouse_y = get_mouse_y () in
    if is_mouse_button_released MouseButton.Left then
      try
        Button.trigger_list
          (mv.buttons @ mv.upgrade_buttons @ mv.change_booster_buttons)
          (Vector2.create (float mouse_x) (float mouse_y))
      with _ -> None
    else None
end
