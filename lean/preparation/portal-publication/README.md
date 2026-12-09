# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cereceda’s conjecture on the maximum violation in Cabello’s three-qubit nonlocality argument

## Original statement

    Is the maximum of $C=P-Q$ over all unit pure three-qubit states and local projective observables satisfying the conditions below equal to $\frac{9}{64}$, attained by the maximally entangled Greenberger–Horne–Zeilinger (GHZ) state
    $$
    |\psi_{\mathrm{GHZ}}\rangle=\frac{|v_1v_2v_3\rangle+|w_1w_2w_3\rangle}{\sqrt{2}},
    $$
    where $(|v_k\rangle,|w_k\rangle)$ is an orthonormal basis of qubit $k$ for each $k$? The conjecture asserts both the universal bound $C\le \frac{9}{64}$ and the existence of local projective observables giving equality on a state of this form.

## Source or original work

    José Luis Cereceda, “Cabello’s nonlocality for generalized three-qubit GHZ states,” arXiv:1609.04763v2 (25 September 2016). Section 2, p. 6, final paragraph after Eq. (15), beginning “Motivated by this fact, we conjecture that”. The projective observables and Eqs. (2)–(6) are on p. 3. Section 4, p. 10, first paragraph restates the conjecture for entangled states under arbitrary local projective measurements.

## Definitions and assumptions

    Let $\psi$ be a unit vector in $(\mathbb C^2)^{\otimes 3}$. Each qubit $k\in\{1,2,3\}$ has two projective observables $U_k,D_k$ with eigenvalues $+1,-1$, each specified by its ordered orthonormal eigenbasis. Write $\Pr_\psi(X_1,X_2,X_3\mid a_1a_2a_3)$ for the joint outcome probability. For the outcome eigenvectors $e_1,e_2,e_3$, this probability is $\bigl|\langle e_1\otimes e_2\otimes e_3\mid\psi\rangle\bigr|^2$.
    
    Set $P=\Pr_\psi(U_1,U_2,U_3\mid +{+}{+})$ and $Q=\Pr_\psi(D_1,D_2,D_3\mid -{-}{-})$. Require $Q>0$ and
    $$
    \Pr_\psi(D_1,U_2,U_3\mid +{+}{+})=
    \Pr_\psi(U_1,D_2,U_3\mid +{+}{+})=
    \Pr_\psi(U_1,U_2,D_3\mid +{+}{+})=0.
    $$
