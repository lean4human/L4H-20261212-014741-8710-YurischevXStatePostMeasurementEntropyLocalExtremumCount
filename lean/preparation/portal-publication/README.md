# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Yurischev’s local-extremum conjecture for post-measurement entropy of two-qubit X states

## Original statement

    The post-measurement entropy in bits is defined by
    
    $$
    \begin{aligned}
    h_4(a_1,a_2,a_3,a_4)&=-\sum_{i=1}^{4} a_i\log_2 a_i,\\
    f_2(x)&=h_4(q_1(x),q_2(x),q_3(x),q_4(x)).
    \end{aligned}
    $$
    
    Here $0\log_2 0=0$. Prove or refute the conjecture that every parameter tuple satisfying the assumptions gives a function $f_2$ with at most one local extremum in $(0,1)$, counting local minima and local maxima together.
    
    A point $x\in(0,1)$ counts as a local extremum if some $\varepsilon>0$ satisfies one of the following conditions. Either $f_2(x)\le f_2(y)$ for every $y\in(0,1)$ with $|y-x|<\varepsilon$, or $f_2(y)\le f_2(x)$ holds for every such $y$.

## Source or original work

    M. A. Yurischev. Extremal properties of conditional entropy and quantum discord for XXZ, symmetric quantum states. Quantum Information Processing 16, article 249 (2017). arXiv version three, 14 April 2017. DOI 10.1007/s11128-017-1701-0. PDF page 22, the unnumbered conjecture after Figure Fifteen in the appendix, specifically its post-measurement entropy clause. PDF page 21, the second displayed equation of the appendix and the definitions immediately below it.

## Definitions and assumptions

    Let $p_1,\ldots,p_5$ be arbitrary real numbers and let $x\in[0,1]$. Define
    
    $$
    \begin{aligned}
    w&=\frac{|p_3+p_4|+|p_3-p_4|}{4},\\
    r_1(x)&=(p_1+p_5 x)^2+4w^2(1-x^2),\\
    r_2(x)&=(p_1-p_5 x)^2+4w^2(1-x^2).
    \end{aligned}
    $$
    
    The four Shannon weights are
    
    $$
    \begin{aligned}
    q_1(x)&=\frac{1+p_2 x+\sqrt{r_1(x)}}{4},\\
    q_2(x)&=\frac{1+p_2 x-\sqrt{r_1(x)}}{4},\\
    q_3(x)&=\frac{1-p_2 x+\sqrt{r_2(x)}}{4},\\
    q_4(x)&=\frac{1-p_2 x-\sqrt{r_2(x)}}{4}.
    \end{aligned}
    $$
    
    Require $q_i(x)\ge 0$ for every $x\in[0,1]$ and each $i\in\{1,2,3,4\}$. The four weights sum to one. The binary Shannon arguments in the appendix are $q_1(x)+q_2(x)$ and $q_3(x)+q_4(x)$, so these inequalities also ensure their nonnegativity.
