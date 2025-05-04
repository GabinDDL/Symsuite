open Raylib
open Models

type t = (string * Music.t) Zipperlist.t

let music_volume = 0.35
let musics_path = "resources/ui/musics/"
let musics_name_to_path music_name = musics_path ^ music_name ^ ".mp3"

let change_musics_path musics_path =
  List.fold_left
    (fun acc music_name -> musics_name_to_path music_name :: acc)
    [] musics_path

let menus = "menus"
let ingame = "ingame"
let win = "win"
let musics_path = change_musics_path [ menus; ingame; win ]

let get_all () : t =
  Zipperlist.from_list
    (List.map
       (fun e ->
         let loaded = load_music_stream e in
         set_music_volume loaded music_volume;
         (e, loaded))
       musics_path)

let find musics music_name =
  Zipperlist.assoc_find musics (musics_name_to_path music_name)

let find_with_reset musics music_name =
  let res = Zipperlist.assoc_find musics (musics_name_to_path music_name) in
  Option.iter (fun m -> play_music_stream m) res;
  res

let can_update mopt = Option.iter (fun m -> update_music_stream m) mopt
let can_play mopt = Option.iter (fun m -> play_music_stream m) mopt
let can_stop mopt = Option.iter (fun m -> stop_music_stream m) mopt
let can_set_music_pitch mopt p = Option.iter (fun m -> set_music_pitch m p) mopt
let unload musics = Zipperlist.assoc_iter unload_music_stream musics
