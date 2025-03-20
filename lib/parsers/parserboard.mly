%{
open BoardAST
let _ = Printexc.record_backtrace true
%}

%token EOF NEWLINE SEPARATOR ENDLINE
%token <int> BREAKABLE
%token UNBREAKABLE
%token VOID
%token ELEMENT

%start board
%type <BoardAST.cases list list> board
%type <BoardAST.cases list> row
%type <BoardAST.cases> case
%type <BoardAST.cases list list> separated_nonempty_list(NEWLINE, row)
%type <BoardAST.cases list> separated_nonempty_list(SEPARATOR, case)

%%

board:
    | b=separated_nonempty_list(NEWLINE, row) EOF {b}


row:
    | r=separated_nonempty_list(SEPARATOR, case) ENDLINE {r}

case:
    | VOID {Void}
    | i=BREAKABLE {BreakableObstacle i}
    | UNBREAKABLE {UnbreakableObstacle}
    | ELEMENT {Element}

