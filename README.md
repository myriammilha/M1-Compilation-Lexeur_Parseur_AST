# Projet — Lexeur / Parseur / AST (Ocaml) - Compilation M1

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

## Compilation

Compile le projet, génère le lexeur et le parseur, puis produit l’exécutable `main` : :

```bash
make
```
---

## Exécution

## Exemple

Entrée (`input.txt`) :

```txt
(1 + 2) * 3
```

Commandes :

```bash
./main < input.txt
```

Sortie :

```txt
((1 + 2) * 3)
```

---

## Nettoyage

Supprime tous les fichiers générés et l’exécutable :

```bash
make clean
```

## Remarques

Le parseur utilise des règles de priorité et d’associativité afin d’éviter les
conflits `shift/reduce`.

```

