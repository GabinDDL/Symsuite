open Raylib

module type S = sig
  type action = Play | Previous | Next | Allies | Add_Coins | Level_Up | None

  include View.ControllerView with type action := action
end

module Menuview :
  S
    with type init_params = unit
    with type draw_params = Models.Player.t * int * int * Texture.t array =
struct
  type action = Play | Previous | Next | Allies | Add_Coins | Level_Up | None
  type t = { buttons : action Button.t list }
  type init_params = unit
  type draw_params = Models.Player.t * int * int * Texture.t array

  (* Menuview functions*)

  let init () =
    let b_play = Button.init 190 300 120 80 "" Play in
    let b_prev = Button.init 80 320 80 50 "" Previous in
    let b_next = Button.init 340 320 80 50 "" Next in
    let b_allies = Button.init 220 600 80 50 "" Allies in

    let buttons = [ b_play; b_prev; b_next; b_allies ] in
    { buttons }

  let draw_background (_ : t) textures =
    let texture = textures.(0) in
    draw_texture_ex texture (Vector2.create 0. 0.) 0. 1. Color.white

  let draw_title () = draw_text "SYMSUITE" 120 150 50 Color.white

  let draw_player_info p =
    draw_text
      (Format.asprintf "%a" Models.Collectibles.pretty_print
         (Models.Player.get_collectibles p))
      10 40 20 Color.black;
    draw_text
      (Format.asprintf "Player Level : %d" (Models.Player.get_level p))
      10 10 20 Color.black

  let draw (mv : t) (p, (level_pointer : int), (_ : int), textures) =
    begin_drawing ();
    clear_background Color.raywhite;
    draw_background mv textures;
    draw_title ();
    draw_player_info p;
    Button.draw_list mv.buttons
      (fun _ ->
        Raygui.set_style (Button `Base_color_normal)
          (Button.color_to_int 200 200 200 100))
      textures;
    let level_id = level_pointer in
    draw_text ("Start level: " ^ string_of_int level_id) 205 332 15 Color.black;
    draw_text "<-" 100 328 40 Color.black;
    draw_text "->" 370 328 40 Color.black;
    draw_text "Allies" 235 615 20 Color.black;

    end_drawing ()

  let handle_event (mv : t) =
    let mouse_x = get_mouse_x () in
    let mouse_y = get_mouse_y () in
    if is_mouse_button_released MouseButton.Left then
      try
        Button.trigger_list mv.buttons
          (Vector2.create (float mouse_x) (float mouse_y))
      with _ -> None
    else if is_key_released Key.P then Add_Coins
    else if is_key_released Key.L then Level_Up
    else None
end
