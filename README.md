# Projet 2 — Lexeur / Parseur / AST - Compilation M1

Ce projet implémente un analyseur lexical et syntaxique en OCaml pour un petit langage d’expressions arithmétiques.
Le parseur construit un **AST (Abstract Syntax Tree)** puis l’affiche.

Outils utilisés :
- **ocamllex** : génération du lexeur
- **ocamlyacc** : génération du parseur
- **ocamlc** : compilation

---

## Structure du projet

- `AST.ml` : définition de l’AST + fonctions d’affichage (pretty-printer)
- `lexer.mll` : lexeur (ocamllex)
- `parser.mly` : grammaire du langage (ocamlyacc)
- `main.ml` : programme principal (parse l’entrée et affiche l’AST)
- `Makefile` : compilation et nettoyage
- `input.txt` : exemple d’entrée (optionnel)

---

## Nettoyage

Supprime tous les fichiers générés et l’exécutable :

```bash
make clean
