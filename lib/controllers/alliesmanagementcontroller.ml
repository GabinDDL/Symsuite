open Raylib
open Models
open Views.Viewcollection

module Alliesmanagementcontroller :
  Controller.Controller
    with type init_params = Player.t
    with type run_result = Player.t = struct
  type t = {
    player : Player.t;
    view : Alliesmanagementview.t;
    error_msg : string;
  }

  type init_params = Player.t
  type run_result = Player.t

  let init p =
    let av = Alliesmanagementview.init p in
    { player = p; view = av; error_msg = "" }

  let rec loop ac (textures : Texture.t array) =
    if window_should_close () then ac.player
    else
      let av = ac.view in
      Alliesmanagementview.draw av (ac.player, ac.error_msg, textures);
      let action = Alliesmanagementview.handle_event av in
      match action with
      | Alliesmanagementview.Menu -> ac.player
      | Alliesmanagementview.Upgrade_A0 -> upgrade_ally ac 0 textures
      | Alliesmanagementview.Upgrade_A1 -> upgrade_ally ac 1 textures
      | Alliesmanagementview.Upgrade_A2 -> upgrade_ally ac 2 textures
      | Alliesmanagementview.Upgrade_A3 -> upgrade_ally ac 3 textures
      | Alliesmanagementview.Upgrade_A4 -> upgrade_ally ac 4 textures
      | _ -> loop ac textures

  and upgrade_ally ac idx textures =
    match Player.increase_level_of_ally ac.player idx with
    | Ok res ->
        let new_ac = { ac with player = res; error_msg = "level up !" } in
        loop new_ac textures
    | Error s ->
        let new_ac = { ac with error_msg = s } in
        loop new_ac textures

  let run (ac : t) =
    let textures =
      [|
        load_texture "resources/ui/landscape.png";
        (*0*)
        load_texture "resources/ui/leaf_ally.png";
        (*1*)
        load_texture "resources/ui/light_ally.png";
        (*2*)
        load_texture "resources/ui/water_ally.png";
        (*3*)
        load_texture "resources/ui/fire_ally.png";
        (*4*)
        load_texture "resources/ui/dark_ally.png";
        (*5*)
      |]
    in
    let p = loop ac textures in
    Array.iter unload_texture textures;
    p
end
