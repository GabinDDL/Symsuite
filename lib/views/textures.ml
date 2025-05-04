open Raylib
open Models

type t = (string * Texture.t) Zipperlist.t

let textures_path = "resources/ui/textures/"
let texture_name_to_path texture_name = textures_path ^ texture_name ^ ".png"

let change_texture_path textures_path =
  List.fold_left
    (fun acc texture_name -> texture_name_to_path texture_name :: acc)
    [] textures_path

let landscape = "landscape"
let landscape_texture_path = texture_name_to_path landscape
let energy = "energy"
let energy_texture_path = texture_name_to_path energy
let obstacle = "obstacle"
let obstacle_texture_path = texture_name_to_path obstacle
let dark = "dark"
let light = "light"
let fire = "fire"
let leaf = "leaf"
let water = "water"

let element_textures_path =
  change_texture_path [ dark; light; fire; leaf; water ]

let horizontal_zone = "horizontal_zone"
let vertical_zone = "vertical_zone"
let square_zone = "square_zone"
let cross_zone = "cross_zone"

let booster_zone_textures_path =
  change_texture_path
    [ horizontal_zone; vertical_zone; square_zone; cross_zone ]

let dark_explosion_booster = "dark_explosion_booster"
let dark_transform_booster = "dark_transform_booster"
let light_explosion_booster = "light_explosion_booster"
let light_transform_booster = "light_transform_booster"
let fire_explosion_booster = "fire_explosion_booster"
let fire_transform_booster = "fire_transform_booster"
let leaf_explosion_booster = "leaf_explosion_booster"
let leaf_transform_booster = "leaf_transform_booster"
let water_explosion_booster = "water_explosion_booster"
let water_transform_booster = "water_transform_booster"

let booster_type_textures_path =
  change_texture_path
    [
      dark_explosion_booster;
      dark_transform_booster;
      light_explosion_booster;
      light_transform_booster;
      fire_explosion_booster;
      fire_transform_booster;
      leaf_explosion_booster;
      leaf_transform_booster;
      water_explosion_booster;
      water_transform_booster;
    ]

let dark_ally = "dark_ally"
let light_ally = "light_ally"
let fire_ally = "fire_ally"
let leaf_ally = "leaf_ally"
let water_ally = "water_ally"

let ally_textures_path =
  change_texture_path
    [ dark_ally; light_ally; fire_ally; leaf_ally; water_ally ]

let dark_basic_enemy = "dark_basic_enemy"
let dark_boss_enemy = "dark_boss_enemy"
let light_basic_enemy = "light_basic_enemy"
let light_boss_enemy = "light_boss_enemy"
let fire_basic_enemy = "fire_basic_enemy"
let fire_boss_enemy = "fire_boss_enemy"
let leaf_basic_enemy = "leaf_basic_enemy"
let leaf_boss_enemy = "leaf_boss_enemy"
let water_basic_enemy = "water_basic_enemy"
let water_boss_enemy = "water_boss_enemy"
let basic_enemy = "basic_enemy"
let boss_enemy = "boss_enemy"

let enemy_textures_path =
  change_texture_path
    [
      dark_basic_enemy;
      dark_boss_enemy;
      light_basic_enemy;
      light_boss_enemy;
      fire_basic_enemy;
      fire_boss_enemy;
      leaf_basic_enemy;
      leaf_boss_enemy;
      water_basic_enemy;
      water_boss_enemy;
      basic_enemy;
      boss_enemy;
    ]

let all_textures_path =
  landscape_texture_path :: energy_texture_path :: obstacle_texture_path
  :: List.flatten
       [
         element_textures_path;
         booster_type_textures_path;
         booster_zone_textures_path;
         enemy_textures_path;
         ally_textures_path;
       ]

let get_all () : t =
  Zipperlist.from_list
    (List.map (fun e -> (e, load_texture e)) all_textures_path)

let find textures texture_name =
  Zipperlist.assoc_find textures (texture_name_to_path texture_name)

let unload textures = Zipperlist.assoc_iter unload_texture textures
