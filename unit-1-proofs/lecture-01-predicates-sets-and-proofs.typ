#import "/templates/session-notes.typ": *

#show: session.with(
  session: 1,
  title: "Predicates, Sets, and Proofs",
)

=== _Lecture Notes_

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
  $and$ means 'and' (logical AND) \
  $or$ means 'or' (logical OR) \
  $xor$ means 'exclusive or' (XOR) \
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

#note[
  $arrow.r$ means 'implies' (if ... then ...) \
]

An *implication* is a statement of the form "if A then B", written $A arrow.r B$

#table(
  columns: 3,
  [$A$], [$B$], [$A arrow.r B$],
  [T], [T], [T],
  [T], [F], [F],
  [F], [T], [T],
  [F], [F], [T],
)

#note[
  *False Hypotheses (Vacuous Truth)* \
  An implication $A arrow.r B$ is considered *true* whenever the hypothesis ($A$) is false, regardless of whether $B$ is true or false 
  
  Unlike everyday English, mathematical implications do not require a causal connection between $A$ and $B$. The statement "If pigs fly, then $2+2=4$" is mathematically True simply because the hypothesis is false. The only time an implication is False is when a True hypothesis leads to a False conclusion
]

From any implication, we can derive two related statements:

- *Converse*: $B arrow.r A$ - flip the direction
- *Contrapositive*: $not B arrow.r not A$ - flip the direction and negate both sides

The contrapositive is logically equivalent to the original implication — if one is true, so is the other. The converse is *not* equivalent; it may be true or false independently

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

  The "contra-" prefix means the same thing in both contexts: reversal of direction. Function inputs are contravariant (they flip), outputs are covariant (they preserve) - the same structure as implication vs. contrapositive
]

==== Sets

#definition[
  A *Set* is a collection of objects, order doesn't matter, and no values repeat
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

#note[
  $subset$ means 'is a subset of or equal to' \
  $emptyset$ means 'empty set' \
  $union$ means 'union' (elements in either set) \
  $inter$ means 'intersection' (elements in both sets) \
  $|$ means 'such that' (in set-builder notation) \
]

Some more set syntax:

- $A union B$ = { 6, 1, 2, 0, {3, 4}, emptyset }
- $A inter B$ = { 2 }
- $A - B$ = { 6, 1, 0 }
- $ n in NN | n "is prime"$

==== Tuples

#definition[
  A *Tuple* is an ordered list of elements, allows duplicate elements, and uses ($dots$) instead of {$dots$}

These are not the same: $(6, 1, 2, 0) eq.not (6, 1, 2, 0, 0) eq.not (2, 1, 6, 0)$
]

#note[
  $eq.not$ means 'not equal to' \
]

==== Axioms

#definition[
  An *Axiom* is a proposition we assume is true
]

#note[
  $in.not$ means 'not in' (not an element of) \
  $exists$ means 'there exists' \
  $'$ means 'prime' (used to denote a related variable, or the next state in formal methods)
]

*Euclid's Parallel Postulate* : for every point $p$ and line $l$ with $p in.not l$, $exists$ a unique line $l'$ through $p$ parallel to $l$

#note[
  *Prime Symbol vs. Prime Numbers* \
  The typographic prime symbol ($'$) has no relation to prime numbers (like 2, 3, 5). In mathematics and formal specification languages (like Quint or TLA+), the prime symbol is used as a "next-state operator". For example, $x'$ means "the value of variable $x$ in the next time step"
]

Axioms are choices, you assume them, and different assumptions lead to different but internally consistent systems. Euclid's postulate gives you flat geometry, rejecting it gives you spherical or hyperbolic geometry, and none of them is "wrong"

#theorem(title: "Gödel's Incompleteness Theorem")[
  Any consistent, sufficiently complex axiomatic system (like arithmetic) is incomplete
  ]

==== Mathematical Notation Conventions

Discrete math often describes large (or infinite) collections of things, how they relate to each other, and how they change over time. To avoid running out of letters, mathematicians rely heavily on subscripts and superscripts

*Subscripts for Sequences and Time (The "Index")* \
Subscripts are commonly used as an index (like an array in programming) to track a sequence of items or states over time
- *Time/States:* $q_0$ is the start state, $q_1$ is step 1, $q_n$ is the current step, and $q_{n+1}$ is the next step
- *Lists/Sets:* For a set of $k$ different elements, they are often named $x_1, x_2, x_3, dots, x_k$
- *Tags/Categories:* A subscript can tag what category a variable belongs to (e.g., $x_A$ might represent an element specifically from set $A$)

*Superscripts for Operations and Structures* \
While a superscript often means an exponent ($x^2$), in discrete math and formal languages, it is frequently repurposed to represent specific operations or structures
- *Strings:* $0^n$ does not mean "zero to the power of n". In formal languages, it often means "a string of $n$ zeroes in a row" (e.g., $0^3 = 000$)
- *Functions/Relations:* $R^(-1)$ often represents the *inverse* of a relation or function $R$

==== Additional Definitions

#definition[
  A *Theorem* is an important true proposition that has been proved
]

#definition[
  A *Lemma* is a preliminary proposition useful for proving later propositions
]

#definition[
  A *Corollary* is a proposition that follows in just a few logical steps from a theorem
]


=== _Textbook Notes_

==== Logical Deductions

#definition[
  *Logical Deductions, or Inference Rules* are used to prove new propositions using previously proved ones
]

A fundamental inference rule is _modus ponens_, this rule says that a proof of $P$ together with a proof that $P "implies" Q$ is a proof of $Q$

$
  (P, quad P #sc[IMPLIES] Q) / Q
$

When the statements above the line, called *Antecedents* are proved, then we can consider the statement below the line, called the *Conclusion* or *Consequent*, to also be proved

There are many other natural, sound inference rules, for example:

$
  (P #sc[IMPLIES] Q, quad Q #sc[IMPLIES] R) / (P #sc[IMPLIES] R)
$

$
  ( #sc[NOT]P, #sc[IMPLIES] #sc[NOT]Q) / (Q #sc[IMPLIES] P)
$

Each step in a proof should be clear and logical, in particular, you should state what previously proved facts are used to derive each new conclusion

==== Proving an Implication

Propositions of the form "If $P$, then $Q$" are called *Implications*, this is often rephrased as $P #sc[IMPLIES] Q$

#example[
  *Claim*: If $n$ is even, then $n^2$ is even

  #proof[
    Assume $n$ is even. Then $n = 2k$ for some integer $k$ \
    $n^2 = (2k)^2 = 4k^2 = 2(2k^2)$ \
    Since $2k^2$ is an integer, $n^2$ is even
  ]
]

==== Proof by Cases

#definition[
  *Proof by Cases* is a proof strategy where a complicated proof is broken into exhaustive cases, each proved separately
]

#example[
  *Theorem*: In every group of 6 people, either 3 of them are mutual strangers or 3 of them are mutual acquaintances

  #proof[
    Let $x$ be one of the 6 people. There are 5 other people, and each either met $x$ or did not. By the pigeonhole principle, at least 3 people fall into one of these two categories

    *Case 1*: Suppose that at least 3 people did meet $x$

    *Case 1.1*: No pair among those people met each other. Then these people are a group of at least 3 strangers \
    *Case 1.2*: Some pair among those people have met each other. Then that pair, together with $x$, form a club of 3 people

    This implies that the theorem holds in Case 1

    *Case 2*: Suppose that at least 3 people did not meet $x$

    *Case 2.1*: Every pair among those people met each other. Then these people are a club of at least 3 people \
    *Case 2.2*: Some pair among those people have not met each other. Then that pair, together with $x$, form a group of 3 strangers

    This implies that the theorem holds in Case 2

    Since one of these two cases must hold, the theorem is proved
  ]
]
