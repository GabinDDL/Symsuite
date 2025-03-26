(lang dune 3.11)
(using menhir 2.0)

(name symsuite)

(generate_opam_files true)

(source
 (uri https://moule.informatique.univ-paris-diderot.fr/linm/dudillieu-lin-pprog-2024))

(authors "Gabin Dudillieu" "Michel Lin")

(maintainers "Gabin Dudillieu" "Michel Lin")

(license LICENSE)

(package
 (name symsuite)
 (synopsis "Puzzle game realized in OCaml, with a GUI.")
 (description "An interesting puzzle game, where the goal is to defeat ennemies by resolving some tiles problems.")
 (depends ocaml dune dune-site sexplib menhir ppx_sexp_conv (odoc :with-doc) ppx_deriving (alcotest :with-test) (qcheck :with-test) (qcheck-alcotest :with-test) raylib raygui)
 (tags
  ("tile game" "french" "puzzle" "ocaml project" "GUI")))

; See the complete stanza docs at https://dune.readthedocs.io/en/stable/dune-files.html#dune-project

