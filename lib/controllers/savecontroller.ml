open Raylib
open Models
open Views.Viewcollection

module Savecontroller :
  Controller.Controller with type init_params = unit with type run_result = unit =
struct
  type t = {
    save1 : Player.t option;
    save2 : Player.t option;
    save3 : Player.t option;
    view : Saveview.t;
  }

  type init_params = unit
  type run_result = unit

  let load_save name =
    try
      let ic = open_in ("resources/save/" ^ name) in
      let (player : Player.t) = Marshal.from_channel ic in
      close_in ic;
      Some player
    with _ -> None

  let delete_save filename =
    try Sys.remove ("resources/save/" ^ filename) with Sys_error _ -> ()

  let init () =
    let sv = Saveview.init () in
    {
      save1 = load_save "save1.ser";
      save2 = load_save "save2.ser";
      save3 = load_save "save3.ser";
      view = sv;
    }

  let init_new_player (i : int) =
    let player = Player.init ("save" ^ string_of_int i) in
    let allies_profile = Ally.init_allies () in
    let player =
      List.fold_left
        (fun acc a -> Result.value ~default:acc (Player.add_ally acc a))
        player allies_profile
    in
    player

  let rec start_with_save sc (i : int) =
    let p =
      match get_save sc i with None -> init_new_player i | Some p -> p
    in
    let mc = Menucontroller.Menucontroller.init p in
    Menucontroller.Menucontroller.run mc

  and get_save sc (i : int) =
    match i with
    | i when i = 1 -> sc.save1
    | i when i = 2 -> sc.save2
    | i when i = 3 -> sc.save3
    | _ -> None

  let reset_save sc i =
    match i with
    | i when i = 1 -> { sc with save1 = None }
    | i when i = 2 -> { sc with save2 = None }
    | i when i = 3 -> { sc with save3 = None }
    | _ -> sc

  let rec loop (sc : t) (textures : Texture.t array) =
    if window_should_close () then ()
    else
      let sv = sc.view in
      Saveview.draw sv (sc.save1, sc.save2, sc.save3, textures);
      let action = Saveview.handle_event sv in
      match action with
      | Continue i ->
          start_with_save sc i;
          loop (init ()) textures
      | Delete i ->
          let confirm =
            let dsc = Deletesavecontroller.Deletesavecontroller.init () in
            Deletesavecontroller.Deletesavecontroller.run dsc
          in
          if confirm then (
            delete_save ("save" ^ string_of_int i ^ ".ser");
            let (new_sc : t) = reset_save sc i in
            loop new_sc textures)
          else loop sc textures
      | _ -> loop sc textures

  let run (mc : t) =
    Random.self_init ();
    Raylib.set_trace_log_level None;
    init_window Config.Globals.screen_width Config.Globals.screen_height
      "Symsuite";
    set_target_fps 60;
    let textures = [| load_texture "resources/ui/landscape.png" |] in
    loop mc textures;
    Array.iter unload_texture textures
end
