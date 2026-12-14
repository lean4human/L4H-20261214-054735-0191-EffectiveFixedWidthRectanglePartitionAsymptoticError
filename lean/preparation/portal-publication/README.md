# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Effective error in the fixed-width rectangle partition asymptotic

## Original statement

    Let $p(m,n)$ be the number of multisets of rectangles with positive integer side lengths that tile an $m\times n$ rectangle with all sides parallel to the coordinate axes. A piece of size $a\times b$ has the same type as a piece of size $b\times a$. Each multiset counts once, regardless of how many tilings realize it.
    
    The authors ask for an effective error term in the fixed-width asymptotic of their Theorem One dot Two. Write
    $$
    H_m=\sum_{a=1}^{m}\frac1a,\qquad
    A=\frac{\pi^2 H_m}{6},\qquad B=\frac{m^2}{2},\qquad
    C=\frac{(m!)^{m-1/2}}{(2\pi)^{m/2}},\qquad t=\sqrt{\frac{A}{mn}}.
    $$
    The leading expression in the theorem is
    $$
    \mathcal L_m(mn)=\frac{C}{2\sqrt{\pi A}}t^{B+3/2}\exp(2A/t).
    $$
    Prove the following quantitative answer. Define
    $$
    K_m=2^{1024(m+1)^4},\qquad
    c_1=-\frac{m(m+1)(3m^2-m-1)}{48}
        -\frac{(2B+1)(2B+3)}{16A}.
    $$
    For every positive integer $m$ and every integer $n\ge K_m$, show that
    $$
    \left|\frac{p(m,n)}{\mathcal L_m(mn)}-1-c_1 t\right|\le K_m t^2.
    $$
    In particular, the relative error in the leading expression is at most $|c_1|t+K_m t^2$ on the same range.

## Source or original work

    Krystian Gajdzica, Robin Visser, Maciej Zakarczemny and Błażej Żmija, Asymptotics for the Rectangle and Box Partition Functions, arXiv preprint, first version, November 2026. Section Six, item One, second clause of the first sentence, page sixteen. The leading expression is in Theorem One dot Two on page three.

## Definitions and assumptions

    The width $m$ is an arbitrary positive integer and is fixed before the length $n$ varies. The length is an integer and the bound holds for every $n\ge K_m$. The count permits both axis-parallel orientations of each rectangle.
