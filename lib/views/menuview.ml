open Raylib

module type S = sig
  type action =
    | Play
    | Previous
    | Next
    | Allies
    | Add_Coins
    | Level_Up
    | Save
    | Back
    | Help_1
    | None

  include View.ControllerView with type action := action
end

module Menuview :
  S
    with type init_params = unit
    with type draw_params = Models.Player.t * int * int * Textures.t = struct
  type action =
    | Play
    | Previous
    | Next
    | Allies
    | Add_Coins
    | Level_Up
    | Save
    | Back
    | Help_1
    | None

  type t = {
    buttons : action Button.t list;
    b_prev : action Button.t;
    b_next : action Button.t;
    b_save : action Button.t;
    b_back : action Button.t;
    b_help : action Button.t;
  }

  type init_params = unit
  type draw_params = Models.Player.t * int * int * Textures.t

  (* Menuview functions*)

  let init () =
    let b_play = Button.init 165 300 170 80 "" Play in
    let b_prev = Button.init 80 320 60 50 "" Previous in
    let b_next = Button.init 360 320 60 50 "" Next in
    let b_allies = Button.init 150 650 200 60 "" Allies in
    let b_save = Button.init 440 0 60 60 "#6#SAVE" Save in
    let b_back = Button.init 380 0 60 60 "#159#BACK" Back in
    let b_help = Button.init 330 15 30 30 "#193#" Help_1 in

    let buttons = [ b_play; b_allies ] in
    { buttons; b_prev; b_next; b_save; b_back; b_help }

  let draw_background (_ : t) textures =
    let texture_opt = Textures.find textures Textures.landscape in
    Option.iter
      (fun texture ->
        draw_texture_ex texture (Vector2.create 0. 0.) 0. 1. Color.white)
      texture_opt;

    let ally_opt = Textures.find textures Textures.fire_ally in
    Option.iter
      (fun texture ->
        draw_texture_ex texture (Vector2.create 70. 640.) 0. 1. Color.white)
      ally_opt;
    let ally_opt = Textures.find textures Textures.water_ally in
    Option.iter
      (fun texture ->
        draw_texture_ex texture (Vector2.create 130. 580.) 0. 1. Color.white)
      ally_opt;
    let ally_opt = Textures.find textures Textures.leaf_ally in
    Option.iter
      (fun texture ->
        draw_texture_ex texture (Vector2.create 220. 560.) 0. 1. Color.white)
      ally_opt;
    let ally_opt = Textures.find textures Textures.dark_ally in
    Option.iter
      (fun texture ->
        draw_texture_ex texture (Vector2.create 320. 580.) 0. 1. Color.white)
      ally_opt;
    let ally_opt = Textures.find textures Textures.light_ally in
    Option.iter
      (fun texture ->
        draw_texture_ex texture (Vector2.create 380. 640.) 0. 1. Color.white)
      ally_opt

  let draw_title () = draw_text "SYMSUITE" 57 140 75 Color.white

  let draw_player_info p =
    draw_text
      (Format.asprintf "%a" Models.Collectibles.pretty_print
         (Models.Player.get_collectibles p))
      10 40 20 Color.black;
    draw_text
      (Format.asprintf "Level : %d" (Models.Player.get_level p))
      10 10 20 Color.black

  let draw (mv : t) (p, (level_pointer : int), (level_max : int), textures) =
    begin_drawing ();
    clear_background Color.raywhite;
    draw_background mv textures;
    draw_title ();
    draw_player_info p;
    Button.draw_list mv.buttons (fun _ ->
        Raygui.set_style (Button `Base_color_normal)
          (Button.color_to_int 128 92 64 10));
    let level_id = level_pointer in
    draw_text ("Start level : " ^ string_of_int level_id) 175 332 20 Color.black;

    if level_id > 1 then (
      Button.draw_button_wcolor mv.b_prev (Button.color_to_int 50 50 200 100);

      draw_text "<-" 95 328 40 Color.black);
    if level_id < level_max && Models.Player.get_level p > level_id then (
      Button.draw_button_wcolor mv.b_next (Button.color_to_int 255 100 100 100);

      draw_text "->" 375 328 40 Color.black);
    draw_text "Manage Allies" 180 670 20 Color.black;

    Button.draw_button_wcolor mv.b_save (Button.color_to_int 255 231 0 100);

    Button.draw_button_wcolor mv.b_back (Button.color_to_int 255 165 0 100);
    Button.draw_button_wcolor mv.b_help (Button.color_to_int 200 200 200 200);

    end_drawing ()

  let handle_event (mv : t) sounds =
    let mouse_x = get_mouse_x () in
    let mouse_y = get_mouse_y () in
    if is_mouse_button_released MouseButton.Left then
      Option.fold
        ~some:(fun e -> e)
        ~none:None
        (Button.trigger_list
           (mv.b_help :: mv.b_back :: mv.b_save :: mv.b_prev :: mv.b_next
          :: mv.buttons)
           (Vector2.create (float mouse_x) (float mouse_y))
           sounds)
    else if is_key_released Key.P then Add_Coins
    else if is_key_released Key.L then Level_Up
    else None
end
