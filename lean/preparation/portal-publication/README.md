# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sanz–Wolf–Pérez-García–Cirac’s four-level U(1) matrix-product state problem

## Original statement

    In §IV, Sanz, Wolf, Pérez-García and Cirac ask whether the noninjectivity obstruction persists for spin $3/2$. In the four-level interpretation following the general-generator setting of Example 11, must every family satisfying the assumptions below be noninjective?
    
    For a natural block length $n$, the boundary-to-state map has the following amplitudes on words $w\in\{0,1,2,3\}^n$.
    $$
    \Gamma_n(X)(w)=\operatorname{tr}\!\left(XA_{w_0}\cdots A_{w_{n-1}}\right),
    \qquad X\in M_D(\mathbb C).
    $$
    The family is injective if $\Gamma_n$ is injective for some $n\in\mathbb N$, with the empty product interpreted as $I_D$. The Lean target asserts that every family under the stated assumptions fails this condition.

## Source or original work

    M. Sanz, M. M. Wolf, D. Pérez-García and J. I. Cirac, Matrix Product States: Symmetries and two-body Hamiltonians, Phys. Rev. A 79, 042308 (2009), arXiv:0901.2223v1. DOI 10.1103/PhysRevA.79.042308.

## Definitions and assumptions

    Let $D\in\mathbb N$ be the bond dimension, and let $A_0,\ldots,A_3\in M_D(\mathbb C)$ be nonzero matrices with $\sum_{k=0}^3 A_kA_k^\dagger=I_D$. Let $W$ be a unitary $4\times4$ matrix. The four generator eigenvalues $\lambda_0,\ldots,\lambda_3$ are real and nonzero, and at least two are unequal. At angle $\varphi\in\mathbb R$ set
    $$
    u(\varphi)=W\operatorname{diag}\!\left(e^{i\varphi\lambda_0},\ldots,e^{i\varphi\lambda_3}\right)W^\dagger .
    $$
    At each positive chain length $N$, the periodic amplitude vector has coordinates $\Psi_N(w)=\operatorname{tr}(A_{w_0}\cdots A_{w_{N-1}})$ for words $w\in\{0,1,2,3\}^{N}$. Assume that for every real $\varphi$ and every positive $N$, there is a real phase angle $\theta$ such that
    $$
    u(\varphi)^{\otimes N}\Psi_N=e^{i\theta}\Psi_N .
    $$
    This is an equality of amplitude vectors, including when a vector vanishes. The phase angle may depend on $\varphi$ and $N$.
