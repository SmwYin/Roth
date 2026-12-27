# `MvPolynomial.genWronskian_eq_zero_of_not_linearIndependent`

[Inventory M05](../../../PROJECT_OVERVIEW.md#m05) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [General row indices](../evidence/ForMathlib/Checks.lean#L107-L126) · [Regularity for multivariate Wronskians](../evidence/ForMathlib/Checks.lean#L1120-L1151)

## Baseline · Phase 0

[ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:75](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L75) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Kronecker substitution and a chain rule give a nonzero generalized Wronskian with bounded derivative orders.

## Statement · Phase 1

Every generalized Wronskian of a linearly dependent family is zero. A finite family dependent over its coefficient domain and any choice of derivative orders. The characteristic is unrestricted.

```lean
∀ {σ : Type u_1} {l : ℕ} {R : Type u_2} [CommRing R] [IsDomain R] (D : Fin l → σ →₀ ℕ) {φ : Fin l → MvPolynomial σ R}, ¬LinearIndependent R φ → MvPolynomial.genWronskian D φ = 0
```

Apply `Matrix.det_eq_zero_of_not_linearIndependent` to the row maps `hasseDeriv (D μ)` over the coefficient ring.

## Preliminary checks · Phase 2

2 body lines. The one-line definition test does not apply.

**SMALL** · The proof treats derivatives as linear maps.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `generalized Wronskians of linearly dependent multivariate polynomial families vanish partial derivatives determinant` | [Diophantine approximation notes, p. 143](https://web.math.princeton.edu/mathlab/jr02/diophantine.pdf#page=143) use differential operators on a polynomial family. |
| General | `determinant of images under linear maps zero if columns linearly dependent integral domain scalar restriction` | [Voutsadakis, ch. 11](https://www.voutsadakis.com/TEACH/LECTURES/ABSALGII/Chapter11.pdf#page=67) relates dependence of columns to a zero determinant over integral domains. |
| Aliases | `Wronskian determinants generalized Hasse Schmidt derivatives linearly dependent imply identically zero positive characteristic` | [IMPA notes](https://library.impa.br/cbm/25CBM/25CBM_10.pdf#page=25) discuss higher Wronskians in positive characteristic. |
| nLab | `site:ncatlab.org generalized Wronskians linear dependence multivariate polynomial vanishing determinant` | [nLab](https://ncatlab.org/nlab/show/Wronskian) gives ordinary derivative rows. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) generalized Wronskians linear dependence multivariate polynomial vanishing determinant` | Multivariate independence discussions mainly consider the converse. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 generalized Wronskians linear dependence multivariate polynomial vanishing determinant` | [Etesse (2021)](https://arxiv.org/abs/2108.02993) treats holomorphic functions. The filtered query also returned [Karp, revised 2023](https://arxiv.org/abs/2110.02301), on polynomial subspaces. |
| Local | `clean.tex` | `Wronskian` and `linearly dependent` at 206–223 apply the scalar relation to every derivative. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | The implication uses finite linear algebra alone, without higher categories or schemes. |

The domain proof needs neither a characteristic restriction nor an order bound.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ`, `D`, `φ` | Arbitrary variables, prescribed operators and input columns. Only linearity of each operator matters. |
| `l` | Any common finite labels suffice, as in the [checked version](../evidence/ForMathlib/Checks.lean#L123). |
| `R`, `CommRing`, `IsDomain` | Signed determinant over a commutative ring. NoZeroDivisors suffices. Over ℤ/4 the constant singleton 2 is dependent but its order-zero determinant is 2. |
| `h` | The independent singleton 1 has order-zero determinant one. |

**STRICTLY NARROWER** · The compiled `M05Regular.lean` proves that dependence forces the determinant outside `nonZeroDivisors` over any commutative ring. It recovers zero under `NoZeroDivisors`. A relation with a regular coefficient also gives zero without that class.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | NoZeroDivisors removes the nontriviality requirement. |
| 2 Filters | No limits. |
| 3 Universal property | No universal object. |
| 4 Substructures | No submodule required. |
| 5 Scalars | Restrict scalars from the polynomial ring to R. |
| 6 Categories | No categorical ingredient. |
| 7 Index | Fintype and DecidableEq replace Fin l. |
| 8 Witness | Zero genWronskian occurrences and one hasseDeriv occurrence. The argument accepts arbitrary linear maps, as in the checked alternating construction. |
| 9 Guard | Nonregularity is weaker than equality to zero for rings with zero divisors. Keep those conclusions distinct. |

**MODERN-IDIOM** · [Alternating formulation](../evidence/ForMathlib/Checks.lean#L899) specializes to the finite Wronskian at line 929 and supports `AlternatingMap.map_linearDependent`.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Pull independence of columns back along the tuple of linear maps. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | Use the existing column theorem directly in place of P01. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `For any chosen derivative orders the generalized Wronskian of a linearly dependent family of multivariate polynomials is zero over a domain` | `Polynomial.wronskian_self_eq_zero`, `Polynomial.wronskian_zero_right`, `Polynomial.wronskian_zero_left`, `Polynomial.isAlt_wronskianBilin` |
| Lean Finder v4.28 | `A determinant of linear maps applied to a dependent family of vectors indexed by any finite type is zero over a domain` | `LinearMap.det_zero'`, `LinearMap.det_zero''`, `Matrix.det_vecMulVec`, `Matrix.detRowAlternating` |
| Loogle | `Matrix.det, LinearIndependent, _ = 0` | `Matrix.det_eq_zero_of_not_linearIndependent_cols`, `Matrix.det_eq_zero_of_not_linearIndependent_rows` |
| LeanSearch | `For any chosen derivative orders the generalized Wronskian of a linearly dependent family of multivariate polynomials is zero over a domain` | `Polynomial.wronskian`, `IsCoprime.wronskian_eq_zero_iff`, `Polynomial.wronskianBilin`, `Polynomial.wronskian_self_eq_zero` |
| LeanSearch | `A determinant of linear maps applied to a dependent family of vectors indexed by any finite type is zero over a domain` | `Matrix.det_eq_zero_of_not_linearIndependent_rows`, `Matrix.det_eq_zero_of_not_linearIndependent_cols`, `Matrix.det_vecMulVec`, `Module.Basis.det_comp` |
| Local source (symbol index warming) | `det_eq_zero_of_not_linearIndependent` | `Matrix.det_eq_zero_of_not_linearIndependent_cols`, `Matrix.det_eq_zero_of_not_linearIndependent_rows` |
| Pinned tree `rg` | `det_eq_zero_of_not_linearIndependent\|linearIndependent_cols_of_det_ne_zero\|[Ww]ronskian.*[lL]inearIndependent\|theorem LinearIndependent.of_comp\|lemma LinearIndependent.of_comp\|theorem LinearIndependent.restrict_scalars\|theorem map_linearDependent` | LinearAlgebra/Matrix/Determinant/Basic.lean 496 handles columns. LinearAlgebra/Alternating/Basic.lean 785 handles dependence given an alternating map. |



Extra Loogle searches for `LinearIndependent, AlternatingMap, _ = 0` and `LinearIndependent, LinearMap, Function.comp` found `AlternatingMap.map_linearDependent` and `LinearIndependent.of_comp`.

**Phase 5.5** · Canonical zero orientation. No dead arguments. **RESTATE-BEFORE-SHIP** if retained, using arbitrary labels and dropping the nontriviality part of IsDomain.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.linearIndependent_iff_exists_genWronskian_ne_zero`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| None | Neither explicit references nor elaborated caller edges |

Searching both trees for Wronskian dependence and the column determinant lemmas found only the parallel univariate specialization and no repeated multivariate proof.

**COMPOSABLE** · The following proof compiled in `P01Use.lean`. The input linear maps are exactly those in the unfolded definition.

```lean
  Matrix.det_eq_zero_of_not_linearIndependent_cols fun hc ↦
    h (LinearIndependent.of_comp (LinearMap.pi fun i : Fin l ↦ MvPolynomial.hasseDeriv (D i))
      (hc.restrict_scalars' R))
```

## Verdict · NO-composable-from-mathlib

Under Mathlib/LinearAlgebra, the three lemmas are `Matrix.det_eq_zero_of_not_linearIndependent_cols` in Matrix/Determinant/Basic.lean 496, `LinearIndependent.of_comp` in LinearIndependent/Defs.lean 312 and `LinearIndependent.restrict_scalars'` in LinearIndependent/Basic.lean 85. `LinearMap.pi` in Pi.lean 56 bundles the rows.

Replace the argument to `hD` at line 288 with the displayed term under `fun h ↦`. Remove the wrapper unless kept as a local convenience. Evaluate the broader regularity statement separately.
