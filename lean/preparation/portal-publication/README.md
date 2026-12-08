# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do common-normalization ancilla-free testers have the robustness of their canonical POVMs?

## Original statement

    Let $Y$ and $X$ be finite-dimensional complex output and input Hilbert spaces for a single time step. Take any density matrix $\rho$ on $X$ and any two finite positive operator-valued measures (POVMs) $M=(M_a)_{a\in J}$ and $N=(N_b)_{b\in K}$ on $Y$. By Proposition 3, the ancilla-free testers with this common normalization state have effects $A_a=M_a\otimes\rho$ and $B_b=N_b\otimes\rho$. With $r=\operatorname{rank}\rho$, the canonical POVMs on $Y\otimes\operatorname{supp}\rho$ have effects $P_a=M_a\otimes I_r$ and $Q_b=N_b\otimes I_r$ in support coordinates, by the conjugation in Eq. (8b).
    
    For every such pair, does the equality asked in §VI.C hold?
    
    $$
    R_{\mathrm{t}}(A,B)=R_{\mathrm{m}}(P,Q).
    $$

## Source or original work

    Michal Sedlák, Daniel Reitzner, Giulio Chiribella and Mário Ziman, Incompatible measurements on quantum causal networks, Phys. Rev. A 93, 052323 (2016), doi:10.1103/PhysRevA.93.052323, arXiv:1511.00976v2 (2017). arXiv:1511.00976v2, §VI.C, p. 11, final sentence after Proposition 16, ti_pra_07.tex line 807. The common normalization scope is stated at the start of §VI (line 758). Proposition 15 gives the general common-state upper bound. Proposition 16 and Appendix I prove equality for a common pure state. The question at the end of §VI.C asks about the whole ancilla-free class with a common state.

## Definitions and assumptions

    The input and output dimensions and the two finite outcome counts are positive. The matrix $\rho$ is positive semidefinite with trace one, and both $M$ and $N$ consist of positive semidefinite effects summing to $I_Y$. The state $\rho$ may be mixed and may have a nontrivial kernel.
    
    A tester on the same input and output spaces has positive semidefinite effects summing to $I_Y\otimes\sigma$ for some density matrix $\sigma$. The value $R_{\mathrm{t}}(A,B)$ is the least $\lambda\in[0,1]$ for which there exist separate noise testers $E=(E_a)_{a\in J}$ and $F=(F_b)_{b\in K}$ and a joint tester $C=(C_{ab})_{(a,b)\in J\times K}$ with
    $$
    \sum_b C_{ab}=(1-\lambda)A_a+\lambda E_a,
    \qquad
    \sum_a C_{ab}=(1-\lambda)B_b+\lambda F_b.
    $$
    Each witness tester has arbitrary tester effects subject to its separately quantified normalization state and the marginal equations. The common normalization $\rho$ and product form are assumptions on $A,B$. For $R_{\mathrm{m}}(P,Q)$, the same equations use noise and joint POVMs on $Y\otimes\operatorname{supp}\rho$, each with effects summing to the identity. The finite-dimensional feasible sets are nonempty and compact. Lean takes their infima, which give the same values as the source's minima.
