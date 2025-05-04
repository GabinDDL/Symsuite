open Raylib

module type S = sig
  type action = Continue of int | Delete of int | None

  include View.ControllerView with type action := action
end

module Saveview :
  S
    with type init_params = unit
    with type draw_params =
      Models.Player.t option
      * Models.Player.t option
      * Models.Player.t option
      * Textures.t = struct
  type action = Continue of int | Delete of int | None

  type t = {
    buttons : action Button.t list;
    b_delete1 : action Button.t;
    b_delete2 : action Button.t;
    b_delete3 : action Button.t;
  }

  type init_params = unit

  type draw_params =
    Models.Player.t option
    * Models.Player.t option
    * Models.Player.t option
    * Textures.t

  (* Menuview functions*)

  let init () =
    let b_continue1 = Button.init 130 300 250 100 "" (Continue 1) in
    let b_delete1 = Button.init 400 330 50 50 "delete" (Delete 1) in

    let b_continue2 = Button.init 130 420 250 100 "" (Continue 2) in
    let b_delete2 = Button.init 400 450 50 50 "delete" (Delete 2) in

    let b_continue3 = Button.init 130 540 250 100 "" (Continue 3) in
    let b_delete3 = Button.init 400 570 50 50 "delete" (Delete 3) in

    let buttons = [ b_continue1; b_continue2; b_continue3 ] in
    { buttons; b_delete1; b_delete2; b_delete3 }

  let draw_background (_ : t) textures =
    let texture_opt = Textures.find textures Textures.landscape in
    Option.iter
      (fun texture ->
        draw_texture_ex texture (Vector2.create 0. 0.) 0. 1. Color.white)
      texture_opt

  let draw_title () = draw_text "SYMSUITE" 57 140 75 Color.white

  let draw_player_info (p_opt : Models.Player.t option) x y =
    match p_opt with
    | None ->
        draw_text "Start a new game" (x + 30) (y + 40) 20
          (Color.create 160 150 150 255)
    | Some p ->
        draw_text
          (Format.asprintf "%a" Models.Collectibles.pretty_print
             (Models.Player.get_collectibles p))
          (x + 10) (y + 50) 20
          (Color.create 230 220 220 255);
        draw_text
          (Format.asprintf "Player Level : %d" (Models.Player.get_level p))
          (x + 10) (y + 20) 20
          (Color.create 255 255 255 255)

  let display_delete (_ : Models.Player.t option) button =
    (* if p_opt != None then*)
    Button.draw_button_wcolor button (Button.color_to_int 255 107 62 100)

  let draw (sv : t)
      ( (p_opt1 : Models.Player.t option),
        (p_opt2 : Models.Player.t option),
        (p_opt3 : Models.Player.t option),
        textures ) =
    begin_drawing ();
    clear_background Color.raywhite;
    draw_background sv textures;
    draw_title ();
    Button.draw_list sv.buttons (fun _ ->
        Raygui.set_style (Button `Base_color_normal)
          (Button.color_to_int 128 92 64 10));

    display_delete p_opt1 sv.b_delete1;
    display_delete p_opt2 sv.b_delete2;
    display_delete p_opt3 sv.b_delete3;

    draw_player_info p_opt1 130 300;
    draw_player_info p_opt2 130 420;
    draw_player_info p_opt3 130 540;

    draw_text "Choose a save slot to start your adventure." 55 255 19
      Color.white;
    end_drawing ()

  let handle_event (sv : t) (sounds : Sounds.t) =
    let mouse_x = get_mouse_x () in
    let mouse_y = get_mouse_y () in
    if is_mouse_button_released MouseButton.Left then
      Option.fold
        ~some:(fun e -> e)
        ~none:None
        (Button.trigger_list
           (sv.b_delete1 :: sv.b_delete2 :: sv.b_delete3 :: sv.buttons)
           (Vector2.create (float mouse_x) (float mouse_y))
           sounds)
    else None
end
