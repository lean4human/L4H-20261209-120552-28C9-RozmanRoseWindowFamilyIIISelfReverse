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

## Source attribution

Authors: Ksenija Rozman

Location: arXiv:2612.00348v1, §5.3, printed p. 16, paragraph after Proposition 5.6, self-reverse part of “It remains open which of the other graphs satisfying the condition admit a (self-reverse) distance magic labeling.”

Ksenija Rozman proved the necessary congruence in Proposition 5.6 and reported in Subsection 5.3 that an exhaustive search ruled out distance magic labelings for the smallest admissible graph. Trureturing contributors formalized nonexistence of self-reverse distance magic labelings throughout the third family.

Previous manuscript commit: `7b15de84bc856533fd2ece0a0c4ecece68dba38b`

## 中文题名

Rozman 第 (iii) 族玫瑰窗图的自反距离魔术标号

## 中文题面

令 $R_n(a,r)$ 为无向图，其外圈顶点为 $u_i$，内圈顶点为 $v_i$，两层的下标均取 $i\in\mathbb Z/n\mathbb Z$。每个 $i$ 给出四类边 $u_i u_{i+1}$、$v_i v_{i+r}$、$u_i v_i$ 和 $v_i u_{i+a}$。

考虑 Rozman 第 5.3 节中的图族 $R_{12m}(3m+2\varepsilon,3m-\varepsilon)$。满足下列参数条件的图中，是否至少有一张图有自反距离魔术标号？

距离魔术标号是从图的 $24m$ 个顶点到 $\{1-24m,3-24m,\ldots,24m-1\}$ 的双射 $\ell$，使每个顶点 $x$ 都满足 $\sum_{y\sim x}\ell(y)=0$。若置换 $\tau(x)=\ell^{-1}(-\ell(x))$ 是图的自同构，则称此标号为自反标号。
