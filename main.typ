#import "@preview/noteworthy:0.3.0": *

#show: noteworthy.with(
  paper-size: "us-letter",
  title: "MIT 6.1200J Mathematics for Computer Science",
  header-title: "MIT 6.1200J",
  date: [],
  author: "Orest Tokovenko",
)

#include "unit-1-proofs/unit-1.typ"

#pagebreak()

#include "unit-2-algorithm-analysis/unit-2.typ"

#pagebreak()

#include "unit-3-number-theory/unit-3.typ"

#pagebreak()

#include "unit-4-graphs/unit-4.typ"

#pagebreak()

#include "unit-5-counting/unit-5.typ"

#pagebreak()

#include "unit-6-probability/unit-6.typ"

#pagebreak()

#include "final-exam/final-exam-review.typ"
