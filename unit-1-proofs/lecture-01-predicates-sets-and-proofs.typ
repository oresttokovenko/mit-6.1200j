#import "/templates/session-notes.typ": *

#show: session.with(
  session: 1,
  title: "Predicates, Sets, and Proofs",
)

=== Lecture Notes

#definition[
  A *Proof* is a method of ascertaining truth
]

==== Introduction

In particular, a mathematical proof is a verification of *proposition* by a chain of *logical deductions* from a base set of *axioms*


#definition[
  a *Proposition* a statement that is true or false
]

ex. $2 + 3 = 5$ \
ex. $2 + 3 = 4$ \
ex. $forall n in NN. n^2 + n + 41 "is prime"$


#note[
  $forall$ means 'for all' \
  $in$ means 'in' \
  $NN$ means all natural numbers i.e. ${0, 1, 2, 3, dots.c}$ \
  $.$ separates the quantifier from the predicate (reads as "such that")
]

#definition[
  A *Predicate* is a proposition except that it depends on variables
]

ex. $P "is prime"$

#proposition[
  Every even integer greater than 2 is the sum of 2 primes
]

==== Booleans

#note[
  $not$ means 'not' \
]

#table(
  columns: 4,
  [$A$], [$B$], [$A and B$], [$A or B$],
  [T], [T], [T], [T],
  [T], [F], [F], [T],
  [F], [T], [F], [T],
  [F], [F], [F], [F],
)

Let's try to understand this in practice - at a wedding you're offered:

Chicken *or* Pasta

Valid responses:
  - Chicken
  - Pasta
  - #strike[Both]
  - #strike[Neither]

This is $xor$ or `XOR`

Coffee *or* Tea

Valid responses:
  - Coffee
  - Tea
  - #strike[Both]
  - Neither

This is $overline(and)$ or `NAND`

Cream *or* Sugar

Valid responses:
  - Cream
  - Sugar
  - Both
  - Neither

This is $or$ or `OR`

There are multiple ways to express *or* in natural language, but in math the default is always *inclusive or*, which is referenced in the truth table

==== Implications

An *implication* is a statement of the form "if A then B", written $A arrow.r B$. From any implication, we can derive two related statements:

- *Converse*: $B arrow.r A$ - flip the direction
- *Contrapositive*: $not B arrow.r not A$ - flip the direction and negate both sides

The contrapositive is logically equivalent to the original implication — if one is true, so is the other. The converse is *not* equivalent; it may be true or false independently.

#example[
  $A arrow.r B$: "If it rains, the ground is wet" \
  Converse: "If the ground is wet, it rains" - not necessarily true \
  Contrapositive: "If the ground is not wet, it does not rain" - always true if the original is
]

#note[
  This shows up in Python's type system via *variance* (see #link("https://docs.python.org/3/library/typing.html#typing.TypeVar")[`typing.TypeVar`]):
  - *Covariant* (`covariant=True`) - preserves the subtype direction (`Sequence[Dog]` is a subtype of `Sequence[Animal]`)
  ```python
  T_co = TypeVar("T_co", covariant=True)

  class ReadOnlyList(Generic[T_co]):
      def get(self, index: int) -> T_co: ...

  def print_animals(xs: ReadOnlyList[Animal]) -> None: ...
    dogs: ReadOnlyList[Dog] = ...
    print_animals(dogs)  # OK — Dog <: Animal, so ReadOnlyList[Dog] <: ReadOnlyList[Animal]
  ```

  - *Contravariant* (`contravariant=True`) - reverses the subtype direction (`Callable[[Animal], None]` is a subtype of `Callable[[Dog], None]`)
  ```python
  T_contra = TypeVar("T_contra", contravariant=True)

  class Handler(Generic[T_contra]):
      def handle(self, item: T_contra) -> None: ...

  def walk_dogs(h: Handler[Dog]) -> None: ...
    animal_handler: Handler[Animal] = ...
    walk_dogs(animal_handler)  # OK — Dog <: Animal, so Handler[Animal] <: Handler[Dog]
  ```

  - *Invariant* (default) - no subtype relationship in either direction (`list[Dog]` is not related to `list[Animal]`)
  ```python
  T = TypeVar("T")

  def mutate(xs: list[Animal]) -> None: ...
    dog_list: list[Dog] = ...
    mutate(dog_list)  # ERROR — list is invariant, no subtype relationship
  ```

  The "contra-" prefix means the same thing in both contexts: reversal of direction. Function inputs are contravariant (they flip), outputs are covariant (they preserve) - the same structure as implication vs. contrapositive.
]

==== Sets

#definition[
  A set is a collection of objects, order doesn't matter, and no values repeat
]

Commonly written as ${ 0, 1, 2}$ with curly braces

Standard number sets (blackboard bold), each a subset of the next ($NN subset ZZ subset QQ subset RR subset CC$):

#table(
  columns: 3,
  [*Symbol*], [*Name*], [*Examples*],
  [$NN$], [Natural numbers], [$0, 1, 2, 3, dots$],
  [$ZZ$], [Integers], [$dots, -2, -1, 0, 1, 2, dots$],
  [$QQ$], [Rationals], [$1\/2, -3\/4, 7$],
  [$RR$], [Reals], [$pi, sqrt(2), -1.5$],
  [$CC$], [Complex numbers], [$3 + 2i, -i$],
)

There is also a way of displaying an empty set - $emptyset$ or ${}$

In this set $B = { 2, {3, 4}, emptyset }$ is 3 an element of $B$?

One could also write $3 in B ?$ to pose this question

*Response*: No, 3 is an element of the nested set

$x in A$ means $x$ is an element of $A$

However, $A subset B$ means $A$ is a subset or qual to $B$

Some more questions:

- ${2, 1} subset A$?
- $emptyset subset A$?

Some more set syntax:

- $A union B$ = { 6, 1, 2, 0, {3, 4}, emptyset }
- $A inter B$ = { 2 }
- $A - B$ = { 6, 1, 0 }
- $ n in NN | n "is prime"$

==== Tuples

#definition[
  A Tuple is an ordered list of elements, allows duplicate elements, and uses ($dots$) instead of {$dots$}

These are not the same: $(6, 1, 2, 0) eq.not (6, 1, 2, 0, 0) eq.not (2, 1, 6, 0)$
]

==== Axioms

#definition[
  An Axiom is a proposition we assume is true
]

*Euclid's Parallel Postulate* : for every point $p$ and line $l$ with $p in.not l$, $exists$ a unique line $l'$ through $p$ parallel to $l$

Axioms are choices, you assume them, and different assumptions lead to different but internally consistent systems. Euclid's postulate gives you flat geometry, rejecting it gives you spherical or hyperbolic geometry, and none of them is "wrong.

#theorem(title: "Gödel's Incompleteness Theorem")[
  Any consistent, sufficiently complex axiomatic system (like arithmetic) is incomplete
  ]
