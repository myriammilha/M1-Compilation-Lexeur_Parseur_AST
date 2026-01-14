all: main

main: AST.ml lexer.ml parser.mli parser.ml main.ml
	ocamlc -o main AST.ml parser.mli parser.ml lexer.ml main.ml

lexer.ml: lexer.mll parser.mli
	ocamllex lexer.mll

parser.ml parser.mli: parser.mly
	ocamlyacc parser.mly

.PHONY: clean
clean:
	rm -f lexer.ml parser.ml parser.mli main *.cmo *.cmi
