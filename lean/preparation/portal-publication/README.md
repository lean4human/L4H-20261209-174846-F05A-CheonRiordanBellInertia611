# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cheon–Jung–Kitaev–Mojallal Problem 6.11 on Bell-type Riordan graph inertia

## Original statement

    For a positive integer $n$ and an integer formal power series $g\in\mathbb{Z}[[z]]$, set $f=zg$. The Bell-type Riordan graph $G_n(g,zg)$ has vertex set $\{1,\ldots,n\}$ and real adjacency matrix $A$. The diagonal entries are zero. For $1\le j<i\le n$, the symmetric entries $A_{ij}=A_{ji}$ are the unique elements of $\{0,1\}$ congruent to $[z^{i-2}]g(z)f(z)^{j-1}$ modulo two.
    
    If $n^+(A)$ and $n^-(A)$ denote the positive and negative inertias, respectively, does
    $$
    n^+(A)\le n^-(A)
    $$
    hold for every such $n$ and $g$?

## Source or original work

    Gi-Sang Cheon, Ji-Hwan Jung, Sergey Kitaev and Seyed Ahmad Mojallal, Riordan graphs II: Spectral properties, arXiv:1801.07021v1 (22 January 2018). §6, Problem 6.11, printed and PDF p. 25. The adjacency and inertia conventions are in §2.1, Definition 2.2 and equation (2), p. 3, and §2.4, p. 6.

## Definitions and assumptions

    Here $[z^k]$ extracts the coefficient of $z^k$. The two inertias count strictly positive and strictly negative real eigenvalues of $A$, respectively, with algebraic multiplicity. Zero eigenvalues contribute to neither count.

## Source attribution

Authors: Gi-Sang Cheon, Ji-Hwan Jung, Sergey Kitaev, Seyed Ahmad Mojallal

Location: arXiv:1801.07021v1, §6, Problem 6.11, printed and PDF p. 25.

Cheon, Jung, Kitaev and Mojallal pose Problem 6.11 and observe equality when the generating series is even. TrureTuring contributors refute the universal assertion with an order-five example in the cited fixed Lean declaration.

Previous manuscript commit: `4a63c729299c9d87bc7415f95af460a295fc3ead`

## 中文题面

对任意正整数 $n$ 和整系数形式幂级数 $g\in\mathbb{Z}[[z]]$，令 $f=zg$。贝尔型 Riordan 图 $G_n(g,zg)$ 的顶点集为 $\{1,\ldots,n\}$，实邻接矩阵为 $A$。对角元均为零。对 $1\le j<i\le n$，对称位置的元素 $A_{ij}=A_{ji}$ 取 $\{0,1\}$ 中与 $[z^{i-2}]g(z)f(z)^{j-1}$ 模二同余的唯一值。

记 $n^+(A)$ 和 $n^-(A)$ 分别为正惯性指数和负惯性指数。是否对每个这样的 $n$ 和 $g$ 都有
$$
n^+(A)\le n^-(A)?
$$
