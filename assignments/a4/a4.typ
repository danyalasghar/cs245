#set page(
  paper: "us-letter",
  margin: (top: 2cm, bottom: 1.5cm, left: 2cm, right: 2cm),
)

#set text(
  font: "New Computer Modern",
  size: 11pt,
  lang: "en",
)

#set par(justify: true, leading: 0.65em)

#show math.equation.where(block: true): set align(left)

#align(center)[
  #text(16pt, weight: "bold")[CS 245 Assignment 3 Solutions] \
  #v(2pt)
  #text(13pt)[Danyal Asghar] \
]

#v(0.5em)
#line(length: 100%, stroke: 0.5pt + luma(150))
#v(1em)

= Question 1

== (a)
#v(12pt)
*Classification*: Term

*Justification*: Oscar is simply a constant symbol representing a specific individual in the domain of people, and does not assert any truth value

#v(12pt)
== (b)
#v(12pt)
*Classification*: Atomic Formula, Formula

*Justification*: A binary predicate which can be translated as Older$(x,y)$ is being applied to two variable terms without any logical connectives, making it an atomic formula (and therefore a regular formula). It is not a sentence as $x$ and $y$ are free variables

#v(12pt)
== (c)
#v(12pt)
*Classification*: Term

*Justification*: This expression is describing a specific individual in the domain of people

#v(12pt)
== (d)
#v(12pt)
*Classification*: Formula, Sentence (Closed Formula)

*Justification*: This expression can be translated to a well formed formula $ forall x (("Girl"(x) and "InSameClass"(x, "oscar")) -> "Likes"("oscar", x)) $ It is not atomic due to the connectives and quantifier. Since the only freevariable $x$ is bound by $forall x$, it is a sentence.

#v(12pt)
== (e)
#v(12pt)
*Classification*: Formula, Sentence (Closed Formula)

*Justification*: This expression can be translated to a well formed formula $ "Student"("Oscar") and "LikesMath"("Oscar") and "Student"("Miriam") and "LikesMath"("Miriam") $ It is not atomic due to the connectives and quantifier. Since it only contains constants and zero free variables, it is a sentence.

#v(12pt)
== (f)
#v(12pt)
*Classification*: None of the above

*Justification*: In the domain of integers, any function must map $ZZ -> ZZ$. However, the square root function may produce non-integer outputs  such as irrational numbers and complex numbers. Thus this expression is not valid.
#v(12pt)
== (g)
#v(12pt)
*Classification*: Atomic Formula, Formula, Sentence (Closed Formula)

*Justification*: The binary predicate $>$ is applied to two constant terms without any logical connectives, making this expression an atomic formula (and therefore a regular formula). Since there are no variables at all (meaning no free variables), this expression is a sentence. 

#v(12pt)
== (h)
#v(12pt)
*Classification*: None of the above

*Justification*: This expression is ill-formed. The logical connective $and$ can only join two formulas, whereas $x$ and $y$ are terms that do not assert any truth value. Furthermore, the binary predicate $>$ requires two terms as arguments, not a formula.

#v(12pt)
== (i)
#v(12pt)
*Classification*: None of the above

*Justification*: This expression is ill-formed. The formula $y <z$ is placed as the second argument of the outer $<$ predicate, which is illegal as the predicate requires two terms as arguments, not a formula.

#v(12pt)
== (j)
#v(12pt)
*Classification*: Formula, Sentence (Closed Formula)

*Justification*: Inside the quantifier is a binary predicate with two terms, forming an atomic formula. However, the quantifier itself turns the  expression overall into a compound formula, not an atomic one. Since the only freevariable $x$ is bound by $forall x$, it is a sentence.


#pagebreak()

= Question 2

== (a)
== (b)


#pagebreak()

= Question 3


#v(12pt)
== (a)
#v(12pt)

- Premise 1: $not N arrow L$
  - Clause: $N or L$

- Premise 2: $N arrow (not S and not J)$
  - Clauses: $not N or not S$, $not N or not J$

- Premise 3: $not S arrow T$
  - Clause: $S or T$

- Premise 4: $L arrow (not T and not M)$
  - Clauses: $not L or not T$, $not L or not M$

- Premise 5: $S arrow not J$
  - Clause: $not S or not J$

- Premise 6: $not M arrow J$
  - Clause: $M or J$

- Negation of Conclusion: $not (T and M)$
  - Clause: $not T or not M$

#v(12pt)
== (b)
#v(12pt)

#table(
  columns: (auto, 1fr, 2fr, 2fr),
  stroke: none,
  align: (left, left, left, left),
  [1.], [$N or L$], [Premise], [],
  [2.], [$not N or not S$], [Premise], [],
  [3.], [$not N or not J$], [Premise], [],
  [4.], [$S or T$], [Premise], [],
  [5.], [$not L or not T$], [Premise], [],
  [6.], [$not L or not M$], [Premise], [],
  [7.], [$not S or not J$], [Premise], [],
  [8.], [$M or J$], [Premise], [],
  [9.], [$not T or not M$], [Negation of conclusion], [$Sigma = {9}$],
  [10.], [$not T or J$], [Resolvent of 9, 8], [$Sigma = {9, 10}$],
  [11.], [$S or J$], [Resolvent of 10, 4], [$Sigma = {9, 10, 11}$],
  [12.], [$not J$], [Resolvent of 11, 7], [$Sigma = {9, 10, 11, 12}$],
  [13.], [$not T$], [Resolvent of 10, 12], [$Sigma = {9, 10, 11, 12, 13}$],
  [14.], [$S$], [Resolvent of 13, 4], [$Sigma = {9, dots, 14}$],
  [15.], [$not N$], [Resolvent of 14, 2], [$Sigma = {9, dots, 15}$],
  [16.], [$L$], [Resolvent of 15, 1], [$Sigma = {9, dots, 16}$],
  [17.], [$not M$], [Resolvent of 16, 6], [$Sigma = {9, dots, 17}$],
  [18.], [$J$], [Resolvent of 17, 8], [$Sigma = {9, dots, 18}$],
  [19.], [$bot$], [Resolvent of 18, 12], [$Sigma = {9, dots, 19}$],
)

#v(12pt)
== (c)
#v(12pt)

The resolution procedure with the set-of-support strategy successfully derived the empty clause (contradiction $square$) from the premises and the negation of the conclusion. Because resolution refutation is sound and refutation complete, deriving $square$ shows that the premise clauses along with the negated conclusion form an unsatisfiable set. This proves that no truth assignment can make all premises true while making the conclusion false; therefore, the conclusion is a tautological consequence of the premises, and the argument is valid.

#pagebreak()

= Question 4

#v(12pt)
== (a)
#v(12pt)
$
  S_1 =
  {P, not Q, not R, S, not T}, {not Q}, {P, not R, not S}, {Q, R, not S}, {P, not Q, R, S, not T}, {not P, not Q, not S, not T}, \
  {P, not Q, R, not T}, {Q, not R, S, T}, {not P, S}, {P, not Q, R, S}, {P, not Q, T}
$
#v(12pt)

*Elim P*

$
  T_1 =
  {P, not Q, not R, S, not T}^1, {P, not R, not S}^2, {P, not Q, R, S, not T}^3,
  {not P, not Q, not S, not T}^4, {P, not Q, R, not T}^5, \ {not P, S}^6, {P, not Q, R, S}^7, {P, not Q, T}^8
$

$
  U_1 =
  {not Q, not R, S, not T}^(1,6), {not Q, not R, not S, not T}^(2,4), {not Q, R, S, not T}^(3,6), {not Q, R, not S, not T}^(4,5), {not Q, R, S, not T}^(5,6), \
  {not Q, R, S}^(6,7), \{not Q, S, T}^(6,8)
$

$
  S_2 = (S_1 - T_1) union U_1 = {not Q}, {Q, R, not S}, {Q, not R, S, T}, {not Q, not R, S, not T}, {not Q, not R, not S, not T}, \
  {not Q, R, S, not T}, {not Q, R, not S, not T}, {not Q, R, S}, {not Q, S, T}
$
#v(12pt)


*Elim Q*

$
  T_2 =
  {not Q}^1, {Q, R, not S}^2, {Q, not R, S, T}^3, {not Q, not R, S, not T}^4, {not Q, not R, not S, not T}^5, {not Q, R, S, not T}^6,\ {not Q, R, not S, not T}^7, \{not Q, R, S}^8, {not Q, S, T}^9
$

$
  U_2 =
  {R, not S}^(1,2), {not R, S, T}^(1,3), {R, not S, not T}^(2,7), {not R, S, not T}^(3,4),{not R, S, T}^(3,9)
$

$
  S_3 = (S_2 - T_2) union U_2 =
  {R, not S}, {not R, S, T}, {R, not S, not T}, {not R, S, not T}
$
#v(12pt)

*Elim R*

$
  T_3 =
  {R, not S}^1, {not R, S, T}^2, {R, not S, not T}^3, {not R, S, not T}^4
$

$ U_3 = emptyset $

$ S_4 = (S_3 - T_3) union U_3 = emptyset $

#v(12pt)
== (b)
#v(12pt)

In resolution refutation, an argument is valid if and only if the union of its premises and the negation of its conclusion is unsatisfiable (resolves to the empty clause $square$).
Here, the DPP finished with $S_4 = emptyset$ without deriving $square$, proving that the clause set is satisfiable. This means there is a truth assignment in which all original premises evaluate to true while the conclusion evaluates to false, providing a counterexample that renders the argument invalid.

#pagebreak()

= Question 5
#v(12pt)
Premise 1 ($F_1$): $ exists x (P(x) and not Q(x, a))$\
Premise 2 ($F_2$): $ exists x (P(x) and forall y (P(y) and R(x, y) -> Q(y, a)))$\
Negated Conclusion ($F_3$): $ not exists x exists y (P(x) and P(y) and not R(x, y))$



== (i)
#v(12pt)

*Premise 1:* Already in PNF
#v(12pt)

*Premise 2:* \
$ exists x (P(x) and forall y (P(y) and R(x, y) -> Q(y, a)))$\

Eliminate $ ->$\
$ exists x (P(x) and forall y (not(P(y) and R(x, y)) or Q(y, a)))$\

Apply De Morgans Law\
$ exists x (P(x) and forall y (not P(y) or not R(x, y) or Q(y, a))$\

Move $forall y$ Outside\
$ exists x forall y (P(x) and (not P(y) or not R(x, y) or Q(y, a))$\

#v(12pt)
*Negated Conclusion:*\
$ not exists x exists y (P(x) and P(y) and not R(x, y))$\

Move Negations Inward:\
$ forall x forall y not(P(x) and P(y) and not R(x, y))$\

Apply De Morgans Law\
$ forall x forall y (not P(x) or not P(y) or R(x, y))$\



#v(12pt)
== (ii)
#v(12pt)
*Premise 1:* \
(replace $exists x$ with Skolem constant $b$) \
$P(b) and not Q(b, a)$

*Premise 2:*
\ (replace $exists x$ with Skolem constant $c$) \
$forall y (P(c) and (not P(y) or not R(c, y) or Q(y, a)))$

*Negated Conclusion:* \
(already $exists$-free)\
$forall x forall y (not P(x) or not P(y) or R(x, y))$

#v(12pt)
== (iii)
#v(12pt)

#v(12pt)
== (iv)
#v(12pt)

#v(12pt)
== (v)
#v(12pt)