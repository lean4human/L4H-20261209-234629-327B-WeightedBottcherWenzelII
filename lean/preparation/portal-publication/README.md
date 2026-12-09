# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Weighted Böttcher–Wenzel inequality, Conjecture 1(ii)

## Original statement

    Let $n\ge 1$ and let $\omega\in M_n(\mathbb C)$ be positive definite. Does the following inequality hold for every $A,B\in M_n(\mathbb C)$?
    $$
    \|[A,B]\|_\omega \le \sqrt{\frac{\lambda_{\min}+\lambda_{\max}}{\lambda_{\min}}}\,\|A\|_\omega\,\|B\|_F.
    $$

## Source or original work

    Aina Mayumi, Gen Kimura, Hiromichi Ohno and Dariusz Chruściński, “Böttcher-Wenzel inequality for weighted Frobenius norms and its application to quantum physics”, arXiv:2403.04199v2, 4 April 2024. Journal DOI 10.1016/j.laa.2024.07.013. §2, Conjecture 1(ii), Eq. (15), p. 6. The constant is given in Eq. (8), p. 4. The equality example is on p. 7.

## Definitions and assumptions

    The commutator is $[A,B]=AB-BA$. For any $X\in M_n(\mathbb C)$, the weighted and ordinary Frobenius norms satisfy $\|X\|_\omega^2=\operatorname{tr}(X^*X\omega)$ and $\|X\|_F^2=\operatorname{tr}(X^*X)$, where $X^*$ is the conjugate transpose. The endpoints $\lambda_{\min}$ and $\lambda_{\max}$ are the actual smallest and largest eigenvalues of $\omega$, so $0<\lambda_{\min}\le\lambda_{\max}$. In dimension $1$ the inequality is automatic because the commutator vanishes.
