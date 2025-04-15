open Raylib
open Views.Viewcollection

module Helpcontroller :
  Controller.Controller with type init_params = int with type run_result = unit =
struct
  type t = { page_idx : int; total_page : int; view : Helpview.t }
  type init_params = int
  type run_result = unit

  let init idx_page =
    let total_page = 5 in
    let hv = Helpview.init () in
    let page_idx =
      match idx_page with
      | e when e < 0 -> 1
      | e when e > total_page -> total_page
      | e -> e
    in
    { page_idx; total_page; view = hv }

  let rec loop (hc : t) textures =
    if window_should_close () then ()
    else
      let hv = hc.view in
      Helpview.draw hv (hc.page_idx, hc.total_page, textures);
      let action = Helpview.handle_event hv in
      match action with
      | Previous ->
          let new_hc =
            match hc.page_idx with
            | e when e = 1 -> hc
            | e -> { hc with page_idx = e - 1 }
          in
          loop new_hc textures
      | Next ->
          let new_hc =
            match hc.page_idx with
            | e when e = hc.total_page -> hc
            | e -> { hc with page_idx = e + 1 }
          in
          loop new_hc textures
      | Back -> ()
      | _ -> loop hc textures

  let run (hc : t) textures = loop hc textures
end
