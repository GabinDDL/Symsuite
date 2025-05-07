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
    | Help_2
    | Help_3
    | None

  include View.ControllerView with type action := action
end

module Alliesmanagementview :
  S
    with type init_params = Models.Player.t
    with type draw_params = Models.Player.t * string * Textures.t = struct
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
    | Help_2
    | Help_3
    | None

  type t = {
    buttons : action Button.t list;
    upgrade_buttons : action Button.t list;
    change_booster_buttons : action Button.t list;
  }

  type init_params = Models.Player.t
  type draw_params = Models.Player.t * string * Textures.t

  let init _ =
    let b_menu = Button.init 420 0 80 50 "MENU" Menu in
    let b_upg0 = Button.init 25 550 50 50 "UP" Upgrade_A0 in
    let b_chb0 = Button.init 12 660 60 60 "" Change_booster_type_A0 in
    let b_chzb0 = Button.init 12 730 60 60 "" Change_booster_zone_A0 in
    let b_upg1 = Button.init 125 550 50 50 "UP" Upgrade_A1 in
    let b_chb1 = Button.init 112 660 60 60 "" Change_booster_type_A1 in
    let b_chzb1 = Button.init 112 730 60 60 "" Change_booster_zone_A1 in
    let b_upg2 = Button.init 225 550 50 50 "UP" Upgrade_A2 in
    let b_chb2 = Button.init 212 660 60 60 "" Change_booster_type_A2 in
    let b_chzb2 = Button.init 212 730 60 60 "" Change_booster_zone_A2 in
    let b_upg3 = Button.init 325 550 50 50 "UP" Upgrade_A3 in
    let b_chb3 = Button.init 312 660 60 60 "" Change_booster_type_A3 in
    let b_chzb3 = Button.init 312 730 60 60 "" Change_booster_zone_A3 in
    let b_upg4 = Button.init 425 550 50 50 "UP" Upgrade_A4 in
    let b_chb4 = Button.init 412 660 60 60 "" Change_booster_type_A4 in
    let b_chzb4 = Button.init 412 730 60 60 "" Change_booster_zone_A4 in
    let b_help_2 = Button.init 375 330 30 30 "#193#" Help_2 in
    let b_help_3 = Button.init 460 620 30 30 "#193#" Help_3 in

    let buttons = [ b_menu; b_help_2; b_help_3 ] in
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
    let texture_opt = Textures.find textures Textures.landscape in
    Option.iter
      (fun texture ->
        draw_texture_ex texture (Vector2.create 0. 0.) 0. 1. Color.white)
      texture_opt

  let draw_ally player profile x_pos y_pos idx scale textures =
    let element = Models.Ally.get_element profile in
    let texture_opt =
      match element with
      | Leaf -> Textures.find textures Textures.leaf_ally
      | Light -> Textures.find textures Textures.light_ally
      | Water -> Textures.find textures Textures.water_ally
      | Fire -> Textures.find textures Textures.fire_ally
      | Dark -> Textures.find textures Textures.dark_ally
      | _ -> failwith "Don't have neutral textures"
    in
    let booster = Models.Ally.get_booster profile in
    let texture_zone_opt =
      let open Models.Booster in
      match booster with
      | Explosion Horizontal | Transform Horizontal ->
          Textures.find textures Textures.horizontal_zone
      | Explosion Vertical | Transform Vertical ->
          Textures.find textures Textures.vertical_zone
      | Explosion Cross | Transform Cross ->
          Textures.find textures Textures.cross_zone
      | Explosion Square | Transform Square ->
          Textures.find textures Textures.square_zone
    in
    let texture_type_opt =
      match (element, booster) with
      | Leaf, Explosion _ ->
          Textures.find textures Textures.leaf_explosion_booster
      | Leaf, Transform _ ->
          Textures.find textures Textures.leaf_transform_booster
      | Light, Explosion _ ->
          Textures.find textures Textures.light_explosion_booster
      | Light, Transform _ ->
          Textures.find textures Textures.light_transform_booster
      | Water, Explosion _ ->
          Textures.find textures Textures.water_explosion_booster
      | Water, Transform _ ->
          Textures.find textures Textures.water_transform_booster
      | Fire, Explosion _ ->
          Textures.find textures Textures.fire_explosion_booster
      | Fire, Transform _ ->
          Textures.find textures Textures.fire_transform_booster
      | Dark, Explosion _ ->
          Textures.find textures Textures.dark_explosion_booster
      | Dark, Transform _ ->
          Textures.find textures Textures.dark_transform_booster
      | _ -> failwith "Don't have neutral textures"
    in
    Option.iter
      (fun texture ->
        draw_texture_ex texture
          (Vector2.create (float x_pos) (float y_pos))
          0.
          (float scale /. 13.5)
          Color.white)
      texture_opt;
    Option.iter
      (fun texture_type ->
        draw_texture_ex texture_type
          (Vector2.create (float x_pos) (float y_pos +. 293.))
          0.
          (float scale /. 13.5)
          Color.white)
      texture_type_opt;
    Option.iter
      (fun texture_zone ->
        draw_texture_ex texture_zone
          (Vector2.create (float x_pos) (float y_pos +. 363.))
          0.
          (float scale /. 13.5)
          Color.white)
      texture_zone_opt;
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

  let draw (mv : t) (p, _, textures) =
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
      10 10 20 Color.black;
    draw_allies p 15 370 0 (Models.Player.get_allies p) textures;
    draw_upgrade_buttons p mv.upgrade_buttons 0;
    (*draw_text error_msg 300 10 14 Color.black;*)
    draw_text "Customize your allies' abilities to fit your strategy." 20 625 18
      Color.white;

    draw_text "Increase your allies' level." 130 340 18
      Color.white;

    end_drawing ()

  let handle_event (mv : t) sounds =
    let mouse_x = get_mouse_x () in
    let mouse_y = get_mouse_y () in
    if is_mouse_button_released MouseButton.Left then
      Option.fold
        ~some:(fun e -> e)
        ~none:None
        (Button.trigger_list
           (mv.buttons @ mv.upgrade_buttons @ mv.change_booster_buttons)
           (Vector2.create (float mouse_x) (float mouse_y))
           sounds)
    else None
end
