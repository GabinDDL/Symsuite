module type GenericView = sig
  type 'a t
  type init_params
  type draw_params

  val init : init_params -> 'a t
  val draw : 'a t -> draw_params -> unit
end

module type View = sig
  type t
  type init_params
  type draw_params

  val init : init_params -> t
  val draw : t -> draw_params -> unit
end

module type ControllerView = sig
  include View

  type action

  val handle_event : t -> Sounds.t -> action
end
