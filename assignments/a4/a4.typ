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
#v(12pt)
*$Gamma_2$ is inconsistent.*

*Justification:* Suppose for the sake of contradiction that $Gamma_2$ is satisfiable, so there exists a domain $D$ and a valuation $v$ under which all four formulas in $Gamma_2$ evaluate to $1$:

1. From $exists x_1 exists x_2 (P(x_1) and P(x_2) and not (x_1 approx x_2))$, there exist elements $a_1, a_2 in D$ such that $P(a_1)^v = 1$, $P(a_2)^v = 1$, and $a_1 != a_2$.
2. From $exists x_1 exists x_2 (Q(x_1) and Q(x_2) and not (x_1 approx x_2))$, there exist elements $b_1, b_2 in D$ such that $Q(b_1)^v = 1$, $Q(b_2)^v = 1$, and $b_1 != b_2$.
3. From $forall x (P(x) -> not Q(x))$, since $P(a_1)^v = 1$ and $P(a_2)^v = 1$, it follows that $Q(a_1)^v = 0$ and $Q(a_2)^v = 0$.
4. Because $Q(b_1)^v = Q(b_2)^v = 1$ while $Q(a_1)^v = Q(a_2)^v = 0$, neither $b_1$ nor $b_2$ can be equal to $a_1$ or $a_2$. Hence $a_1, a_2, b_1, b_2$ are four pairwise distinct elements in $D$:
   $ a_1 != a_2, quad b_1 != b_2, quad a_1 != b_1, quad a_1 != b_2, quad a_2 != b_1, quad a_2 != b_2 $
5. Instantiating the fourth formula
   $ forall x_1 forall x_2 forall x_3 forall x_4 ((x_1 approx x_2) or (x_2 approx x_3) or (x_3 approx x_4) or (x_1 approx x_3) or (x_1 approx x_4) or (x_2 approx x_4)) $
   with $x_1 = a_1$, $x_2 = a_2$, $x_3 = b_1$, and $x_4 = b_2$, every disjunct evaluates to $0$, so the entire formula evaluates to $0$, contradicting that $v$ satisfies $Gamma_2$.

Therefore, no valuation that satisfies $Gamma_2$, meaning $Gamma_2$ is unsatisfiable. By the completeness theorem it is inconsistent.

#pagebreak()

= Question 3


#v(12pt)
== (a)
#v(12pt)

#v(12pt)
== (b)
#v(12pt)

#v(12pt)
== (c)
#v(12pt)

#pagebreak()

= Question 4
#v(12pt)



Let $sum$ = ${P_1, P_2}$ where\

$P_1 =  exists x (Q(x) and forall y (P(y) -> R(x,y)))$\

$P_2 =  forall x (P(x) -> forall y(Q(y) and S(y) -> not R(y,x)))$\

#v(12pt)

We want to prove \

$ sum tack.r exists x P(x) -> exists x not S(x)$\

#v(12pt)

Let $ sum prime=sum$

 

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

*Premise 1:* \ (no universal quantifiers to eliminate)  \
$P(b) and not Q(b, a)$

*Premise 2:*\
(drop    $forall y$)\
$P(c) and (not P(y) or not R(c, y) or Q(y, a))$


*Negated Conclusion:* \
(drop    $forall y$ and $forall x$)\
$not P(x) or not P(y) or R(x, y) $

#v(12pt)
== (iv)
#v(12pt)

*Premise 1:* \
$P(b) and not Q(b, a)$

Clauses: ${P(b)}, {not Q(b, a)}$

*Premise 2:*\
$P(c) and (not P(y) or not R(c, y) or Q(y, a))$

Clauses: ${P(c)}, {not P(y), not R(c, y), Q(y, a)}$

*Negated Conclusion:* \
$not P(x) or not P(y) or R(x, y) $

Clauses: ${not P(x), not P(y), R(x, y)}$


#v(12pt)
== (v)
#v(12pt)
1. $P(b)$ (from premise 1)
2. $not Q(b, a)$ (from premise 1)
3. $P(c)$ (from premise 2)
4. $not P(y) or not R(c, y) or Q(y, a)$ (from premise 2)
5. $not P(u) or not P(v) or R(u, v)$ (from negation of conclusion)
6. $not P(b) or not R(c, b) or Q(b, a)$ (4 with $y := b$)
7. $not P(b) or not R(c, b)$ (Resolve 2 and 6)
8. $not R(c, b)$ (Resolve 1 and 7)
9. $not P(c) or not P(b) or R(c, b)$ (5 with $u := c$, $v := b$)
10. $not P(c) or not P(b)$ (Resolve 8 and 9)
11. $not P(b)$ (Resolve 3 and 10)
12. $square$ (Resolve 1 and 11)