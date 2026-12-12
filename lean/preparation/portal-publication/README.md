# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Self-reverse distance magic labelings of Rose window graphs in Rozman’s family (iii)

## Original statement

    Let $R_n(a,r)$ be the undirected graph with rim vertices $u_i$ and hub vertices $v_i$, each indexed by $i\in\mathbb Z/n\mathbb Z$. Its edges are $u_i u_{i+1}$, $v_i v_{i+r}$, $u_i v_i$, and $v_i u_{i+a}$ for every $i$.
    
    Consider the family $R_{12m}(3m+2\varepsilon,3m-\varepsilon)$ from Rozman’s §5.3. Which graphs in this family satisfying the stated parameter conditions admit a self-reverse distance magic labeling? Establish the classification that the set of such graphs is empty.
    
    For a graph in this family, a distance magic labeling is a bijection $\ell$ from its $24m$ vertices to $\{1-24m,3-24m,\ldots,24m-1\}$ such that $\sum_{y\sim x}\ell(y)=0$ for every vertex $x$. It is self-reverse if the permutation $\tau(x)=\ell^{-1}(-\ell(x))$ is a graph automorphism.

## Source or original work

    Ksenija Rozman, Self-reverse distance magic labelings of tetravalent graphs, arXiv:2612.00348v1, 30 November 2026. The self-reverse classification question is on printed page sixteen in Subsection Three of Section Five, in the paragraph after the proof of Proposition Five point Six. The labeling definitions are in Section Two on printed page three. The graph and family parameters are in Section Five on printed pages eleven and twelve.

## Definitions and assumptions

    The parameters satisfy $m\ge 1$, $\varepsilon\in\{1,-1\}$, and $m\equiv 2\varepsilon\pmod 8$. Exclude $(m,\varepsilon)=(2,1)$, which gives $R_{24}(8,5)$. All vertex indices in $R_n(a,r)$ are taken modulo $n$.

## Source attribution

Authors: Ksenija Rozman

Location: Subsection Three of Section Five of Rozman’s first arXiv version, printed page sixteen, in the paragraph after the proof of Proposition Five point Six. The question here concerns the self-reverse part of the classification of the remaining candidates.

Ksenija Rozman posed the classification question, proved the necessary congruence and reported that an exhaustive search ruled out ordinary distance magic labelings for the smallest admissible graph. Trureturing contributors proved in Lean that no graph in the entire third family admits a self-reverse distance magic labeling. Applying that theorem to every remaining candidate gives the empty classification.

Previous manuscript commit: `dab5e9d0e41b136714bbdb728dea97d9c942f7dc`

## 中文题名

Rozman 第 (iii) 族玫瑰窗图的自反距离魔术标号

## 中文题面

令 $R_n(a,r)$ 为无向图，其外圈顶点为 $u_i$，内圈顶点为 $v_i$，两层的下标均取 $i\in\mathbb Z/n\mathbb Z$。每个 $i$ 给出四类边 $u_i u_{i+1}$、$v_i v_{i+r}$、$u_i v_i$ 和 $v_i u_{i+a}$。

考虑 Rozman 第 5.3 节中的图族 $R_{12m}(3m+2\varepsilon,3m-\varepsilon)$。在这个图族中，满足以下参数条件的图里，哪些具有自反距离魔术标号？请证明这样的图构成空类。

参数满足 $m\ge 1$、$\varepsilon\in\{1,-1\}$ 和 $m\equiv 2\varepsilon\pmod 8$。排除 $(m,\varepsilon)=(2,1)$，即图 $R_{24}(8,5)$。图 $R_n(a,r)$ 的所有顶点下标均按模 $n$ 计算。

距离魔术标号是从图的 $24m$ 个顶点到 $\{1-24m,3-24m,\ldots,24m-1\}$ 的双射 $\ell$，使每个顶点 $x$ 都满足 $\sum_{y\sim x}\ell(y)=0$。若置换 $\tau(x)=\ell^{-1}(-\ell(x))$ 是图的自同构，则称此标号为自反标号。

## 中文来源说明

Ksenija Rozman，《Self-reverse distance magic labelings of tetravalent graphs》，arXiv:2612.00348v1，2026 年 11 月 30 日。自反标号分类问题见第五节第三小节，印刷版第十六页，命题五点六的证明之后的段落。标号定义见第二节印刷版第三页。图及图族参数见第五节印刷版第十一至十二页。

## Mathematical value

This classifies the remaining candidates in the third family of edge-transitive Rose window graphs according to whether they admit a distance magic labeling whose sign reversal is a graph automorphism.

## 中文价值说明

此题确定第三族边传递玫瑰窗图的剩余候选图中，哪些具有标号取反可由图自同构实现的距离魔术标号。
