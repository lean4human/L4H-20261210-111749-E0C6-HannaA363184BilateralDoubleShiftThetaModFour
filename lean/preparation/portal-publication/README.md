# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s OEIS A363184 conjecture on the bilateral theta congruence modulo four

## Original statement

    Let $A(x)=\sum_{n\ge0}a(n)x^n\in\mathbb{Z}[[x]]$ have $a(0)=1$ and satisfy Hanna’s bilateral generating-function equation coefficientwise.
    
    $$
    4=\sum_{j\in\mathbb{Z}}(-1)^j x^j\bigl(4A(x)+x^{2j-1}\bigr)^{j+1}.
    $$
    
    Hanna conjectured that $A(x)\equiv\theta_3(x^2)\pmod{4}$, where $\theta_3(q)=\sum_{k\in\mathbb{Z}}q^{k^2}$. Equivalently, prove that for every integer $n\ge1$ the following hold.
    
    $$
    \begin{aligned}
    a(n)\equiv 2\pmod{4}
      &\iff \exists\,k\in\mathbb{Z}_{>0},\ n=2k^2,\\
    a(n)\equiv 0\pmod{4}
      &\iff \nexists\,k\in\mathbb{Z}_{>0},\ n=2k^2.
    \end{aligned}
    $$
    
    In particular, the COMMENTS clause giving $a(n)\equiv 0\pmod{4}$ when $\lfloor n/2\rfloor$ is not a square follows from this classification.

## Source or original work

    Paul D. Hanna, OEIS A363184, author line dated May 20, 2023. The defining equation is in NAME and FORMULA (1), the conjecture is in COMMENTS, and the normalization is in EXAMPLE.

## Definitions and assumptions

    For $j=0,-1$, cancel the terms $x^{-1}$ and $-x^{-1}$, so their contributions are $B_0(A)=4A$ and $B_{-1}(A)=0$. For $j\ge1$, let $B_j(A)$ be the displayed summand. For $j=-m-2$ with $m\ge0$, use
    
    $$
    B_{-m-2}(A)=(-1)^{m+2}x^{2m^2+6m+3}
      (1+4A(x)x^{2m+5})^{-(m+1)}.
    $$
    
    Here the inverse is the formal power series inverse of a series with constant coefficient $1$. In degree $N\ge0$, the equation means $[x^N]4=[x^N]\sum_{j=-N-2}^{N}B_j(A)$. A positive-index term starts at degree at least $j$, and $B_{-m-2}(A)$ starts at degree at least $2m^2+6m+3\ge m+1$. Thus the window includes every possible contribution.
