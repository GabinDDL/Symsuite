open Raylib

module type S = sig
  type action = Back | Previous | Next | None

  include View.ControllerView with type action := action
end

module Helpview :
  S with type init_params = unit with type draw_params = int * int * Textures.t =
struct
  type action = Back | Previous | Next | None
  type t = { buttons : action Button.t list }
  type init_params = unit
  type draw_params = int * int * Textures.t

  let init () =
    let b_prev = Button.init 300 100 30 30 "#114#" Previous in
    let b_next = Button.init 330 100 30 30 "#115#" Next in

    let b_back = Button.init 370 100 30 30 "#113#" Back in
    let buttons = [ b_back; b_prev; b_next ] in
    { buttons }

  let page_1 () =
    draw_text "Menu Help" 110 150 19 Color.white;
    draw_text "Buttons :" 110 190 17 Color.white;
    draw_text
      "Click on 'Start level' to start a game\n\
      \    \n\
       Click on 'Manage Allies' to upgrade and \n\
       customize your allies\n\
      \    \n\
       Click on 'Save' to save your game \n\
      \    \n\
       Click on 'Back' to go back to the \n\
       saves selection"
      110 220 15 Color.white;
    draw_text "Game information : " 110 390 17 Color.white;
    draw_text
      "Your current level and collectible \n\
       count are displayed at the top of the \n\
       screen\n\
      \    \n\
       Progress through levels to grow \n\
       stronger!\n\
      \    \n\
       Complete levels to increase your \n\
       player level and earn collectibles. \n\
       Use these collectibles to upgrade \n\
       your allies and boost their abilities in \n\
       battle."
      110 430 15 Color.white

  let page_2 () =
    draw_text "Allies Help " 110 150 19 Color.white;
    draw_text "Buttons : " 110 190 17 Color.white;
    draw_text
      "Click on 'UP' to upgrade the level and \n\
       the stats of your allies\n\
      \       \n\
       You need enough money to upgrade \n\
       your ally.\n\
       The cost is shown below each ally.\n\
      \       \n\
       Click the different buttons below each \n\
       ally to customize their boosters \n\
       (Check the next page for more details)\n"
      110 220 15 Color.white;
    draw_text
      "Type System\n\
      \    \n\
       Each type has strengths and \n\
       weaknesses.\n\
       Use them wisely in battle!\n\
      \    \n\
       Fire > Leaf\n\
       Leaf > Water\n\
       Water > Fire\n\
       Light > Dark\n\
       Dark > Light"
      110 390 15 Color.white

  let page_3 () =
    draw_text "Boosters Help " 110 150 18 Color.white;
    draw_text
      "Booster customization\n\
      \    \n\
       The first row of buttons lets you \n\
       choose the type of effect.\n\
       The second row determines the range \n\
       of the booster.\n\n\
       Mix and match to find the best combo \n\
       for your allies!"
      110 190 15 Color.white;

    draw_text
      "Booster's Type :\n\n\
       Diamond : Transformation \n\
       transforms adjacent tiles into the \n\
       ally's type.\n\
       Use it to gain control of the board \n\
       and create powerful combos! \n\n\
       Circle : Explosion, destroys adjacent \n\
       tiles and deals extra damage!\n\n\
       Booster's Range : \n\n\
       Vertical \n\
       Horizontal \n\
       Cross  \n\
       Square  \n"
      110 350 15 Color.white

  let page_4 () =
    draw_text "Gameplay Help " 110 150 18 Color.white;
    draw_text
      "To attack enemies, the player must \n\
       match three or more tiles of the same\n\
       color. \n\
      \    \n\
       Each match triggers an attack by allies, \n\
       against enemies.\n\
      \    \n\
       The longer the chain of tiles you\n\
      \ connect, the more powerful the\n\
       attacks is.\n\
      \    \n\
       Tiles can be of several different types.\n\
      \    \n\
       -colored tiles\n\
       -boosters\n\
       -obstacles"
      110 190 15 Color.white;
    draw_text
      "Each ally has a counter that \n\
       decreases whenever a tile of\n\
       their type is destroyed.\n\
       Once the counter reaches zero,\n\
      \ their booster appears on the grid\n"
      110 450 15 Color.white;
    draw_text
      "You have a limited number of moves\n\
       shown at the top-right of the screen.\n\
       Use each one wisely to maximize your \n\
       damage and trigger powerful combos!"
      110 540 15 Color.white;
    draw_text
      "Pay attention to your objectives\n\
       - you won't win without completing them!\n\
       (More details on the next page.)"
      110 610 15 Color.white

  let page_5 textures =
    draw_text "Goals Help " 110 150 18 Color.white;
    draw_text "To complete a level, you must \nfulfill all goals." 110 180 15
      Color.white;
    draw_text "There are several types of goals : " 110 220 17 Color.white;

    draw_text
      "Destroy elemental tiles\n\
      \    \n\n\
       Breaking obstacle \n\n\n\
       Defeating enemies \n\n\n\
       Defeating Boss"
      110 260 15 Color.white;
    Option.iter
      (fun texture ->
        draw_texture_ex texture (Vector2.create 360. 255.) 0. 0.6 Color.white)
      (Textures.find textures Textures.leaf);
    Option.iter
      (fun texture ->
        draw_texture_ex texture (Vector2.create 320. 255.) 0. 0.6 Color.white)
      (Textures.find textures Textures.fire);
    Option.iter
      (fun texture ->
        draw_texture_ex texture (Vector2.create 280. 255.) 0. 0.6 Color.white)
      (Textures.find textures Textures.light);

    Option.iter
      (fun texture ->
        draw_texture_ex texture (Vector2.create 270. 290.) 0. 0.6 Color.white)
      (Textures.find textures Textures.obstacle);

    Option.iter
      (fun texture ->
        draw_texture_ex texture (Vector2.create 270. 335.) 0. 0.6 Color.white)
      (Textures.find textures Textures.basic_enemy);

    Option.iter
      (fun texture ->
        draw_texture_ex texture (Vector2.create 270. 385.) 0. 0.6 Color.white)
      (Textures.find textures Textures.boss_enemy);
    draw_text
      "Each goal comes with a specific \nnumber to complete shown next to \nit."
      110 430 15 Color.white

  let draw_text_info idx_page tot_page textures =
    draw_text (Format.asprintf "%d/%d" idx_page tot_page) 103 103 18 Color.white;
    let pages =
      [ page_1; page_2; page_3; page_4; (fun () -> page_5 textures) ]
    in
    try (List.nth pages (idx_page - 1)) () with _ -> ()

  let draw (hv : t) (idx_page, total_page, textures) =
    begin_drawing ();
    draw_rectangle 99 99 302 602 (Color.create 10 10 10 200);
    draw_rectangle 100 100 300 600 (Color.create 100 200 100 100);

    Button.draw_list hv.buttons (fun _ ->
        Raygui.set_style (Button `Base_color_normal)
          (Button.color_to_int 255 255 255 10));
    draw_text_info idx_page total_page textures;
    end_drawing ()

  let handle_event (hv : t) sounds =
    let mouse_x = get_mouse_x () in
    let mouse_y = get_mouse_y () in
    if is_mouse_button_released MouseButton.Left then
      Option.fold
        ~some:(fun e -> e)
        ~none:None
        (Button.trigger_list hv.buttons
           (Vector2.create (float mouse_x) (float mouse_y))
           sounds)
    else None
end
