open Raylib

module type S = sig
  type action = Confirm | Cancel | None

  include View.ControllerView with type action := action
end

module Deletesaveview :
  S with type init_params = unit with type draw_params = Textures.t = struct
  type action = Confirm | Cancel | None
  type t = { confirm_button : action Button.t; cancel_button : action Button.t }
  type init_params = unit
  type draw_params = Textures.t

  let init () =
    let confirm_button = Button.init 140 350 100 60 "Confirm" Confirm in
    let cancel_button = Button.init 270 350 100 60 "Cancel" Cancel in
    { confirm_button; cancel_button }

  let draw_background (_ : t) textures =
    let texture_opt = Textures.find textures Textures.landscape in
    Option.iter
      (fun texture ->
        draw_texture_ex texture (Vector2.create 0. 0.) 0. 1. Color.white)
      texture_opt

  let draw (dsv : t) (textures : Textures.t) =
    begin_drawing ();
    draw_background dsv textures;
    clear_background Color.white;
    draw_text
      "Your save will be permanently deleted.\n\
      \       You can't undo this action."
      50 260 21 Color.white;
    Button.draw_button_wcolor dsv.confirm_button
      (Button.color_to_int 100 250 100 100);
    Button.draw_button_wcolor dsv.cancel_button
      (Button.color_to_int 250 100 100 100);

    end_drawing ()

  let handle_event (dsv : t) sounds =
    let mouse_x = get_mouse_x () in
    let mouse_y = get_mouse_y () in
    if is_mouse_button_released MouseButton.Left then
      Option.fold
        ~some:(fun e -> e)
        ~none:None
        (Button.trigger_list
           [ dsv.confirm_button; dsv.cancel_button ]
           (Vector2.create (float mouse_x) (float mouse_y))
           sounds)
    else None
end
