# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Silveira and Contreras Rojas’s Problem 3.14 on completeness of the full generalized power graph of a finite group

## Original statement

    Let $G$ be a finite group. The full generalized power graph $\mathcal{P}_{\bullet}(G)$ has vertex set $G$. Two distinct elements $x,y\in G$ are adjacent if and only if, for some integer $k\geq 1$ and some $g_1,\ldots,g_k\in G$, either
    $$
    y=(g_1^{-1}xg_1)\cdots(g_k^{-1}xg_k)
    \quad\text{or}\quad
    x=(g_1^{-1}yg_1)\cdots(g_k^{-1}yg_k).
    $$
    
    Characterize when $\mathcal{P}_{\bullet}(G)$ is complete. Is it complete if and only if every pair of normal subgroups $N,M\trianglelefteq G$ satisfies $N\subseteq M$ or $M\subseteq N$?

## Source or original work

    Danilo Silveira and Yerko Contreras Rojas, Generalized Power Graph of a group, arXiv:2611.17525v1 (12 November 2026). DOI 10.48550/arXiv.2611.17525. §3, Problem 3.14, printed and PDF p. 8, immediately before §4. The full graph is defined in §1, printed and PDF p. 1.

## Definitions and assumptions

    The group may be trivial. The identity is a vertex, and the graph is undirected. Completeness means that every two distinct vertices are adjacent. The product is taken in the displayed order.
