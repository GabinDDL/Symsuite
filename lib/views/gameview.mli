module type S = sig
  type action =
    | UpdateGame
    | UpdateCoordinateStack of Models.Coordinate.t
    | Menu
    | Help_4
    | Help_5
    | None
        (** type used to connect the view and the controller
            - [UpdateGame] : asked to the controller to update the game
            - [UpdatecoordinateStack] : asked to the controller to update the
              coordinate stack
            - [Menu] : asked to the controller to go back to menu *)

  include View.ControllerView with type action := action

  val default : unit -> t
end

module Gameview :
  S
    with type init_params =
      Boardview.Boardview.t
      * Goalsview.Goalsview.t
      * Nbmovesview.Nbmovesview.t
      * Enemiesview.Enemiesview.t
      * Alliesview.Alliesview.t
    with type draw_params = Models.Game.t * Textures.t
