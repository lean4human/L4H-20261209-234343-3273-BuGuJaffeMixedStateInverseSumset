# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bu–Gu–Jaffe’s single-qudit mixed-state quantum inverse sumset bound

## Original statement

    Let $d$ be prime and let $s,t\in\mathbb Z_d$ be nonzero with $s^2+t^2=1$. For a density matrix $\rho$ on $\mathbb C^d$, set $\sigma=\mathcal M(\rho)$ and $\tau=\rho\boxtimes_{s,t}\rho$, where $\mathcal M$ is the mean state and $\boxtimes_{s,t}$ is the quantum convolution of Definition 10. Put
    $$
    \delta_q[\rho]=\exp(S(\tau)-S(\rho)),\qquad R=\operatorname{rank}(\sigma),\qquad
    \lambda=(1-\operatorname{MG}(\rho))^2,\qquad
    A=1+\lambda\bigl(R\operatorname{Tr}(\rho^2)-1\bigr).
    $$
    Does every such choice and every real $C$ with $1<\delta_q[\rho]\le C$, $A>0$, and $\log R-\log A>0$ satisfy the bound proposed in Remark 45?
    $$
    D(\rho\Vert\sigma)\le \frac{\log R}{\log R-\log A}\log C.
    $$

## Source or original work

    Kaifeng Bu, Weichen Gu and Arthur Jaffe, Quantum Ruzsa Divergence to Quantify Magic, IEEE Transactions on Information Theory 71(4) (2025), 2726–2740, DOI 10.1109/TIT.2025.3543276. Cited version arXiv:2401.14385v3 (23 March 2026). §IV.D, PDF p. 13, Remark 45, Eq. (58), in the sentence beginning “In addition, we also expect that the property (2) in Theorem 44 holds”. The doubling hypothesis comes from Theorem 44(2), PDF p. 12.

## Definitions and assumptions

    A density matrix is positive semidefinite with trace one. The convolution is
    $$
    \rho\boxtimes_{s,t}\eta=\operatorname{Tr}_B\!\left[U_{s,t}(\rho\otimes\eta)U_{s,t}^{\dagger}\right],
    \qquad U_{s,t}|i,j\rangle=|si+tj,-ti+sj\rangle .
    $$
    For odd $d$, let $\omega=\exp(2\pi\mathrm i/d)$ and $\zeta=\omega^{(d+1)/2}$. On the computational basis use $Z|i\rangle=\omega^i|i\rangle$, $X|i\rangle=|i+1\rangle$ and $w(p,q)=\zeta^{-pq}Z^pX^q$. The characteristic function is $\Xi_\rho(p,q)=\operatorname{Tr}(\rho w(-p,-q))$. The mean state is the Weyl reconstruction using only coefficients of modulus one.
    $$
    \mathcal M(\rho)=\frac{1}{d}\sum_{\substack{p,q\in\mathbb Z_d\\|\Xi_\rho(p,q)|=1}}\Xi_\rho(p,q)w(p,q).
    $$
    The magic gap $\operatorname{MG}(\rho)$ is one minus the largest modulus among the nonzero coefficients of modulus different from one, with gap zero if that set is empty.
    The entropies use natural logarithms, with $S(\rho)=-\operatorname{Tr}(\rho\log\rho)$ and $D(\rho\Vert\sigma)=\operatorname{Tr}\bigl[\rho(\log\rho-\log\sigma)\bigr]$ on the support of $\sigma$. The Lean definitions use the real parts of the matrix trace expressions and the spectral logarithm with value zero at zero. The admissible pair requirement makes the binary convolution case vacuous at $d=2$.
