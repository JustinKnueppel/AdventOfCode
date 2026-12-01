# Advent of Code 2026

This year will be in OCaml! To get started we need to create a switch to locally track dependencies

```bash
opam update
opam switch create . 5.5.2
eval $(opam env)
```

Then you can run a specific day with

```bash
dune exec day_01
```
