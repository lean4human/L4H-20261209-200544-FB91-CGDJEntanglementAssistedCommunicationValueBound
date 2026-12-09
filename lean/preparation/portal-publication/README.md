# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Chitambar–George–Doolittle–Junge conjecture on entanglement-assisted communication value

## Original statement

    Let $A$ and $B$ be finite-dimensional complex quantum systems of positive dimensions $d_A$ and $d_B$. For every completely positive trace-preserving quantum channel $\mathcal N:A\to B$, prove
    $$
    \operatorname{cv}^{*}(\mathcal N)\le d_B\,\operatorname{cv}(\mathcal N).
    $$
    For a finite classical channel $P$, its communication value is $\operatorname{cv}(P)=\sum_y\max_x P(y\mid x)$. The unassisted value $\operatorname{cv}(\mathcal N)$ is the supremum of this score over all finite families of input density matrices $\rho_x$ on $A$ and POVMs $\{\Pi_y\}$ on $B$, with $P(y\mid x)=\operatorname{Tr}[\Pi_y\mathcal N(\rho_x)]$.
    The entanglement-assisted value $\operatorname{cv}^{*}(\mathcal N)$ is the supremum of the same score when sender and receiver may share a bipartite state $\varphi^{A'B'}$ of arbitrary finite dimensions. For each input $x$ the sender applies a quantum channel $\mathcal E_x:A'\to A$, transmits $A$ through $\mathcal N$, and the receiver measures a POVM on $BB'$. Thus
    $$
    P(y\mid x)=\operatorname{Tr}\!\left[\Pi_y^{BB'}\left((\mathcal N\circ\mathcal E_x)\otimes\operatorname{id}_{B'}\right)(\varphi^{A'B'})\right].
    $$

## Source or original work

    Eric Chitambar, Ian George, Brian Doolittle and Marius Junge. The Communication Value of a Quantum Channel. arXiv:2109.11144v1 (23 September 2021). Journal version: IEEE Transactions on Information Theory 69 (2023), 1660–1679, DOI 10.1109/TIT.2022.3218540. arXiv:2109.11144v1, § VI, unnumbered Conjecture, p. 13, Eq. (100). Definitions 1 and 3 on pp. 2 and 12, Eqs. (1)–(4), (87)–(88); § II, pp. 2–3 for finite-dimensional systems and positivity.

## Definitions and assumptions

    All systems are finite-dimensional over $\mathbb C$. The input and output dimensions obey $d_A,d_B\ge 1$. A density matrix is positive semidefinite with trace one. The POVM effects are positive semidefinite and sum to the identity on the measured system. Both $\mathcal N$ and each encoding $\mathcal E_x$ are complex-linear, completely positive and trace-preserving. The number of classical inputs and outputs is an arbitrary positive integer in each optimization, and the shared state in the assisted optimization may have arbitrary finite local dimensions.
