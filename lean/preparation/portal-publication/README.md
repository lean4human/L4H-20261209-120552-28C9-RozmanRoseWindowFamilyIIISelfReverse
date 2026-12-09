# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Self-reverse distance magic labelings of Rose window graphs in Rozman’s family (iii)

## Original statement

    Let $R_n(a,r)$ be the undirected graph with rim vertices $u_i$ and hub vertices $v_i$, each indexed by $i\in\mathbb Z/n\mathbb Z$. Its edges are $u_i u_{i+1}$, $v_i v_{i+r}$, $u_i v_i$, and $v_i u_{i+a}$ for every $i$.
    
    Consider the family $R_{12m}(3m+2\varepsilon,3m-\varepsilon)$ from Rozman’s §5.3. Does at least one graph in this family with the parameters below admit a self-reverse distance magic labeling?
    
    For a graph in this family, a distance magic labeling is a bijection $\ell$ from its $24m$ vertices to $\{1-24m,3-24m,\ldots,24m-1\}$ such that $\sum_{y\sim x}\ell(y)=0$ for every vertex $x$. It is self-reverse if the permutation $\tau(x)=\ell^{-1}(-\ell(x))$ is a graph automorphism.

## Source or original work

    Ksenija Rozman, Self-reverse distance magic labelings of tetravalent graphs, arXiv:2612.00348v1, 30 November 2026. §5.3, printed p. 16, question after Proposition 5.6. The labeling conventions are in §2, p. 3. The graph and its parameters are defined in §5, pp. 11–12.

## Definitions and assumptions

    The parameters satisfy $m\ge 1$, $\varepsilon\in\{1,-1\}$, and $m\equiv 2\varepsilon\pmod 8$. Exclude $(m,\varepsilon)=(2,1)$, which gives $R_{24}(8,5)$. All vertex indices in $R_n(a,r)$ are taken modulo $n$.
