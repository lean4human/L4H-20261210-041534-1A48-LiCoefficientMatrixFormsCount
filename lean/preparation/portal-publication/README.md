# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Li’s count of coefficient-matrix forms for 2p-term separable qubit states

## Original statement

    For each prime $p$, let $F_p$ be the set of coefficient-matrix forms realized by the factorizations below as the number $n$ of qubits varies. For each factorization, write the occupied computational-basis strings as $B_1<\cdots<B_{2p}$ in increasing binary order and denote their coefficients by $b_i$. The entry of the form in row $r$ and column $j$ is the index $i$ of the combined row and column string $B_i$, with $b_i=\alpha_r\beta_j$ for the corresponding factor coefficients. Count each distinct array of indices once.
    
    Li asks how many forms occur. The proposed count is $|F_p|=2^{p-1}$ for every prime $p$.

## Source or original work

    Dafa Li, A necessary and sufficient condition for genuinely entangled n-qubit states with six non-zero coefficients, arXiv:2510.16561v1 (18 October 2025), DOI 10.48550/arXiv.2510.16561. §6 (Discussion), p. 11, final paragraph asking “How many forms of the corresponding coefficient matrices are there when m = 2p?” The setup and Eq. (58) are on p. 10.

## Definitions and assumptions

    Consider a separable pure state with $2p$ nonzero computational-basis coefficients and a bipartite factorization with two nonzero terms in the row factor and $p$ in the column factor. Every qubit takes both bit values among the occupied basis strings, as required by Li’s exclusion of trivially separable states. The two row-factor strings are complementary on their qubits. Put the string with bit $0$ at the most significant row-factor qubit in the first row. Order the column-factor strings by increasing binary value.
