# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do bracelet conditions imply unistochasticity for circulant bistochastic matrices in dimensions greater than four?

## Original statement

    For every integer dimension $d>4$, let $B$ be a real $d\times d$ circulant bistochastic matrix that satisfies both the column and row bracelet conditions. Must there exist a complex unitary matrix $U$ with $B_{jk}=|U_{jk}|^2$ for every $j,k$?
    
    Equivalently, is $\mathcal{C}_d\cap\mathcal{L}_d=\mathcal{C}_d\cap\mathcal{U}_d$ for every $d>4$? Here $\mathcal{C}_d$, $\mathcal{L}_d$, and $\mathcal{U}_d$ are the sets of circulant, bracelet, and unistochastic matrices, respectively. The inclusion $\mathcal{C}_d\cap\mathcal{U}_d\subseteq\mathcal{C}_d\cap\mathcal{L}_d$ follows from Definitions 4 and 7 and orthogonality of the rows and columns of $U$. The lift in this question ranges over all complex unitary matrices. Conjecture 19 separately asks whether a circulant $B$ already in $\mathcal{U}_d$ admits a circulant unitary lift.

## Source or original work

    Grzegorz Rajchel-Mieldzioć, Kamil Korzekwa, Zbigniew Puchała, Karol Życzkowski. Algebraic and geometric structures inside the Birkhoff polytope. arXiv:2101.11288v1 (2021). Section V, p. 13. DOI of the journal article 10.1063/5.0046581.

## Definitions and assumptions

    The entries $B_{jk}$ are nonnegative, and each row and column sums to $1$. All indices are taken modulo $d$ when shifted. Circulant means $B_{j+l,k}=B_{j,k-l}$ for all $j,k,l$.
    
    For each distinct pair of columns $k,l$, impose the column bracelet condition (9a)
    $$
    2\max_j\sqrt{B_{jk}B_{jl}}\le \sum_{j=1}^{d}\sqrt{B_{jk}B_{jl}}.
    $$
    For each distinct pair of rows $j,k$, impose the row bracelet condition (9b)
    $$
    2\max_l\sqrt{B_{jl}B_{kl}}\le \sum_{l=1}^{d}\sqrt{B_{jl}B_{kl}}.
    $$
