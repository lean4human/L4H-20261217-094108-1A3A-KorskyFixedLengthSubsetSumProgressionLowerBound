# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Korsky’s lower bound for the progression-free subset-sum threshold at fixed length

## Original statement

    For a set of generators $A$, let $H(A)$ be the set of its subset sums, including the empty sum $0$.
    
    $$
    H(A)=\left\{\sum_{a\in B}a:B\subseteq A\right\}.
    $$
    
    Let $g_k(n)$ be the least positive integer $N$ for which some allowed set $A$ has $H(A)$ free of nonconstant $k$-term arithmetic progressions. Set
    
    $$
    d_k=\frac{k-1}{k-2},\qquad \lambda_k=\log_2(d_k).
    $$
    
    For each fixed $k\ge 4$, there exist a real constant $c>0$ and a positive integer $n_0$, which may depend on $k$, such that for every integer $n\ge n_0$,
    
    $$
    g_k(n)\ge c\,d_k^n n^{-\lambda_k}.
    $$

## Source or original work

    Samuel Korsky, Arithmetic Progression-Free Subset-Sum Sets, arXiv:2606.24139v1, posted 23 June 2026. arXiv:2606.24139v1, printed p. 2, Theorem 1.2, inequality (1.6). The parameters are in (1.5), and the proof is in Section 5 on printed p. 11.

## Definitions and assumptions

    Let $k\ge 4$ be an integer. For positive integers $n$ and $N$, the generators form an $n$-element set $A\subseteq\{1,\ldots,N\}$ of distinct positive integers. A nonconstant $k$-term arithmetic progression in the subset sums can be written in increasing order as $x+ih$ for $0\le i<k$, with integers $x\ge 0$ and $h>0$.
