# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is Cloitre’s V-toothpick density constant rational?

## Original statement

    For each integer $r\geq 1$, consider the finite cone
    $$
    K_r=\{(p,x,y):p\in\{0,1\},\ x,y\in\mathbb{Z}_{\geq 0},\ 2x+y+p<r\}.
    $$
    Write $A(x,y)=(0,x,y)$ and $B(x,y)=(1,x,y)$. In the honeycomb graph, the neighbors of $A(x,y)$ are $B(x,y)$, $B(x-1,y)$ and $B(x,y-1)$. Use the induced graph on $K_r$.
    
    Start with $A(0,0)$ born at time zero and all other vertices intact. At each step, the vertices born at the preceding time simultaneously send one proposal to each neighbor in the cone. An intact vertex receiving exactly one proposal is born. An intact vertex receiving at least two is blocked. A born or blocked vertex ignores all later proposals. Let $c_r$ count all born vertices, including the seed, so $c_r=C_r(1)$ for the cone birth polynomial $C_r$. Equation Twenty-Five gives the density constant by the absolutely convergent series
    $$
    \kappa=\frac56-\frac16\sum_{k=1}^{\infty}\frac{c_{2^k}-c_{2^k-1}}{4^k}.
    $$
    Does there exist a rational number $q\in\mathbb{Q}$ whose image in $\mathbb{R}$ equals $\kappa$?

## Source or original work

    Benoît Cloitre, On the V-toothpick sequence, Section Nine, page thirty, paragraph beginning with the series of Theorem Twenty-Five.

## Definitions and assumptions

    The honeycomb graph, finite cone growth and real series are fixed as in the statement. The question has no additional hypotheses.
