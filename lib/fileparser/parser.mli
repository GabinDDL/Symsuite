val get_level_board : int -> (Parsers.BoardAST.cases list list, string) result
val get_level_enemies : int -> (Parsers.EnemiesAST.enemy list, string) result
val get_level_nbmoves : int -> (int, string) result
val get_level_goals : int -> (Parsers.GoalsAST.goal list, string) result
