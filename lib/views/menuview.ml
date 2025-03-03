open Raylib

module type S = sig
  type action = Play | None

  include View.ControllerView with type action := action
end

module Menuview :
  S with type init_params = unit with type draw_params = Texture.t array =
struct
  type action = Play | None
  type t = { buttons : action Button.t list }
  type init_params = unit
  type draw_params = Texture.t array

  (* Menuview functions*)

  let init () =
    let button1 = Button.init 200 300 120 80 "Play" Play in
    let buttons = [ button1 ] in
    { buttons }

  let draw_background (_ : t) textures =
    let texture = textures.(0) in
    draw_texture_ex texture (Vector2.create 0. 0.) 0. 1. Color.white

  let draw_title () = draw_text "SYMSUITE" 120 150 50 Color.white

  let draw (mv : t) textures =
    begin_drawing ();
    clear_background Color.raywhite;
    draw_background mv textures;
    draw_title ();

    Button.draw_list mv.buttons textures;
    end_drawing ()

  let handle_event (mv : t) =
    let mouse_x = get_mouse_x () in
    let mouse_y = get_mouse_y () in
    if is_mouse_button_released MouseButton.Left then
      try
        Button.trigger_list mv.buttons
          (Vector2.create (float mouse_x) (float mouse_y))
      with _ -> None
    else None
end
