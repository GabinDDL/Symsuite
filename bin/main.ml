open Symsuite.Controllers.Savecontroller
open Symsuite.Config
open Symsuite.Views

let _ =
  Random.self_init ();
  Raylib.set_trace_log_level None;
  Raylib.init_window Globals.screen_width Globals.screen_height "Symsuite";
  Raylib.init_audio_device ();
  Raylib.set_target_fps 60;
  let textures = Textures.get_all () in
  let sounds = Sounds.get_all () in
  let musics = Musics.get_all () in
  Savecontroller.run (Savecontroller.init ()) textures sounds musics;
  Musics.unload musics;
  Sounds.unload sounds;
  Textures.unload textures;
  Raylib.close_audio_device ();
  Raylib.close_window ()
