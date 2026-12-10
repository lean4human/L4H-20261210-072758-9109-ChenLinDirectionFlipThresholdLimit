# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does the tournament anti-Sidorenko direction-flip threshold ratio converge? (Chen–Lin, Question 6.1)

## Original statement

    For a positive integer $k$, let $P_k(x)$ be the orientation of the path on vertices $v_0,\ldots,v_k$ given by $x=(x_1,\ldots,x_k)\in\{-1,1\}^k$. The $i$th edge points from $v_{i-1}$ to $v_i$ if $x_i=1$ and from $v_i$ to $v_{i-1}$ if $x_i=-1$. A direction flip is an internal vertex $v_i$ with $x_i x_{i+1}=-1$.
    
    For a finite nonempty tournament $T$, let $\operatorname{Hom}(P_k(x),T)$ be the set of all arc-preserving vertex maps from $P_k(x)$ to $T$. The path $P_k(x)$ is tournament anti-Sidorenko if, for every such $T$,
    $$
    t(P_k(x),T)=\frac{|\operatorname{Hom}(P_k(x),T)|}{|V(T)|^{k+1}}\le 2^{-k}.
    $$
    
    Let $f(k)$ be the largest $m\in\{0,1,\ldots,k\}$ such that every orientation of the $k$-edge path with strictly fewer than $m$ direction flips is tournament anti-Sidorenko. Does the real limit $\lim_{k\to\infty} f(k)/k$ exist?

## Source or original work

    Hao Chen and Yupeng Lin, Oriented Paths with Few Direction Flips Are Tournament Anti-Sidorenko, arXiv:2609.14655v1 (13 September 2026), DOI 10.48550/arXiv.2609.14655. §6, Question 6.1, printed and PDF p. 19. Homomorphism density is on p. 1. Definition 1.2, the sign encoding, and the definition of f(k) are on p. 2.

## Definitions and assumptions

    A tournament has no loops and has exactly one directed edge between each pair of distinct vertices. The homomorphism count includes noninjective maps that preserve every arc. The limit is taken through all positive integer lengths.
