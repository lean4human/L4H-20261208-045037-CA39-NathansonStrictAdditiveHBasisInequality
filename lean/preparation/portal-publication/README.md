# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Nathanson Problem 12(2) on the strict inequality for additive h-bases with negative elements

## Original statement

    Let $hge 2$ and $kge 2$ be integers. For a finite set $Asubseteqmathbb Z$, let $hA$ be the set of sums of exactly $h$ elements of $A$, with repetitions allowed. If $0in hA$, write $ell_h(A)$ for the greatest integer $nge 0$ such that ${0,1,ldots,n}subseteq hA$. Let $n_h^\flat(k)$ be the greatest such endpoint attainable by a $k$-element set of nonnegative integers.
    
    Is it true that every $k$-element set $Asubseteqmathbb Z$ with $min A<0$ and $0in hA$ satisfies
    $$
    ell_h(A)<n_h^\flat(k)
    $$
    for every $hge 2$ and $kge 2$?

## Source or original work

    Melvyn B. Nathanson, Problems in additive number theory, VII: The structure of additive h-bases for n, arXiv:2605.26425v3 (8 June 2026). §3, Problem 12(2), p. 9. See §2, equation (1), p. 2, and §3, definition of the nonnegative maximum, pp. 7–8.

## Definitions and assumptions

    The intervals are integer intervals. The condition $0in hA$ is the domain of $ell_h(A)$ in the source. Lean uses pointwise addition on finite sets, so `h • A` is the iterated sumset. The size condition $|A|=kge 2$ makes $min A<0$ equivalent to the existence of a negative element of $A$.
