# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hoffmann’s cubic average classification time conjecture for HB and HC

## Original statement

    For each rule $A\in\{\mathrm{HB},\mathrm{HC}\}$, let $T_A(n)$ be the expected number of microsteps until the process first reaches the all-zero or all-one configuration. The hitting time is zero from either homogeneous configuration and is $+\infty$ on a run that never reaches one. The expectation averages over both the initial configuration and the site selections.
    
    Prove that there exist a real $C>0$ and a natural number $N$ such that for every positive odd integer $n\ge N$,
    $$
    T_{\mathrm{HB}}(n)\le C n^3\qquad\text{and}\qquad T_{\mathrm{HC}}(n)\le C n^3.
    $$

## Source or original work

    Rolf Hoffmann, Towards New Parity Rules with Asynchronous Updating Inspired by Fatès’s Rule, Section Four, subsection One, page Eight.

## Definitions and assumptions

    Let $n$ be a positive odd integer. Label the cells of a binary ring by $\mathbb Z/n\mathbb Z$, and choose the initial configuration uniformly from all $2^n$ labelled configurations. Fix one rule for the entire run. At each microstep choose a site $i$ uniformly, independently of the starting configuration and all earlier choices. Use the pre-update bits $(L,Z,R,Q)=(x_{i-1},x_i,x_{i+1},x_{i+2})$, with indices taken modulo $n$. For the chosen rule, flip the two bits at $i$ and $i+1$ simultaneously exactly when its condition holds.
    $$
    \begin{aligned}
    \mathrm{HB}&\colon (Z=R)\land\bigl((L\ne Z)\lor(R\ne Q)\bigr),\\
    \mathrm{HC}&\colon (Z=R)\land(L\ne Z).
    \end{aligned}
    $$
    All other bits remain fixed. If the condition fails, the configuration stays the same and the selection still counts as one microstep.
