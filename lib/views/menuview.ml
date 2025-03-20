open Raylib

module type S = sig
  type action = Play | Previous | Next | Allies | Add_Coins | None

  include View.ControllerView with type action := action
end

module Menuview :
  S
    with type init_params = unit
    with type draw_params =
      Models.Player.t * int * Models.Game.profile list * Texture.t array =
struct
  type action = Play | Previous | Next | Allies | Add_Coins | None
  type t = { buttons : action Button.t list }
  type init_params = unit

  type draw_params =
    Models.Player.t * int * Models.Game.profile list * Texture.t array

  (* Menuview functions*)

  let init () =
    let b_play = Button.init 190 300 120 80 "" Play in
    let b_prev = Button.init 80 320 80 50 "" Previous in
    let b_next = Button.init 340 320 80 50 "" Next in
    let b_allies = Button.init 400 600 80 50 "" Allies in

    let buttons = [ b_play; b_prev; b_next; b_allies ] in
    { buttons }

  let get_levels_id levels level_pointer =
    if level_pointer >= List.length levels then "Nan"
    else if level_pointer < 0 then "Nan"
    else
      Format.asprintf "%d"
        (Models.Game.get_id_from_profile (List.nth levels level_pointer))

  let draw_background (_ : t) textures =
    let texture = textures.(0) in
    draw_texture_ex texture (Vector2.create 0. 0.) 0. 1. Color.white

  let draw_title () = draw_text "SYMSUITE" 120 150 50 Color.white

  let draw (mv : t) (_, level_pointer, levels, textures) =
    begin_drawing ();
    clear_background Color.raywhite;
    draw_background mv textures;
    draw_title ();
    Button.draw_list mv.buttons
      (fun _ ->
        Raygui.set_style (Button `Base_color_normal)
          (Button.color_to_int 200 200 200 100))
      textures;
    let level_id = get_levels_id levels level_pointer in
    draw_text ("Start level: " ^ level_id) 205 332 15 Color.black;
    draw_text "<-" 100 328 40 Color.black;
    draw_text "->" 370 328 40 Color.black;
    draw_text "Allies" 415 615 20 Color.black;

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
    else None
end
