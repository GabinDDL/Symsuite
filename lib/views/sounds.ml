open Raylib
open Models

type t = (string * Sound.t) Zipperlist.t

let sounds_path = "resources/ui/sounds/"
let sounds_name_to_path sound_name = sounds_path ^ sound_name ^ ".wav"

let change_sounds_path sounds_path =
  List.fold_left
    (fun acc sound_name -> sounds_name_to_path sound_name :: acc)
    [] sounds_path

let button_click = "button_click"
let tile_touch = "tile_touch"
let tiles_update = "tiles_update"
let sounds_path = change_sounds_path [ button_click; tile_touch; tiles_update ]

let get_all () : t =
  Zipperlist.from_list (List.map (fun e -> (e, load_sound e)) sounds_path)

let find sounds sound_name =
  Zipperlist.assoc_find sounds (sounds_name_to_path sound_name)

let can_play_sound sound_opt =
  Option.iter (fun s -> Raylib.play_sound s) sound_opt

let unload sounds = Zipperlist.assoc_iter unload_sound sounds
