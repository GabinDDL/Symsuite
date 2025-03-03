open Raylib
open Views.Viewcollection
open Models

module Endgamecontroller :
  Controller.Controller
    with type init_params = Goals.t * Game.state
    with type run_result = unit = struct
  type t = {
    goals : Models.Goals.t;
    state : Models.Game.state;
    view : Endgameview.t;
  }

  type init_params = Goals.t * Game.state
  type run_result = unit

  let init (goals, state) =
    let ev = Endgameview.init () in
    { goals; state; view = ev }

  let rec loop ec (textures : Texture.t array) =
    if window_should_close () then ()
    else
      let ev = ec.view in
      Endgameview.draw ev (ec.goals, ec.state, textures);
      let action = Endgameview.handle_event ev in
      match action with Endgameview.Menu -> () | _ -> loop ec textures

  let run ec =
    let textures = [| load_texture "resources/ui/landscape.png" |] in

    loop ec textures;
    Array.iter unload_texture textures
end
