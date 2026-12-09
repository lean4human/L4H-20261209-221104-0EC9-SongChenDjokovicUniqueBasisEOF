# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Song–Chen–Đoković’s question on constant entanglement of formation in the unique-basis subspace

## Original statement

    Let $G$ be the $9\times9$ complex matrix specified below and let $r_j$ be its $j$th column. In $\mathbb C^3\otimes\mathbb C^9$, set
    $$
    \Psi_k=\sum_{a=1}^3 |a\rangle\otimes r_{3(a-1)+k}\quad(k=1,2,3),\qquad
    W=\operatorname{span}_{\mathbb C}\{\Psi_1,\Psi_2,\Psi_3\}.
    $$
    Is it true that every density operator $\rho$ whose range is contained in $W$ satisfies
    $$
    E_F(\rho)=E_F(|\Psi_1\rangle\langle\Psi_1|)?
    $$
    Here $E_F$ is the entanglement of formation in bits.

## Source or original work

    Zhiwei Song, Lin Chen, and Dragomir Ž. Đoković, The existence of distinguishable bases in three-dimensional subspaces of qutrit-qudit systems under one-way local operations and classical communication, arXiv:2307.01980v3 (2023). Printed and PDF p. 3, left column, paragraph beginning “It is straightforward to see”; question following the 1.52-ebit bound. The three vectors are defined on p. 2, Eqs. (2)–(3).

## Definitions and assumptions

    The nonzero entries of $G$ in one-based indexing are
    $$
    \begin{aligned}
    G_{11}&=\tfrac23,&G_{22}&=\tfrac1{\sqrt3},&
    G_{26}&=\tfrac{i}{3\sqrt3},&G_{27}&=\tfrac2{3\sqrt3},\\
    G_{33}&=\tfrac{\sqrt2}{3},&G_{44}&=\tfrac1{\sqrt3},&
    G_{55}&=\tfrac{\sqrt2}{3},&G_{66}&=\tfrac{\sqrt{11}}{3\sqrt3},\\
    G_{67}&=\tfrac{3+2i}{3\sqrt{33}},&G_{77}&=\tfrac1{\sqrt{33}},&
    G_{88}&=\tfrac23,&G_{99}&=\tfrac1{\sqrt3}.
    \end{aligned}
    $$
    All other entries vanish and $i=\sqrt{-1}$. A density operator is a positive semidefinite $27\times27$ matrix of trace one. The infimum defining entanglement of formation is over all finite ensembles of unit vectors $v_j\in\mathbb C^3\otimes\mathbb C^9$ with $p_j\ge0$ and $\sum_j p_j=1$.
    $$
    E_F(\rho)=\inf_{\rho=\sum_j p_j|v_j\rangle\langle v_j|}
    \sum_j p_j S_2(\operatorname{Tr}_B|v_j\rangle\langle v_j|),
    \qquad S_2(\sigma)=-\operatorname{Tr}(\sigma\log_2\sigma).
    $$
    The partial trace is over the nine-dimensional subsystem $B$. In the spectral entropy, eigenvalues of zero contribute $0$.
