open Raylib
open Models
open Views
open Viewcollection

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

  let rec loop ac textures sounds musics music =
    if window_should_close () then ac.player
    else
      let av = ac.view in
      Alliesmanagementview.draw av (ac.player, ac.error_msg, textures);
      let action = Alliesmanagementview.handle_event av sounds in
      match action with
      | Alliesmanagementview.Menu -> ac.player
      | Alliesmanagementview.Upgrade_A0 ->
          upgrade_ally ac 0 textures sounds musics music
      | Alliesmanagementview.Change_booster_type_A0 ->
          change_ally_booster_type ac 0 textures sounds musics music
      | Alliesmanagementview.Change_booster_zone_A0 ->
          change_ally_booster_zone ac 0 textures sounds musics music
      | Alliesmanagementview.Upgrade_A1 ->
          upgrade_ally ac 1 textures sounds musics music
      | Alliesmanagementview.Change_booster_type_A1 ->
          change_ally_booster_type ac 1 textures sounds musics music
      | Alliesmanagementview.Change_booster_zone_A1 ->
          change_ally_booster_zone ac 1 textures sounds musics music
      | Alliesmanagementview.Upgrade_A2 ->
          upgrade_ally ac 2 textures sounds musics music
      | Alliesmanagementview.Change_booster_type_A2 ->
          change_ally_booster_type ac 2 textures sounds musics music
      | Alliesmanagementview.Change_booster_zone_A2 ->
          change_ally_booster_zone ac 2 textures sounds musics music
      | Alliesmanagementview.Upgrade_A3 ->
          upgrade_ally ac 3 textures sounds musics music
      | Alliesmanagementview.Change_booster_type_A3 ->
          change_ally_booster_type ac 3 textures sounds musics music
      | Alliesmanagementview.Change_booster_zone_A3 ->
          change_ally_booster_zone ac 3 textures sounds musics music
      | Alliesmanagementview.Upgrade_A4 ->
          upgrade_ally ac 4 textures sounds musics music
      | Alliesmanagementview.Change_booster_type_A4 ->
          change_ally_booster_type ac 4 textures sounds musics music
      | Alliesmanagementview.Change_booster_zone_A4 ->
          change_ally_booster_zone ac 4 textures sounds musics music
      | Alliesmanagementview.Help_2 ->
          let hc = Helpcontroller.Helpcontroller.init (2, Musics.menus) in
          Helpcontroller.Helpcontroller.run hc textures sounds musics;
          Musics.can_update music;
          loop ac textures sounds musics music
      | Alliesmanagementview.Help_3 ->
          let hc = Helpcontroller.Helpcontroller.init (3, Musics.menus) in
          Helpcontroller.Helpcontroller.run hc textures sounds musics;
          Musics.can_update music;
          loop ac textures sounds musics music
      | _ ->
          Musics.can_update music;
          loop ac textures sounds musics music

  and upgrade_ally ac idx textures sounds musics music =
    match Player.increase_level_of_ally ac.player idx with
    | Ok res ->
        let new_ac = { ac with player = res; error_msg = "level up !" } in
        Musics.can_update music;
        loop new_ac textures sounds musics music
    | Error s ->
        let new_ac = { ac with error_msg = s } in
        Musics.can_update music;
        loop new_ac textures sounds musics music

  and change_ally_booster_type ac idx textures sounds musics music =
    match Player.change_booster_type_of_ally ac.player idx with
    | Ok res ->
        let new_ac =
          { ac with player = res; error_msg = "booster type changed !" }
        in
        Musics.can_update music;
        loop new_ac textures sounds musics music
    | Error s ->
        let new_ac = { ac with error_msg = s } in
        Musics.can_update music;
        loop new_ac textures sounds musics music

  and change_ally_booster_zone ac idx textures sounds musics music =
    match Player.change_booster_zone_of_ally ac.player idx with
    | Ok res ->
        let new_ac =
          { ac with player = res; error_msg = "booster zone changed !" }
        in
        Musics.can_update music;
        loop new_ac textures sounds musics music
    | Error s ->
        let new_ac = { ac with error_msg = s } in
        Musics.can_update music;
        loop new_ac textures sounds musics music

  let run (ac : t) textures sounds musics =
    let music = Musics.find musics Musics.menus in
    let p = loop ac textures sounds musics music in
    p
end
