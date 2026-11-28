#import "@local/notes:0.1.0": *

#show: notes_template(
  course: "Analysis",
  title: "Chapter 1 — Sequences",
  author: "Your Name",
  date: "November 28, 2026",
  professor: "Prof. Smith",
)

= Introduction

#definition("Finite set")[
  A set $E$ is _finite_ if it is in bijection with $[|1, n|]$ for some $n in NN$.
]

#theorem[
  Every subset of a finite set is finite.
] <thm-finite>

#proof[
  By induction on the cardinality.
]

#corollary[A consequence of @thm-finite.]

#remark[This is a remark.]

#example[$[|1, 5|]$ is finite.]

#attention[Don't confuse finite and countable.]

#exercise("Unions")[
  Show that a finite union of finite sets is finite.
]

#solution[
  By induction on the number of sets, using $|A union B| <= |A| + |B|$.
]

#answer[
  Write $A union B = A union (B without A)$, a disjoint union of finite sets.
]
