module type S = sig
  type action =
    | Upgrade_A0
    | Change_booster_zone_A0
    | Change_booster_type_A0
    | Upgrade_A1
    | Change_booster_type_A1
    | Change_booster_zone_A1
    | Upgrade_A2
    | Change_booster_type_A2
    | Change_booster_zone_A2
    | Upgrade_A3
    | Change_booster_type_A3
    | Change_booster_zone_A3
    | Upgrade_A4
    | Change_booster_type_A4
    | Change_booster_zone_A4
    | Menu
    | Help_2
    | Help_3
    | None

  include View.ControllerView with type action := action
end

module Alliesmanagementview :
  S
    with type init_params = Models.Player.t
    with type draw_params = Models.Player.t * string * Textures.t
