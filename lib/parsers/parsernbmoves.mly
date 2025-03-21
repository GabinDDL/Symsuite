%{
let _ = Printexc.record_backtrace true
%}

%token EOF
%token <int> NBMOVES


%start nbmoves
%type <int> nbmoves

%%

nbmoves:
    | nbmoves=NBMOVES EOF {nbmoves}

