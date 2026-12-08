# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Pascadi’s Conjecture 6.1 for eight alternating return letters

## Original statement

    For \(c\in\mathbb Z_{>0}\), put \(R=\mathbb Z/c\mathbb Z\). Given \(a_1,a_2\in R^\times\) and real heights \(1\le H_1\le H_2\), let \(N_8(c;a_1,a_2;H_1,H_2)\) count ordered integer tuples \((h_1,\ldots,h_8)\) with \(|h_i|\le H_1\) at odd positions and \(|h_i|\le H_2\) at even positions, satisfying
    \[
    T^{a_1h_1}S T^{a_2h_2}S T^{a_1h_3}S T^{a_2h_4}S
    T^{a_1h_5}S T^{a_2h_6}S T^{a_1h_7}S T^{a_2h_8}S = I
    \quad\text{in }\mathrm{PSL}_2(R).
    \]
    Is it true that for every fixed \(B\ge 1\) and every \(\varepsilon>0\) there is a \(C>0\) such that whenever \(H_2\le Bc\),
    \[
    N_8(c;a_1,a_2;H_1,H_2)
    \le Cc^\varepsilon\left(H_2^3+\frac{(H_1H_2)^4}{c^3}\right),
    \]
    uniformly over \(c,a_1,a_2,H_1,H_2\)?
    
    For the related prime-modulus subquestion, if \(c=p\) is prime and \(H_1=H_2=H\), does the uniform bound \(C p^\varepsilon(H^3+H^8/p^3)\) hold for both units and \(1\le H\le Bp\)? This is a restriction of the displayed counting conjecture and suffices for the comparable counting windows in the balanced Type II application of §2.5.

## Source or original work

    Alexandru Pascadi, Non-abelian amplification and bilinear forms with Kloosterman sums, arXiv:2511.08445v2 (21 June 2026). §6, Conjecture 6.1 and (6.1)–(6.2) at q = 8. The median-range remark in §6 and the prime-modulus application in §2.5 discuss this specialization.

## Definitions and assumptions

    Use \(T=\begin{pmatrix}1&1\\0&1\end{pmatrix}\) and \(S=\begin{pmatrix}0&-1\\1&0\end{pmatrix}\). For \(x\in R\), \(T^x=\begin{pmatrix}1&x\\0&1\end{pmatrix}\). The projective group is the quotient of \(\mathrm{SL}_2(R)\) by its full center \(\{\gamma I:\gamma\in R,\ \gamma^2=1\}\). The bounds are inclusive and the count retains every ordered integer tuple, including distinct tuples with equal residues. Fixing \(B\) expresses \(H_2\ll c\), and \(C\) may depend on \(B,\varepsilon\) for this fixed word length.
