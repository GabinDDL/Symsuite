module type Controller = sig
  type t
  type init_params
  type run_result

  val init : init_params -> t
  val run : t -> Views.Textures.t -> run_result
end
