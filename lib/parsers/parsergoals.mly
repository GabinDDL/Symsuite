%{
open GoalsAST
let _ = Printexc.record_backtrace true
%}

%token EOF NEWLINE ENDLINE LINK
%token <int> NB
%token BASIC BOSS
%token OBSTACLE
%token FIRE WATER LEAF LIGHT DARK


%start goals
%type <goal list> goals
%type <goal> goal
%type <goal_enemy> enemy
%type <goal_element> element

%%

goals:
    | g=separated_nonempty_list(NEWLINE, goal) EOF {g}


goal:
    | OBSTACLE LINK nb=NB ENDLINE {Obstacle nb}
    | c=enemy LINK nb=NB ENDLINE {Enemy(c, nb)}
    | e=element LINK nb=NB ENDLINE {Element(e, nb)}

enemy:
    | BASIC {Basic}
    | BOSS {Boss}

element:
    | FIRE {Fire}
    | WATER {Water}
    | LEAF {Leaf}
    | LIGHT {Light}
    | DARK {Dark}
