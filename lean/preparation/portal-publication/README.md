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
    
    Under the Pauli phase convention below, the Lean goal formalizes the negative answer by asking for a counterexample.

## Source or original work

    Jonas T. Anderson and Matthew Weippert, Controlled Gates in the Clifford Hierarchy, arXiv preprint version three, 2025, final paragraph of section three on printed page six.

## Definitions and assumptions

    Use the computational basis. The Pauli group $\mathcal P_n$ consists of tensor products of $I$, $X$, $Y$, and $Z$ times an arbitrary complex scalar of modulus one, as allowed in section two of the paper. Set $\mathrm{CH}_0(n)=\varnothing$ and $\mathrm{CH}_1(n)=\mathcal P_n$. For each integer $j\ge 1$, define
    $$\mathrm{CH}_{j+1}(n)=\{V\in\mathrm{U}(2^n)\mid VPV^\dagger\in\mathrm{CH}_j(n)\text{ for every }P\in\mathcal P_n\}.$$
    The leading qubit is the control, and $U$ is applied on the control state $\lvert 1\rangle$. Use the fixed matrix $U$ in this block, so its phase is relative to the identity block.
