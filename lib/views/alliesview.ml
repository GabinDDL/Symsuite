open Raylib
open Models

module type S = sig
  include View.View

  val draw_ally : Ally.ingame_content -> int -> int -> int -> Textures.t -> unit
  val get_pos_x : t -> int
  val get_pos_y : t -> int
  val get_scale : t -> int
end

module Alliesview :
  S
    with type init_params = int * int * int
    with type draw_params = Ally.ingame_content list * Textures.t = struct
  type t = { pos_x : int; pos_y : int; scale : int }
  type init_params = int * int * int
  type draw_params = Ally.ingame_content list * Textures.t

  (* Init functions *)
  let init (pos_x, pos_y, scale) = { pos_x; pos_y; scale }

  (* Getter functions *)

  let get_pos_x v = v.pos_x
  let get_pos_y v = v.pos_y
  let get_scale v = v.scale

  (* Alliesview functions *)

  let draw_ally ally_ingame x_pos y_pos scale textures =
    let profile = Ally.get_profile ally_ingame in
    let element = Ally.get_element profile in
    let texture_opt =
      match element with
      | Leaf -> Textures.find textures Textures.leaf_ally
      | Light -> Textures.find textures Textures.light_ally
      | Water -> Textures.find textures Textures.water_ally
      | Fire -> Textures.find textures Textures.fire_ally
      | Dark -> Textures.find textures Textures.dark_ally
      | _ -> failwith "Don't have neutral textures"
    in
    Option.iter
      (fun texture ->
        draw_texture_ex texture
          (Vector2.create (float x_pos) (float y_pos))
          0.
          (float scale /. 13.5)
          Color.white)
      texture_opt;
    draw_text
      (Format.asprintf "Counter: %d" (Ally.get_use_counter ally_ingame))
      x_pos (y_pos + 50) scale Color.white

  let draw (av : t) (allies, textures) =
    let rec aux allies pos_x pos_y =
      match allies with
      | [] -> ()
      | a :: b ->
          draw_ally a pos_x pos_y av.scale textures;
          aux b (pos_x + 96) pos_y
    in
    aux allies av.pos_x av.pos_y
end
