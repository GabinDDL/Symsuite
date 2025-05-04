open Raylib
open Views
open Viewcollection

module Deletesavecontroller :
  Controller.Controller with type init_params = unit with type run_result = bool =
struct
  type t = { view : Deletesaveview.t }
  type init_params = unit
  type run_result = bool

  let init () =
    let dsv = Deletesaveview.init () in
    { view = dsv }

  let rec loop dsc textures sounds music =
    if window_should_close () then false
    else
      let dsv = dsc.view in
      Deletesaveview.draw dsv textures;
      let action = Deletesaveview.handle_event dsv sounds in
      match action with
      | Deletesaveview.Confirm -> true
      | Deletesaveview.Cancel -> false
      | _ ->
          Musics.can_update music;
          loop dsc textures sounds music

  let run dsc textures sounds musics =
    let music = Musics.find musics Musics.menus in
    let b = loop dsc textures sounds music in
    b
end
