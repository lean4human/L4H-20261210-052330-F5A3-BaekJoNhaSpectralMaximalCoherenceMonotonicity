# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Baek–Jo–Nha question on monotonicity of spectral-distance maximal coherence

## Original statement

    Let $A=(A_x)_{x=1}^n$ be a positive operator-valued measure (POVM) on $\mathbb C^d$ with $n>2$ outcomes. For a second POVM $B$ on the same space with the same outcomes, define
    $$
    D_\infty(A,B)=\frac12\sum_{x=1}^n\|A_x-B_x\|_{\mathrm{op}},
    \qquad
    C_{D_\infty}^{\max}(A)=\sup_{U\in\mathrm U(d)}\ \inf_{B\in\mathcal I_{d,n}}
    D_\infty\bigl((U^\dagger A_xU)_{x=1}^n,B\bigr).
    $$
    Here $\mathcal I_{d,n}$ is the set of POVMs with $n$ outcomes whose effects are all diagonal in the fixed coordinate basis, and $\|\cdot\|_{\mathrm{op}}$ is the operator norm induced by the Euclidean vector norm.
    
    For any completely positive unital map $\Phi:M_d(\mathbb C)\to M_e(\mathbb C)$, any $\alpha\in[0,1]$, and any probability vector $q=(q_x)_{x=1}^n$, define the fuzzified POVM by
    $$
    F(A)_x=\alpha\Phi(A_x)+(1-\alpha)q_x I_e.
    $$
    Does every such operation satisfy
    $$
    C_{D_\infty}^{\max}(F(A))\le C_{D_\infty}^{\max}(A)?
    $$
    The output dimension $e$ may differ from $d$, and the optimized coherence of $F(A)$ is computed with $\mathcal I_{e,n}$ and $\mathrm U(e)$.

## Source or original work

    Kyunghyun Baek, Yonggi Jo, and Hyunchul Nha. Maximal coherence of quantum measurement and the resource theory of sharpness. arXiv:2607.05847v1 (2026). §III.C, pp. 6–7. Table I, p. 7, marks the non-dichotomic row for arbitrary fuzzifying operations as open. The closing paragraph of §III.C asks about general CP unital maps.

## Definitions and assumptions

    The dimensions $d,e$ are finite and positive. A POVM has positive semidefinite effects $A_x$ satisfying $\sum_x A_x=I_d$. The entries of $q$ are nonnegative and sum to one. Equivalently, $\Phi$ has a finite Kraus representation $\Phi(X)=\sum_j K_j^\dagger X K_j$ with $K_j\in\mathbb C^{d\times e}$ and $\sum_j K_j^\dagger K_j=I_e$.
