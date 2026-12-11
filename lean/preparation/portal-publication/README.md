# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gy’s dominance bijection conjecture for triples of distinct-part partitions

## Original statement

    Let $E_m^s$ be the set of integer partitions into exactly $m$ distinct positive parts, each at most $s$. Write $|\lambda|$ for the sum of the parts of $\lambda$. Define the two sets of ordered triples by
    
    $$
    \begin{aligned}
    E^w_{n,p,j}
    &=\bigl\{(\lambda_1,\lambda_2,\lambda_3)\in
     E_n^{n+p+j}\times E_p^{p+j}\times E_{n+p}^{n+p+j-1}
     \mid |\lambda_1|+|\lambda_2|+|\lambda_3|=w\bigr\},\\
    \widetilde{E}^w_{n,p,j}
    &=\bigl\{(\mu_1,\mu_2,\mu_3)\in
     E_n^{n+p+j-1}\times E_p^{p+j-1}\times E_{n+p}^{n+p+j}
     \mid |\mu_1|+|\mu_2|+|\mu_3|=w\bigr\}.
    \end{aligned}
    $$
    
    For every admissible choice of $n,p,j,w$, does there exist a bijection $f:E^w_{n,p,j}\to\widetilde{E}^w_{n,p,j}$ such that whenever $f(\lambda_1,\lambda_2,\lambda_3)=(\mu_1,\mu_2,\mu_3)$, the partition $\lambda_1\lambda_2\lambda_3$ precedes $\mu_1\mu_2\mu_3$ in dominance order?
    
    Here concatenation collects all the parts, retaining multiplicities across the three partitions, and sorts them in nonincreasing order. To precede in dominance order means that for each integer $k\ge 1$, the sum of the $k$ largest parts of the source is at most the corresponding sum for the image. Missing parts are counted as zero.

## Source or original work

    René Gy, On Certain Products of Three Stirling Numbers, Integers 26 (2026), article A108. DOI 10.5281/zenodo.22082106. Section 4, printed page 14, the distinct-parts assertion of Conjecture 4.1 and Remark 4.1.2. The definitions are on page 13.

## Definitions and assumptions

    The integers $n,p,j$ are positive, and the integer $w$ satisfies
    
    $$
    n^2+p^2+np+n+p \le w \le (n+p+2j)(n+p).
    $$
