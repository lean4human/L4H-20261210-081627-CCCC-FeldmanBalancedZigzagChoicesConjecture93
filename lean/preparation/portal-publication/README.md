# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Feldman’s Conjecture 9.3 on balanced zigzag choices

## Original statement

    For each integer $t\ge 2$, let $a(t)$ be the number of balanced zigzag choice functions defined below. Feldman’s Conjecture 9.3 gives the following recurrences, with the initial value from the paper.
    
    $$
    \begin{aligned}
    a(2)&=4,\\
    a(2r)&=4a(2r-1) && (r\in\mathbb{N},\ r\ge 2),\\
    (2r)a(2r+1)&=6(2r-1)a(2r) && (r\in\mathbb{N},\ r\ge 1).
    \end{aligned}
    $$

## Source or original work

    David Victor Feldman, The Missing Zigzag: Cycles of Semitone Trichords and a Conservation Law in Equal Temperament, arXiv:2609.26114v1 (2026). §9, Conjecture 9.3, p. 16. The recurrences and the initial value a(2) = 4 are in the same paragraph. The six forms are in §5, Equation (2), p. 9. The zigzag labels at k = 2 and the balance condition are in §5, p. 10, immediately before and in Definition 5.1.

## Definitions and assumptions

    Set $n=3t$ and work in $\mathbb{Z}/n\mathbb{Z}$. For each integer $k$ with $2\le k\le n-2$, choose one of the six labelled forms of the transposition class of $\{0,1,k\}$. Read each ordered pair as an edge from its first entry to its second.
    
    $$
    \begin{aligned}
    \mathrm{I}&=(1,k-1), &\mathrm{II}&=(k,1-k), &\mathrm{III}&=(-1,k),\\
    \mathrm{IV}&=(k-1,-k), &\mathrm{V}&=(-k,1), &\mathrm{VI}&=(1-k,-1).
    \end{aligned}
    $$
    
    At $k=2$ the zigzag forms are precisely II, III, IV and V. A choice function records the label chosen at each $k$, so labels with coincident endpoint pairs count separately. The balance condition requires that at every nonzero residue the number of outgoing chosen edges equals the number of incoming chosen edges. Balance is the sole global condition on the choices.
