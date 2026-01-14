%{ open AST %}

%token <string> IDENT
%token <int> CONST
%token PLUS MINUS TIMES DIV LPAREN RPAREN
%token EOF

%left PLUS MINUS
%left TIMES DIV
%right UMINUS

%start main
%type <AST.expr> main

%%

main:
  | expr EOF { $1 }

expr:
  | CONST                { Cst $1 }
  | IDENT                { Var $1 }
  | LPAREN expr RPAREN   { $2 }
  | expr PLUS  expr      { Plus  ($1, $3) }
  | expr MINUS expr      { Moins ($1, $3) }
  | expr TIMES expr      { Mult  ($1, $3) }
  | expr DIV   expr      { Div   ($1, $3) }
  | MINUS expr %prec UMINUS { Neg $2 }
