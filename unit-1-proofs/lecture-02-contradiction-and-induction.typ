#import "/templates/session-notes.typ": *

#show: session.with(
  session: 2,
  title: "Contradiction and Induction",
)

=== _Lecture Notes_

#note[
  $:=$ means 'is defined to be' (or 'is equal by definition') \
  $sum$ means 'sum' (Sigma, used for arithmetic looping)
]

*Loops: Logic vs. Arithmetic ($forall$ vs $sum$)* \
Both symbols represent looping over a set, but they output completely different types of answers:
- *$forall$ (For All):* A giant logical `AND`. It asks a Yes/No question for every item and outputs a single boolean (*True* or *False*)
  - Programming Equivalent: `all()` in Python
  - Example: $forall x in {1, 2, 3} . x < 10$
- *$sum$ (Sigma):* A giant arithmetic `+`. It calculates a numerical value for every item and adds them up. It outputs a *Number*
  - Programming Equivalent: `sum()` in Python
  - Example: $sum_(x in {1, 2, 3}) x^2$

#definition[
  An *Inference Rule* is a rule for combining true propositions to form other true propositions
]

$
  #strike[Modus Ponens] quad "if" (P " and " (P arrow.r Q)) \
  "then" Q
$

==== Proof Templates

#theorem(title: "Proving an Implication")[
  $P arrow.r Q$
]
#proof[
  Assume $P$. Then $Q$ is true b/c $square$
]

#theorem(title: "Proving There Exists")[
  $exists x in S . P(x)$
]
#proof[
  Choose $x = square$. Then $x in S$ b/c $square$ and $P(x)$ is true b/c $square$
]

#theorem(title: "Proving For All")[
  $forall x in S . P(x)$
]
#proof[
  Suppose $x$ is generic elt of $S$. Then $P(x)$ is true b/c $square$
]

#theorem(title: "Proof by Contrapositive")[
  $P arrow.r Q$
]
#proof[
  Proof by contrapositive, so assume $Q$ is false. Then $P$ is false b/c $square$
]

#theorem(title: "Proof by Contradiction")[
  $P$
]
#proof[
  For sake of contradiction, assume $P$ is false. $dots.c$ Then $R$ is both true and false, contradiction. (So our assumption is wrong, so $P$ is true)
]

#theorem(title: "Proving If and Only If (IFF)")[
  $P arrow.l.r.double Q$
]
#proof[
  You must prove both directions separately: \
  1. *Forward ($P arrow.r Q$):* Assume $P$. Show $Q$ \
  2. *Backward ($Q arrow.r P$):* Assume $Q$. Show $P$
]

==== Proof Outlines

#theorem[
  $exists n in NN (n >= 10 "and" "isprime"(n))$
]

How can we write a proof for this, in particular for 'exists'

Proof Outline: We'll show $n = square$ works, this $n$ is in $NN$ for [reasons], and $n$ is prime becuase [reasons]

*Proving 'There Exists'*:
- Use _Proof by Construction_
- To prove that something exists, you don't need to check every number in the universe, you just have to find *one single example that works and show it*

#theorem[
  $exists x in S. P(x)$ \
  There exists some $x$ in set $S$ such that $P(x)$ is true
]

1. Choose $x = square$ (magic number)
2. $"Then" x in S "because" square$ (briefly prove your example is actually in the allowed set)
3. $"and" P(x) "is true because" square$ (plug your number into the formula and show that it works)

*Proving 'For All'*:
- Use _Generalization_
- This is much harder, you can't just pick $x = 5$, show that it works and say "see?", you have to prove it literally for every case, but since you can't check infinite numbers you have to use a trick

#theorem[
  $forall x in S. P(x)$ \
  For every $x$ in set $S$ such that $P(x)$ is true
]

1. Suppose $x$ is a generic element of $S$ (this is the magic phrase, you just assume a number, there's no special properties other than it belongs to $S$)
2. Then $P(x)$ is true because $square$ (You use pure algebra and logic to manipulate that generic $x$ until you prove the formula is true, because you never assumed $x$ was a specific number like 5, your algebra guarentees it works for any number someone might plug in)

#note[
  $qed$ is a way to end a proof
]

=== _Textbook Notes_
