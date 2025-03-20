(** Type used to represents the different categories of enemies :
    - Basic which are the most common enemies
    - Boss which are step bosses *)
type category = Boss | Basic

type t
(** Type used to represents the profile of an enemy *)

(* Pretty printers *)

val pp_category : Format.formatter -> category -> unit
val pretty_print : Format.formatter -> t -> unit
val pp_list : Format.formatter -> t list -> unit

(* Init functions *)

val init : string -> category -> Element.t -> Element.t option -> int -> t
(** [init name type element1 element2 level] returns an enemy with its fields
    initialized with [name], [type], [resistance] and [weakness]. Its stats are
    calculated according to the level given. *)

val init_enemies : int -> t list
(* [init_enemies level] returns enemies of [level] *)

(* Getter functions *)

val get_name : t -> string
val get_category : t -> category
val get_element1 : t -> Element.t
val get_possible_element2 : t -> Element.t option
val get_pv : t -> int
val get_pv_remaining : t -> int
val get_shield : t -> int
val get_shield_remaining : t -> int

(* Enemy functions *)

val get_hurt : t -> int -> t
(** [get_hurt enemy damage] returns the enemy without its pv or / shield reduced
    by [damage] *)

val is_dead : t -> bool
(** [is_dead enemy] returns true if the pv remaining of [enemy] are decreased to
    null *)

val update_list : t list -> int -> t option * t list
(** [update_list enemies damage] inflict [damage] to the first enemy and return
    an updated [enemies] *)
