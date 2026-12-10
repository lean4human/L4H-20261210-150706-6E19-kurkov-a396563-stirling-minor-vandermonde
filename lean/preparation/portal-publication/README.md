# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kurkov's three-parameter Stirling minor conjecture in OEIS A396563

## Original statement

    Let $c(a,b)$ denote the unsigned Stirling number of the first kind, and let $(x)_r=\prod_{h=0}^{r-1}(x-h)$ denote the falling factorial. For nonnegative integers $n,k$ and a positive integer $m$, define the determinant
    $$
    B(n,k,m)=\det\bigl[c(n+m+i,n+j)\bigr]_{1\le i,j\le k}.
    $$
    
    Kurkov conjectured that for every such triple the following identity holds.
    
    $$
    \begin{aligned}
    B(n,k,m)={}&\frac{1}{\prod_{i=0}^{m-1}(n+i)!}
    \sum_{n\ge j_1\ge\cdots\ge j_m\ge0}(-1)^{j_1+\cdots+j_m}\\
    &\quad\cdot\prod_{1\le q<p\le m}(j_q-j_p+p-q)^2\\
    &\quad\cdot\prod_{t=1}^{m}
    \frac{(n+t-1)_{j_t}(n-j_t+t)^{n+k}}{(j_t+m-t)!}.
    \end{aligned}
    $$

## Source or original work

    Mikhail Kurkov, OEIS A396563, The On-Line Encyclopedia of Integer Sequences (2026), revision #15, FORMULA (%F), 1 June 2026.

## Definitions and assumptions

    $n,k\in\mathbb{Z}_{\ge0}$ and $m\in\mathbb{Z}_{\ge1}$. The row and column indices are $1,\ldots,k$. The summation uses integer indices $n\ge j_1\ge\cdots\ge j_m\ge0$. Empty products and the determinant of the $0\times0$ matrix are $1$. The equality is in $\mathbb{Q}$, with the factorial denominators interpreted there.
