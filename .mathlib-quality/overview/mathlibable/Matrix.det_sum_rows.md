# `Matrix.det_sum_rows`

[Inventory M01](../../../PROJECT_OVERVIEW.md#m01) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Same proof with dependent indices](../evidence/ForMathlib/Checks.lean#L223-L234)

## Baseline · Phase 0

[ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:39](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L39) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Kronecker substitution and a chain rule give a nonzero generalized Wronskian with bounded derivative orders.

## Statement · Phase 1

The determinant of rowwise finite linear combinations is a sum over choices of one summand per row, weighted by the products of their coefficients. A square matrix over a commutative ring with a finite decidable row index and a finite choice set for each row.

```lean
∀ {R : Type u_1} {ι : Type u_2} {n : Type u_3} [CommRing R] [Fintype n] [DecidableEq n] (s : n → Finset ι) (c : n → ι → R) (N : n → ι → n → R), (Matrix.of fun μ ν ↦ ∑ i ∈ s μ, c μ i * N μ i ν).det = ∑ f ∈ Fintype.piFinset s, (∏ μ, c μ (f μ)) * (Matrix.of fun μ ν ↦ N μ (f μ) ν).det
```

Apply `MultilinearMap.map_sum_finset` to the row determinant `detRowAlternating`, then extract the scalars with `MultilinearMap.map_smul_univ`.

## Preliminary checks · Phase 2

5 body lines. The one-line definition test does not apply.

**SMALL** · The determinant is definitionally the alternating map on rows.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `determinant multilinear expand linear combinations of rows sum over all choices product of coefficients` | [Miami notes, §1.4](https://www.math.miami.edu/~bruno/algebra3.pdf#page=46) give column multilinearity, equivalently rows after transpose. |
| General | `finite multilinear map sum in each argument indexed by cartesian product multilinear forms determinant expansion` | [Nagoya notes, ch. 6](https://www.math.nagoya-u.ac.jp/~richard/teaching/s2015/Chapter_6.pdf#page=1) give linearity in each argument of a multilinear form. |
| Aliases | `row multilinearity determinant expansion by rows generalized Cauchy Binet rank one choices mixed discriminant` | [Cauchy–Binet](https://academicweb.nd.edu/~andyp/notes/CauchyBinet.pdf#page=1) groups terms for matrix products, a more specialized expansion. |
| nLab | `site:ncatlab.org determinant multilinear expansion sum rows linear combinations` | [de Boor](https://ncatlab.org/nlab/files/deBoor-LinearAlgebra.pdf#page=242) treats the determinant as a multilinear function of columns. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) determinant multilinear expansion sum rows linear combinations` | Column decompositions appeared, without a more general identity. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 determinant multilinear expansion sum rows linear combinations` | [Slater expansion, Appendix A](https://arxiv.org/pdf/2202.09401#page=31) concerns a specialized sum. |
| Local | `clean.tex` | `multilinearity` and `determinant` at 331–342 give row choices with lengths depending on the row. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Ordinary finite multilinearity requires no higher category or algebraic geometry. |

The coefficient product follows from scaling each argument. Alternation plays no role in this step.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `R`, `CommRing` | Standard determinant coefficients. The multilinear expansion itself works over a commutative semiring. |
| `n`, `Fintype`, `DecidableEq` | Finite square shape, with decidable equality for the determinant and product of choice sets. |
| `ι`, `s` | Finite sum per row. A common choice type is unnecessary. |
| `c`, `N` | Weights and row vectors, with weights explicit so their product appears outside the determinant. |

**STRICTLY NARROWER THAN STANDARD** · [Compiled dependent version](../evidence/ForMathlib/Checks.lean#L223) takes `ι : n → Type*`, `s : ∀ i, Finset (ι i)`, `c : ∀ i, ι i → R` and `N : ∀ i, ι i → n → R`. Constant families recover the original.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Standard determinant instances. |
| 2 Filters | Finite sums only. |
| 3 Universal property | No universal construction. |
| 4 Substructures | No subobject. |
| 5 Scalars | MultilinearMap uses the scalar action directly. |
| 6 Categories | No category. |
| 7 Index | Dependent choices allow Fin (r i) in each row. |
| 8 Witness | One detRowAlternating occurrence and one det unfolding. All reasoning uses the underlying MultilinearMap, including the coefficient extraction. |
| 9 Guard | The specialization keeps the same determinant. Changing summand types only changes the indexing. |

**MODERN-IDIOM** · The general multilinear API already accepts dependent summands.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Apply multilinearity in all coordinates, move scalars out, evaluate the function sum. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | map_sum_finset, map_smul_univ and Finset.sum_fn. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `Expand the determinant of a matrix with each row a weighted finite sum as a sum of determinants over all choices of one vector per row` | `Matrix.sum_cramer`, `Matrix.sum_cramer_apply`, `Matrix.det_mul_row`, `Matrix.det_updateRow_sum` |
| Lean Finder v4.28 | `A multilinear map applied to finite sums indexed by a different type at each argument is a sum over dependent functions with products of the scalar weights` | `MultilinearMap.map_sum_finset`, `MultilinearMap.map_sum`, `MultilinearMap.map_sum_finset_aux`, `MultilinearMap.sum_apply` |
| Loogle | `Matrix.det, Finset.sum, Fintype.piFinset` | No result |
| LeanSearch | `Expand the determinant of a matrix with each row a weighted finite sum as a sum of determinants over all choices of one vector per row` | `Matrix.sum_cramer`, `Matrix.det_updateRow_add`, `Matrix.det_updateRow_sum`, `Matrix.det_succ_row_zero` |
| LeanSearch | `A multilinear map applied to finite sums indexed by a different type at each argument is a sum over dependent functions with products of the scalar weights` | `MultilinearMap.map_sum_finset_aux`, `MultilinearMap.map_sum`, `MultilinearMap.map_update_sum`, `MultilinearMap.map_sum_finset` |
| Local source (symbol index warming) | `map_sum_finset` | `ContinuousAlternatingMap.map_sum_finset`, `ContinuousMultilinearMap.map_sum_finset`, `MultilinearMap.map_sum_finset`, `MultilinearMap.map_sum_finset_aux` |
| Pinned tree `rg` | `det_sum_rows\|det.*sum.*row\|det.*row.*sum\|det_sum_.*[fF]inset\|map_sum_finset\|detRowAlternating\.toMultilinearMap\|theorem map_smul_univ\|lemma map_smul_univ` | LinearAlgebra/Multilinear/Basic.lean 620 and 1161 provide both general identities. Matrix/Determinant/Basic.lean 428 updates just one row. |



Additional Loogle checks found `MultilinearMap.map_sum_finset` for `MultilinearMap, Fintype.piFinset, Finset.sum` and Leibniz expansions for `Matrix.det, Finset.sum, Finset.prod`.

**Phase 5.5** · Entrywise sums and products are canonical. No redundant arguments. **RESTATE-BEFORE-SHIP** with dependent indices if retained locally.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.hasseWronskian_kroneckerSubst_eq_sum`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| None | Neither explicit references nor elaborated caller edges |

Searching both trees for `det_sum_rows`, `detRowAlternating`, `map_sum_finset` and determinant sums found no inline duplicate. Only the private Kronecker expansion at line 238 uses this lemma.

**COMPOSABLE** · The single-row update falls short. The following mathlib-only proof compiled for the dependent version in `M01Composition.lean` with `Matrix` open.

```lean
  simpa only [MultilinearMap.map_smul_univ, Finset.sum_fn] using!
    (detRowAlternating (R := R) (n := n)).toMultilinearMap.map_sum_finset
      (fun μ i ↦ c μ i • N μ i) s
```

## Verdict · NO-composable-from-mathlib

The only mathematical inputs are `MultilinearMap.map_sum_finset` and `MultilinearMap.map_smul_univ` in Mathlib/LinearAlgebra/Multilinear/Basic.lean 620,1161. `Finset.sum_fn` is generated in Mathlib/Algebra/BigOperators/Pi.lean 51. `Matrix.detRowAlternating` is the defining map in Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean 55–61.

The caller replacement also compiled in `M01Caller.lean`. Use `R := Polynomial R`, `n := Fin l`, and `fun μ d ↦ c μ d • fun ν ↦ kroneckerSubst k (hasseDeriv d (φ ν))`. Combine the two simp rules with the caller's existing rewrites and `Matrix.of_apply` in `simpa only … using!`. Remove the public wrapper and keep the expansion local to this proof.
