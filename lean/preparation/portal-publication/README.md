# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Utagi–Banerjee–Srikanth conjecture on purely non-unital eternal non-Markovianity

## Original statement

    Is purely non-unital eternal non-Markovianity impossible in every finite dimension? More precisely, is the following conjecture true?
    
    For every integer $d\ge 2$, take a real-time family $\Phi_t$ of complex-linear maps on $M_d(\mathbb C)$ that are completely positive and trace preserving for $t\ge 0$, with $\Phi_0(X)=X$ for every $X$. Suppose $\Phi_t(I_d)\ne I_d$ at every $t>0$. Define the translation-free part by
    $$
    U_t(X)=\Phi_t(X)-\frac{\operatorname{Tr}(X)}{d}\bigl(\Phi_t(I_d)-I_d\bigr).
    $$
    Assume that for every $0\le s\le t$ there is a completely positive trace-preserving complex-linear map $V_{t,s}$ on $M_d(\mathbb C)$ with $U_t=V_{t,s}\circ U_s$. Then it is impossible that, at every $t>0$, there exists a time-local generator $L_t$ satisfying
    $$
    \left.\frac{\mathrm d}{\mathrm du}\Phi_u(X)\right|_{u=t}=L_t(\Phi_t(X))
    \qquad (X\in M_d(\mathbb C))
    $$
    and failing conditional complete positivity.

## Source or original work

    Shrikant Utagi, Subhashish Banerjee and R. Srikanth. On the eternal non-Markovianity of non-unital quantum channels. International Journal of Quantum Information 22(1), 2350039 (2024). Equations (9)–(11) and Definition 1 with the question immediately following in Section I, and the conjecture at the ends of Sections IV and V. The locators are on pp. 3–4 and 11 of arXiv:2203.10625v2.

## Definitions and assumptions

    The derivative is entrywise with respect to real time, and each $L_t$ is complex-linear. For a complex-linear map $A$, use the output-first Choi matrix with entries $J(A)_{(i,a),(j,b)}=[A(E_{ab})]_{ij}$, where $E_{ab}$ is a matrix unit. Complete positivity means that $J(A)$ is positive semidefinite, and trace preservation is tested on all matrices. Conditional complete positivity of $L$ means that $\operatorname{Re}(v^*J(L)v)\ge 0$ for every $v\in\mathbb C^{d^2}$ with $\sum_{i=1}^d v_{(i,i)}=0$. The eternal criterion tests every positive time and allows the negative direction to vary with time or the negativity to tend to zero.
