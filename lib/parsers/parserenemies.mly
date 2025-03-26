%{
open EnemiesAST
let _ = Printexc.record_backtrace true
%}

%token EOF NEWLINE ENDLINE SEPARATOR
%token <string> NAME
%token <int> LEVEL
%token BASIC BOSS
%token FIRE WATER LEAF LIGHT DARK


%start enemies
%type <enemy list> enemies
%type <enemy> enemy
%type <enemy_category> category
%type <enemy_element> element

%%

enemies:
    | e=separated_nonempty_list(NEWLINE, enemy) EOF {e}


enemy:
    | name=NAME SEPARATOR category=category SEPARATOR element1=element element2=option(element) SEPARATOR level=LEVEL ENDLINE {
        {name; category; element1; element2; level}
    }

category:
    | BASIC {Basic}
    | BOSS {Boss}

element:
    | FIRE {Fire}
    | WATER {Water}
    | LEAF {Leaf}
    | LIGHT {Light}
    | DARK {Dark}
