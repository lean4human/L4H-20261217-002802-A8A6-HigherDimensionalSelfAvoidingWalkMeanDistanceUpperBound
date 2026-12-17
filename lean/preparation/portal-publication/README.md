# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Square-root upper bound for the mean endpoint distance of self-avoiding walks in dimension three and higher

## Original statement

    For every fixed integer dimension $d\ge 3$, is the mean Euclidean endpoint distance of a uniformly chosen $n$-step self-avoiding walk bounded above on the square-root scale?
    
    $$D_d(n)=O_d(\sqrt n)\qquad(n\to\infty).$$
    
    Equivalently, for each such $d$, do there exist a real constant $C>0$ and an integer $N\ge 1$, both allowed to depend on $d$, such that $D_d(n)<C\sqrt n$ for every integer $n\ge N$?

## Source or original work

    Paul Erdős, Some unsolved problems, Magyar Tud. Akad. Mat. Kutató Int. Közl. 6 (1961), 221–254. Printed p. 254, item 5, second paragraph, final clause on the expected-distance bound in dimension three and higher. Erdős Problems, no. 529, second question.

## Definitions and assumptions

    For a positive integer $d$ and a nonnegative integer $n$, let $\mathcal W_{d,n}$ be the set of walks $\omega=(\omega_0,\ldots,\omega_n)$ in $\mathbb Z^d$ with $\omega_0=0$, increments $\omega_{t+1}-\omega_t\in\{\pm e_1,\ldots,\pm e_d\}$ for $0\le t<n$, and pairwise distinct vertices $\omega_0,\ldots,\omega_n$. The vectors $e_1,\ldots,e_d$ are the coordinate unit vectors.
    
    Choose a walk uniformly from $\mathcal W_{d,n}$. This is the law of the $n$-step simple random walk conditioned on having no repeated vertices. The set contains the walk that takes every step in direction $e_1$. Its mean Euclidean endpoint distance is
    
    $$D_d(n)=\frac{1}{|\mathcal W_{d,n}|}\sum_{\omega\in\mathcal W_{d,n}}\|\omega_n\|_2,\qquad \|x\|_2=\sqrt{\sum_{j=1}^d x_j^2}.$$
