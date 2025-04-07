open Raylib
open Views.Viewcollection

module Deletesavecontroller :
  Controller.Controller with type init_params = unit with type run_result = bool =
struct
  type t = { view : Deletesaveview.t }
  type init_params = unit
  type run_result = bool

  let init () =
    let dsv = Deletesaveview.init () in
    { view = dsv }

  let rec loop dsc (textures : Texture.t array) =
    if window_should_close () then false
    else
      let dsv = dsc.view in
      Deletesaveview.draw dsv textures;
      let action = Deletesaveview.handle_event dsv in
      match action with
      | Deletesaveview.Confirm -> true
      | Deletesaveview.Cancel -> false
      | _ -> loop dsc textures

  let run dsc =
    let textures = [| load_texture "resources/ui/landscape.png" |] in

    let b = loop dsc textures in
    Array.iter unload_texture textures;
    b
end
