# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Anderson and Weippert’s question on an exact one-level rise under qubit control

## Original statement

    Let $n\ge 1$ and $k\ge 1$ be integers. Let $U$ be an $n$-qubit unitary in $\mathrm{CH}_k(n)\setminus \mathrm{CH}_{k-1}(n)$, and suppose that $U^{2^m}$ is an $n$-qubit Pauli operator for some integer $m>0$. Add one qubit as a control, with
    $$C(U)=\lvert 0\rangle\langle 0\rvert\otimes I+\lvert 1\rangle\langle 1\rvert\otimes U.$$
    Must
    $$C(U)\in\mathrm{CH}_{k+1}(n+1)\setminus \mathrm{CH}_k(n+1)$$
    hold for every such $n$, $k$, and $U$?
    
    Here the power hypothesis is the condition stated in Corollary Two dot Four dot One. The Lean target is the universal assertion in the question.

## Source or original work

    Jonas T. Anderson and Matthew Weippert, Controlled Gates in the Clifford Hierarchy, arXiv preprint version three, 2025, final paragraph of section three on printed page six.

## Definitions and assumptions

    Use the computational basis. The Pauli group $\mathcal P_n$ consists of tensor products of $I$, $X$, $Y$, and $Z$ times an arbitrary complex scalar of modulus one, as allowed in section two of the paper. Set $\mathrm{CH}_0(n)=\varnothing$ and $\mathrm{CH}_1(n)=\mathcal P_n$. For each integer $j\ge 1$, define
    $$\mathrm{CH}_{j+1}(n)=\{V\in\mathrm{U}(2^n)\mid VPV^\dagger\in\mathrm{CH}_j(n)\text{ for every }P\in\mathcal P_n\}.$$
    The leading qubit is the control, and $U$ is applied on the control state $\lvert 1\rangle$. Use the fixed matrix $U$ in this block, so its phase is relative to the identity block.

## Source attribution

Authors: Jonas T. Anderson, Matthew Weippert

Location: Final paragraph of section three, But is it sufficient, on printed page six.

Anderson and Weippert posed the question and proved the necessary conditions for controlled qubit gates in the preceding section.

Previous manuscript commit: `790f5bc15f8e622c5ef8c801770a8bcd80c33264`

## 中文题面

设 $n\ge 1$ 和 $k\ge 1$ 为整数。设 $U$ 是属于 $\mathrm{CH}_k(n)\setminus \mathrm{CH}_{k-1}(n)$ 的 $n$ 量子比特酉门，并且存在整数 $m>0$，使得 $U^{2^m}$ 是一个 $n$ 量子比特 Pauli 算符。增加一个控制比特，定义
$$C(U)=\lvert 0\rangle\langle 0\rvert\otimes I+\lvert 1\rangle\langle 1\rvert\otimes U.$$
对所有这样的 $n$、$k$ 和 $U$，是否必有
$$C(U)\in\mathrm{CH}_{k+1}(n+1)\setminus \mathrm{CH}_k(n+1)$$
成立？

这里的幂次假设取自原文第二节推论二点四点一。Lean 目标是该问句中的全称命题。
