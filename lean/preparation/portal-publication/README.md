# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Nathanson Problem 12(2) on the strict inequality for additive h-bases with negative elements

## Original statement

    Let $h\ge 2$ and $k\ge 2$ be integers. For a finite set $A\subseteq\mathbb Z$, let $hA$ be the set of sums of exactly $h$ elements of $A$, with repetitions allowed. If $0\in hA$, write $\ell_h(A)$ for the greatest integer $n\ge 0$ such that $\{0,1,\ldots,n\}\subseteq hA$. Let $n_h^\flat(k)$ be the greatest such endpoint attainable by a $k$-element set of nonnegative integers.
    
    Is it true that every $k$-element set $A\subseteq\mathbb Z$ with $\min A<0$ and $0\in hA$ satisfies
    $$
    \ell_h(A)<n_h^\flat(k)
    $$
    for every $h\ge 2$ and $k\ge 2$?

## Source or original work

    Melvyn B. Nathanson, Problems in additive number theory, VII: The structure of additive h-bases for n, arXiv:2605.26425v3 (8 June 2026). §3, Problem 12(2), p. 9. See §2, equation (1), p. 2, and §3, definition of the nonnegative maximum, pp. 7–8.

## Definitions and assumptions

    The intervals are integer intervals. The condition $0\in hA$ is the domain of $\ell_h(A)$ in the source. Lean uses pointwise addition on finite sets, so `h • A` is the iterated sumset. The size condition $|A|=k\ge 2$ makes $\min A<0$ equivalent to the existence of a negative element of $A$.

## Source attribution

Authors: Melvyn B. Nathanson

Location: §3, Problem 12(2), p. 9. See §2, equation (1), p. 2, and §3, definition of the nonnegative maximum, pp. 7–8.

Nathanson poses the question as Problem 5(2) in v1, Problem 7(2) in v2, and Problem 12(2) in v3. The v3 reflection example gives the signed set {−1, 1, 2} and its double sumset. Alter and Barnett (1980, p. 209, Table 1 and the paragraph on Henrici) report data that already imply a counterexample at h = 2 and k = 11. Henrici’s signed set covers through 48, and the nonnegative maximum is 46 after adjoining zero to ten positive denominations. The nonnegative endpoint 4 also follows from Stöhr’s three-element formula (Theorem 1.1 in the follow-up). Van Doorn, Monticone, and Nathanson (arXiv:2610.19470v2, Theorem 4.2) give the equality witness {−1, 1, 2} at h = 2 in their three-element case. They report that Van Doorn and Monticone obtained the original three-element comparison proofs using Harmonic’s Aristotle, and Nathanson wrote the revised proofs (§6). TrureTuring PR #8561 records the Lean refutation by the same equality witness. The cited fixed revision supplies the reusable Lean statement.

Previous manuscript commit: `c2f274eede19d173fdd736dedd8be828717650c0`

## 中文题面

设 $h\ge 2$、$k\ge 2$ 为整数。对有限集 $A\subseteq\mathbb Z$，令 $hA$ 为从 $A$ 中取恰好 $h$ 个元素所得的和的集合，允许重复取同一元素。若 $0\in hA$，记 $\ell_h(A)$ 为满足 $\{0,1,\ldots,n\}\subseteq hA$ 的最大非负整数 $n$。记 $n_h^\flat(k)$ 为由恰有 $k$ 个元素的非负整数集所能达到的最大此类端点。

对所有 $h\ge 2$ 和 $k\ge 2$，每个满足 $\min A<0$ 且 $0\in hA$ 的 $k$ 元整数集 $A$ 是否都满足
$$
\ell_h(A)<n_h^\flat(k)
$$
？

## 中文假设

区间指整数区间。按原文定义，$\ell_h(A)$ 的定义域要求 $0\in hA$。Lean 在有限集上使用逐点加法，因此 `h • A` 是迭代和集。由于 $|A|=k\ge 2$，$\min A<0$ 等价于 $A$ 含有一个负元素。
