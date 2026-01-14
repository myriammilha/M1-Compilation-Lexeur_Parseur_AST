{
open Printf
open Parser

exception Error of string
}

let ident = ['a'-'z' 'A'-'Z']['a'-'z' 'A'-'Z' '0'-'9']*
let number = ['0'-'9']+
let blank = [' ' '\t']+
let newline = '\n'

rule token = parse
  | blank    { token lexbuf }  (* skip blanks *)
  | newline  { token lexbuf }  (* skip newlines *)
  | ident as id { IDENT id }
  | number as n { CONST (int_of_string n) }
  | '+'       { PLUS }
  | '-'       { MINUS }
  | '*'       { TIMES }
  | '/'       { DIV }
  | '('       { LPAREN }
  | ')'       { RPAREN }
  | eof       { EOF }
  | _         { raise (Error (sprintf "Unexpected character: %c" (Lexing.lexeme_char lexbuf 0))) }
