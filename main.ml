open Printf
open AST

let () =
  try
    let lexbuf = Lexing.from_channel stdin in
    let result = Parser.main Lexer.token lexbuf in
    Printf.printf "%a\n" print_AST result; flush stdout
  with
  | Lexer.Error msg -> Printf.eprintf "%s%!" msg
  | Parsing.Parse_error -> Printf.eprintf "Parse error\n%!"
