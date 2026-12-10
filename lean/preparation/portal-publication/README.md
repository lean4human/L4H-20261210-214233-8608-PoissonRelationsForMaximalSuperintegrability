# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Poisson bracket relations for maximally superintegrable Hamiltonians with magnetic and potential terms

## Original statement

    Let $M$ be a connected smooth manifold of dimension $n\ge 1$, and let $H=K+V+U$ be a Hamiltonian of the form (52) on $T^*M$, with nondegenerate kinetic term $K$. Suppose $F_1=H,F_2,\ldots,F_{2n-1}$ are functionally independent first integrals of $H$ that are polynomial in the momenta.
    
    Does the following hold for every such system and every such family of integrals? For each $i,j\in\{1,\ldots,2n-1\}$, there is a real polynomial $P\in\mathbb R[X_1,\ldots,X_{2n-1},Y]$ of positive degree in $Y$ such that
    $$
    P\bigl(F_1,\ldots,F_{2n-1},\{F_i,F_j\}\bigr)=0
    $$
    identically on $T^*M$. Here $\{\cdot,\cdot\}$ is the canonical Poisson bracket on the cotangent bundle.

## Source or original work

    Alexey V. Bolsinov, Andrey Yu. Konyaev, Vladimir S. Matveev, Research problems on relations of Integrable Systems, Liouville Foliations, and Nijenhuis Geometry, arXiv:2611.39065v1 (2026). §8.1, Problem 47, PDF p. 51. Equation (52) and Theorem 8.1 appear on PDF p. 50.

## Definitions and assumptions

    In local cotangent coordinates $(x^a,p_a)$, write
    $$
    K=\sum_{a,b=1}^n g^{ab}(x)p_ap_b,\qquad
    V=\sum_{a=1}^n v^a(x)p_a,\qquad
    U=u(x).
    $$
    The smooth coefficient matrix $(g^{ab}(x))$ is symmetric and invertible at every base point. Its signature is arbitrary. The magnetic term $V$ and the potential $U$ may each vanish. The canonical Poisson bracket in these coordinates is
    $$
    \{A,B\}=\sum_{a=1}^n\left(
    \frac{\partial A}{\partial x^a}\frac{\partial B}{\partial p_a}
    -\frac{\partial A}{\partial p_a}\frac{\partial B}{\partial x^a}
    \right).
    $$
    Every $F_k$ is smooth, has finite total degree in the momenta with coefficients depending smoothly on $x$, and satisfies $\{F_k,H\}=0$. Functional independence means that the differentials $dF_1,\ldots,dF_{2n-1}$ are linearly independent on a dense open subset of $T^*M$.
