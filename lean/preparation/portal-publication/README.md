# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Alghafri–Dossou-Olory Conjecture 51 on connected induced sets containing all marked vertices

## Original statement

    Let $B$ be any finite simple undirected 2-connected graph of order $k$, and let $S\subseteq V(B)$ be any set of $\ell\ge 1$ marked vertices. The conjecture asserts
    
    $$
    N(B)_S \ge 1+\mu_\ell(k-\ell).
    $$

## Source or original work

    Ahmed Alghafri and Audace A. V. Dossou-Olory, Graphs with a given number of cut vertices and the fewest connected induced subgraphs, arXiv:2612.00029v1, 22 November 2026. §8.3, PDF p. 38, Conjecture 51 and the definition of the gap minimum immediately before it.

## Definitions and assumptions

    The graph $B$ is connected, has $k\ge 3$ vertices, and remains connected after deletion of any one vertex. $N(B)_S$ counts the vertex subsets $A$ with $S\subseteq A\subseteq V(B)$ for which $B[A]$ is connected.
    
    For integers $\ell\ge 1$ and $m\ge 0$, define the minimum total triangular cost by
    
    $$
    \mu_\ell(m)=\min_{\substack{g_1,\ldots,g_\ell\in\mathbb Z_{\ge 0}\\ \sum_{i=1}^{\ell}g_i=m}}
    \sum_{i=1}^{\ell}\binom{g_i+1}{2}.
    $$
