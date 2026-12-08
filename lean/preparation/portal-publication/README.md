# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Acosta Babb’s Conjecture 3 on Single-Parity Bessel–Fourier Coefficients

## Original statement

    For every nonnegative sequence $a_m\to0$ indexed by $m\geq1$, does there exist a real function $f\in L^1([0,1],x\,dx)$ whose order-zero Bessel–Fourier coefficients are nonnegative and satisfy $f_m/\sqrt{j_m}\to 0$, with one of the following two choices holding throughout?
    
    Odd modes only:
    
    $$
    f_{2m}=0,\qquad f_{2m+1}\geq \sqrt{j_m}\,a_m\qquad(m\geq 1).
    $$
    
    Even modes only:
    
    $$
    f_{2m}\geq \sqrt{j_m}\,a_m\qquad(m\geq 1),\qquad f_{2k+1}=0\qquad(k\geq 0).
    $$

## Source or original work

    Ryan L. Acosta Babb, A partial converse to the Riemann–Lebesgue lemma for Bessel–Fourier series of order zero, arXiv:2410.17681v1 (2024). §6, Conjecture 3, printed p. 19. The author’s journal version restates it as Conjecture 2, p. 13, following Corollary 5.2.

## Definitions and assumptions

    Here $J_\nu$ is the Bessel function of the first kind and $j_m=j_{0,m}$ is the $m$th positive zero of $J_0$. The coefficients are
    
    $$
    f_m=\frac{2}{J_1(j_m)^2}\int_0^1 f(x)J_0(j_mx)\,x\,dx\qquad(m\geq1).
    $$
    
    The function class, coefficient nonnegativity, and normalized limit come from Conjecture 2. The input lower bound is applied along the retained subsequence. The preprint writes $f_{2m+1}=0$ for $m\geq1$ in the even branch. Removing the first mode by orthogonality also enforces $f_1=0$. The journal version changes the even-branch lower bound to $\sqrt{j_{0,2m}}\,a_m$.
