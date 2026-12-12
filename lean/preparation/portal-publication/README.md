# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does the Hilbert–Schmidt variant of Grothendieck’s inequality hold with constant one?

## Original statement

    Does the inequality
    $$
    \left\|\sum_{x=1}^{n}\sum_{y=1}^{m}M_{xy}u_xv_y^{\mathsf T}\right\|_{\mathrm F}
    \le \beta_{\mathrm C}(M)
    $$
    hold for every pair of integers $n,m\ge 4$, every positive integer $r$, every real matrix $M\in\mathbb R^{n\times m}$, and all choices of unit vectors $u_1,\ldots,u_n,v_1,\ldots,v_m\in\mathbb R^r$?

## Source or original work

    Shengjun Wu, Measurement-order dependence bounds uncertainty, contextuality, steering, and Bell nonlocality, arXiv preprint, 2026. First version. Section Five, subsection A, printed page nine, defines the classical bound. Subsection B, Proposition Two and Equation Twenty, printed page eleven, give the inequality and its open range. Section Eight, printed page fifteen, restates the question.

## Definitions and assumptions

    For a real $r\times r$ matrix $A$, its Hilbert–Schmidt norm is $\|A\|_{\mathrm F}=(\sum_{i=1}^{r}\sum_{j=1}^{r}A_{ij}^{2})^{1/2}$. The outer product $u_xv_y^{\mathsf T}$ has entries $(u_x)_i(v_y)_j$. The vectors have Euclidean norm one.
    
    The classical bound is the maximum over all pairs of deterministic sign assignments.
    $$
    \beta_{\mathrm C}(M)=
    \max_{\substack{s\in\{-1,1\}^{n}\\t\in\{-1,1\}^{m}}}
    \sum_{x=1}^{n}\sum_{y=1}^{m} M_{xy}s_xt_y.
    $$
