open Raylib
open Views
open Viewcollection

module Helpcontroller :
  Controller.Controller
    with type init_params = int * string
    with type run_result = unit = struct
  type t = {
    page_idx : int;
    total_page : int;
    view : Helpview.t;
    name_music_played : string;
  }

  type init_params = int * string
  type run_result = unit

  let init (idx_page, name_music_played) =
    let total_page = 5 in
    let hv = Helpview.init () in
    let page_idx =
      match idx_page with
      | e when e < 0 -> 1
      | e when e > total_page -> total_page
      | e -> e
    in
    { page_idx; total_page; view = hv; name_music_played }

  let rec loop (hc : t) textures sounds music =
    if window_should_close () then ()
    else
      let hv = hc.view in
      Helpview.draw hv (hc.page_idx, hc.total_page, textures);
      let action = Helpview.handle_event hv sounds in
      match action with
      | Previous ->
          let new_hc =
            match hc.page_idx with
            | e when e = 1 -> hc
            | e -> { hc with page_idx = e - 1 }
          in
          Musics.can_update music;
          loop new_hc textures sounds music
      | Next ->
          let new_hc =
            match hc.page_idx with
            | e when e = hc.total_page -> hc
            | e -> { hc with page_idx = e + 1 }
          in
          Musics.can_update music;
          loop new_hc textures sounds music
      | Back -> ()
      | _ ->
          Musics.can_update music;
          loop hc textures sounds music

  let run (hc : t) textures sounds musics =
    let music = Musics.find musics hc.name_music_played in
    loop hc textures sounds music
end
