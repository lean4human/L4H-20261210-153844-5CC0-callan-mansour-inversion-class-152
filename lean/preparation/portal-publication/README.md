# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Callan–Mansour Class 152 inversion sequence conjecture

## Original statement

    For $m \ge 0$ let $\mathrm{Av}_m(B)$ be the set of inversion sequences with $m$ entries that avoid every pattern in $B$. Prove that the Class 152 equality holds for every $m \ge 0$.
    
    $$|\mathrm{Av}_m(\{010,100,102,210\})| = |\mathrm{Av}_m(\{011,201,210\})|.$$

## Source or original work

    David Callan and Toufik Mansour, Inversion Sequences Avoiding Quadruple Length-3 Patterns, Integers 23 (2023), #A78, DOI 10.5281/zenodo.8399694, §1, p. 2, Conjecture 1, Class 152.

## Definitions and assumptions

    An inversion sequence with $m$ entries is a word $e_0,\ldots,e_{m-1}$ of integers with $0 \le e_i \le i$ for every $0 \le i < m$. A pattern occurs if some subsequence of three entries at strictly increasing positions has the same strict comparisons and equalities as the three digits of the pattern. For a nonempty word, the paper writes $n=m-1$ for the last index. At $m=0$ both avoidance sets consist of the empty word.
