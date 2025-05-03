open Symsuite.Controllers.Savecontroller
open Symsuite.Config
open Symsuite.Views

let _ =
  Raylib.set_trace_log_level None;
  Raylib.init_window Globals.screen_width Globals.screen_height "Symsuite";
  Raylib.set_target_fps 60;
  let textures = Textures.get_all () in
  Savecontroller.run (Savecontroller.init ()) textures;
  Textures.unload textures;
  Raylib.close_window ()
