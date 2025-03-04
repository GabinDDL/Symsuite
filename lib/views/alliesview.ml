open Raylib
open Models

module type S = sig
  include View.View

  val draw_ally :
    Ally.ingame_content -> int -> int -> int -> Texture.t array -> unit

  val get_pos_x : t -> int
  val get_pos_y : t -> int
  val get_scale : t -> int
end

module Alliesview :
  S
    with type init_params = int * int * int
    with type draw_params = Ally.ingame_content list * Texture.t array = struct
  type t = { pos_x : int; pos_y : int; scale : int }
  type init_params = int * int * int
  type draw_params = Ally.ingame_content list * Texture.t array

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
    let texture =
      match element with
      | Leaf -> textures.(33)
      | Light -> textures.(34)
      | Water -> textures.(35)
      | Fire -> textures.(36)
      | Dark -> textures.(37)
      | _ -> failwith "Don't have neutral textures"
    in
    draw_texture_ex texture
      (Vector2.create (float x_pos) (float y_pos))
      0.
      (float scale /. 13.5)
      Color.white;
    draw_text
      (Format.asprintf "Counter: %d" (Ally.get_use_counter ally_ingame))
      x_pos (y_pos + 50) scale Color.white

  let draw (av : t) (allies, textures) =
    let rec aux allies pos_x pos_y =
      match allies with
      | [] -> ()
      | a :: b ->
          draw_ally a pos_x pos_y av.scale textures;
          aux b (pos_x + 120) pos_y
    in
    aux allies av.pos_x av.pos_y
end
