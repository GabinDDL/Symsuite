open Models.Goal
open Raylib

type goalsview = { pos_x : int; pos_y : int; scale : int }
(** [pos_x] : x coordinate at the top-left corner of the component
    [pos_y] : y coordinate at the top-left corner of the component
    [scale] : scale of the component 
    *)

val init_goalsview : int -> int -> int -> goalsview
(** [init_goalsview pos_x pos_y width height goals] *)

val draw_goal : goal -> int -> int -> int -> unit
(** [draw_goal goal pos_x pos_y scale] draw the goal *)

val draw : goalsview -> goal list -> Texture.t array -> unit
(** [draw goals textures ] draw the goals *)
