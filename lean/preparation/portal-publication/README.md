# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Injectivity of the elementary symmetric partition map

## Original statement

    For every integer $k\ge 1$ and every integer $n\ge 0$, the map $\operatorname{pre}_k$ is injective on the partitions of $n$ with length at least $k$. Thus, if two such partitions $\lambda$ and $\mu$ have the same image partition, then $\lambda=\mu$.

## Source or original work

    Cristina Ballantine, George Beck, Mircea Merca and Bruce E. Sagan, Elementary symmetric partitions, arXiv 2409.11268v3, Section 1, Conjecture 1.

## Definitions and assumptions

    A partition of $n$ is a weakly decreasing list $\lambda=(\lambda_1,\ldots,\lambda_\ell)$ of positive integers summing to $n$. Its length is $\ell$. The empty list is the unique partition of $0$.
    
    The parts of $\operatorname{pre}_k(\lambda)$ are the products $\lambda_{i_1}\cdots\lambda_{i_k}$ over all choices $1\le i_1<\cdots<i_k\le\ell$. Each choice of positions contributes one part. Equal products are retained with multiplicity, and equality of image partitions means equality of their multisets of parts.
