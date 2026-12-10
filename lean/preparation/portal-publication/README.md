# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kagey’s modulo-ten conjecture for no-leaf subgraphs of the 3 × n grid (OEIS A301976)

## Original statement

    For each positive integer $n$, let $G_n$ be the grid graph with $3$ rows and $n$ columns, with edges between horizontally or vertically adjacent grid points. Let $a(n)$ be the number of spanning subgraphs of $G_n$ in which every vertex has degree different from $1$. Kagey conjectured that for every integer $n>2$,
    $$a(n)\equiv 3\pmod{10}.$$

## Source or original work

    Peter Kagey, “Number of no-leaf subgraphs of the 3 X n grid,” The On-Line Encyclopedia of Integer Sequences, A301976 (2018). COMMENTS (%C), “Conjecture: a(n) mod 10 = 3 for n > 2.” The NAME and EXAMPLE identify the count. OFFSET starts the sequence at 1.

## Definitions and assumptions

    All $3n$ grid vertices are retained. The choice is a subset of the grid edges, so isolated vertices are allowed.
