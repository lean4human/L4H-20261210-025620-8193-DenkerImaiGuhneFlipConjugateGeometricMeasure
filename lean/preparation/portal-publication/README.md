# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Denker–Imai–Gühne conjecture on the geometric measure of entanglement in flip-conjugate symmetric subspaces

## Original statement

    Let $d\ge 2$ be an integer and use the standard product basis of $(\mathbb C^d)^{\otimes 3}$. Set
    $$
    z_d=\frac12\left(1+\mathrm{i}\sqrt{\frac{d+1}{d-1}}\right),
    \qquad
    \lvert\phi_n\rangle=
    \frac{\overline{z_d}\sum_{i=0}^{d-1}\lvert i n i\rangle+
    z_d\sum_{i=0}^{d-1}\lvert i i n\rangle}{\sqrt{d+1}}
    \quad (0\le n<d).
    $$
    Let $\mathcal H_{\mathcal I}$ and $\mathcal H_{\overline{\mathcal I}}$ be the complex spans of the vectors $\lvert\phi_n\rangle$ and their coordinatewise complex conjugates, respectively. For a unit vector $\psi$, define its geometric measure of entanglement by
    $$
    G(\psi)=1-\max_{\|a\|=\|b\|=\|c\|=1}
    \bigl|\langle a\otimes b\otimes c\mid\psi\rangle\bigr|^2 ,
    \qquad a,b,c\in\mathbb C^d.
    $$
    The conjecture asserts that for every such $d$ and every unit vector $\psi$ in either $\mathcal H_{\mathcal I}$ or $\mathcal H_{\overline{\mathcal I}}$,
    $$
    G(\psi)=1-\frac{d^2}{(d^2-1)(d+1)}.
    $$

## Source or original work

    Sophia Denker, Satoya Imai and Otfried Gühne, Chiral Symmetries and Multiparticle Entanglement, arXiv:2506.15609v1 (2025). Appendix H.2, p. 21, Conjecture, Eq. (H4). The two subspaces are defined in §VI, p. 5, Eqs. (17)–(18), and in Appendix H, p. 20, Eq. (H1) and the following sentence.

## Definitions and assumptions

    The local dimension $d$ is an integer at least $2$. The state $\psi$ is a unit vector in either of the two specified complex subspaces. Each of the three product factors in the definition of $G$ is a unit vector for the usual Euclidean norm.
