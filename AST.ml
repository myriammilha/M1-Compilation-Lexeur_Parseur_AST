type ident = string
type expr =
  | Cst of int
  | Var of ident
  | Plus of expr * expr
  | Moins of expr * expr
  | Mult of expr * expr
  | Div of expr * expr
  | Neg of expr


open Printf

let rec print_AST oc = function
  | Cst n -> fprintf oc "%d" n
  | Var x -> fprintf oc "%s" x
  | Plus (a, b)  -> fprintf oc "(%a + %a)" print_AST a print_AST b
  | Moins (a, b) -> fprintf oc "(%a - %a)" print_AST a print_AST b
  | Mult (a, b)  -> fprintf oc "(%a * %a)" print_AST a print_AST b
  | Div (a, b)   -> fprintf oc "(%a / %a)" print_AST a print_AST b
  | Neg e        -> fprintf oc "(-%a)" print_AST e
