#import "notes.typ": notes_template

#show: notes_template(
  course: "",
  title: "Title",
  date: "Date",
  professor: "Professor",
)

#import "packages/theorems/config.typ": *
#set heading(numbering: "I.1")
#show: thmrules

= Introduction

#definition(title: "Exemple de définition")[
  Un ensemble $E$ est _fini_ s'il est en bijection avec $[|1, n|]$ pour un certain $n in NN$.
]

#theorem[
  Toute partie d'un ensemble fini est finie.
]

#proof[
  Par récurrence sur le cardinal.
]

#remark[Ceci est une remarque.]

#example[$[|1, 5|]$ est fini.]

#attention[Ne pas confondre fini et dénombrable.]
