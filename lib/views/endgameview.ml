open Raylib
open Models

module type S = sig
  type action = Menu | None

  include View.ControllerView with type action := action
end

module Endgameview :
  S
    with type init_params = unit
    with type draw_params = Goals.t * Game.state * Textures.t = struct
  type action = Menu | None

  type t = {
    buttons : action Button.t list;
    goals_view : Goalsview.Goalsview.t;
  }
  (** [buttons] : list of button [goals_view] : view of the goals *)

  type init_params = unit
  type draw_params = Goals.t * Game.state * Textures.t

  let init () =
    let gv = Goalsview.Goalsview.init (210, 40, 0.5) in
    let menu_button = Button.init 190 350 100 60 "Menu" Menu in
    let buttons = [ menu_button ] in
    { buttons; goals_view = gv }

  let draw_background (_ : t) textures =
    let texture_opt = Textures.find textures Textures.landscape in
    Option.iter
      (fun texture ->
        draw_texture_ex texture (Vector2.create 0. 0.) 0. 1. Color.white)
      texture_opt

  let draw (ev : t) (goals, state, (textures : Textures.t)) =
    begin_drawing ();
    draw_background ev textures;
    clear_background Color.white;
    Goalsview.Goalsview.draw ev.goals_view (goals, textures);
    draw_text (Format.asprintf "%a" Game.pp_state state) 210 280 30 Color.white;
    Button.draw_list ev.buttons (fun _ -> ());
    end_drawing ()

  let handle_event (ev : t) sounds =
    let mouse_x = get_mouse_x () in
    let mouse_y = get_mouse_y () in
    if is_mouse_button_released MouseButton.Left then
      Option.fold
        ~some:(fun e -> e)
        ~none:None
        (Button.trigger_list ev.buttons
           (Vector2.create (float mouse_x) (float mouse_y))
           sounds)
    else None
end
