open Raylib
open Views
open Viewcollection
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

  let rec loop ec textures sounds music =
    if window_should_close () then ()
    else
      let ev = ec.view in
      Endgameview.draw ev (ec.goals, ec.state, textures);
      let action = Endgameview.handle_event ev sounds in
      match action with
      | Endgameview.Menu -> ()
      | _ ->
          Musics.can_update music;
          loop ec textures sounds music

  let run ec textures sounds musics =
    let music = Musics.find musics Musics.ingame in
    loop ec textures sounds music
end
