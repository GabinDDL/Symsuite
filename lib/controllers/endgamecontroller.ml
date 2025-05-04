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
    match ec.state with
    | Ingame ->
        let music = Musics.find musics Musics.ingame in
        loop ec textures sounds music
    | Won ->
        let music = Musics.find_with_reset musics Musics.win in
        loop ec textures sounds music;
        Musics.can_stop music
    | Lost ->
        let music = Musics.find musics Musics.ingame in
        Musics.can_set_music_pitch music 0.75;
        loop ec textures sounds music;
        Musics.can_set_music_pitch music 1.
end
