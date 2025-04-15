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

  let rec loop ac textures =
    if window_should_close () then ac.player
    else
      let av = ac.view in
      Alliesmanagementview.draw av (ac.player, ac.error_msg, textures);
      let action = Alliesmanagementview.handle_event av in
      match action with
      | Alliesmanagementview.Menu -> ac.player
      | Alliesmanagementview.Upgrade_A0 -> upgrade_ally ac 0 textures
      | Alliesmanagementview.Change_booster_type_A0 ->
          change_ally_booster_type ac 0 textures
      | Alliesmanagementview.Change_booster_zone_A0 ->
          change_ally_booster_zone ac 0 textures
      | Alliesmanagementview.Upgrade_A1 -> upgrade_ally ac 1 textures
      | Alliesmanagementview.Change_booster_type_A1 ->
          change_ally_booster_type ac 1 textures
      | Alliesmanagementview.Change_booster_zone_A1 ->
          change_ally_booster_zone ac 1 textures
      | Alliesmanagementview.Upgrade_A2 -> upgrade_ally ac 2 textures
      | Alliesmanagementview.Change_booster_type_A2 ->
          change_ally_booster_type ac 2 textures
      | Alliesmanagementview.Change_booster_zone_A2 ->
          change_ally_booster_zone ac 2 textures
      | Alliesmanagementview.Upgrade_A3 -> upgrade_ally ac 3 textures
      | Alliesmanagementview.Change_booster_type_A3 ->
          change_ally_booster_type ac 3 textures
      | Alliesmanagementview.Change_booster_zone_A3 ->
          change_ally_booster_zone ac 3 textures
      | Alliesmanagementview.Upgrade_A4 -> upgrade_ally ac 4 textures
      | Alliesmanagementview.Change_booster_type_A4 ->
          change_ally_booster_type ac 4 textures
      | Alliesmanagementview.Change_booster_zone_A4 ->
          change_ally_booster_zone ac 4 textures
      | Alliesmanagementview.Help_2 ->
          let hc = Helpcontroller.Helpcontroller.init 2 in
          Helpcontroller.Helpcontroller.run hc textures;
          loop ac textures
      | Alliesmanagementview.Help_3 ->
          let hc = Helpcontroller.Helpcontroller.init 3 in
          Helpcontroller.Helpcontroller.run hc textures;
          loop ac textures
      | _ -> loop ac textures

  and upgrade_ally ac idx textures =
    match Player.increase_level_of_ally ac.player idx with
    | Ok res ->
        let new_ac = { ac with player = res; error_msg = "level up !" } in
        loop new_ac textures
    | Error s ->
        let new_ac = { ac with error_msg = s } in
        loop new_ac textures

  and change_ally_booster_type ac idx textures =
    match Player.change_booster_type_of_ally ac.player idx with
    | Ok res ->
        let new_ac =
          { ac with player = res; error_msg = "booster type changed !" }
        in
        loop new_ac textures
    | Error s ->
        let new_ac = { ac with error_msg = s } in
        loop new_ac textures

  and change_ally_booster_zone ac idx textures =
    match Player.change_booster_zone_of_ally ac.player idx with
    | Ok res ->
        let new_ac =
          { ac with player = res; error_msg = "booster zone changed !" }
        in
        loop new_ac textures
    | Error s ->
        let new_ac = { ac with error_msg = s } in
        loop new_ac textures

  let run (ac : t) textures =
    let p = loop ac textures in
    p
end
