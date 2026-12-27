# `Polynomial.hasseWronskian_eq_zero_of_not_linearIndependent`

[Inventory P10](../../../PROJECT_OVERVIEW.md#p10) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Two statements over general rings](../evidence/ForMathlib/Checks.lean#L1039-L1069)

## Baseline · Phase 0

[ForMathlib/RingTheory/Polynomial/Wronskian.lean:141](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L141) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The determinant of the first Hasse derivatives detects dependence over characteristic-zero domains.

## Statement · Phase 1

Every linearly dependent family of polynomials has zero Hasse Wronskian. The coefficient ring is an integral domain of arbitrary characteristic and the family is dependent over that ring.

```lean
∀ {l : ℕ} {R : Type u_1} [CommRing R] [IsDomain R] {φ : Fin l → Polynomial R}, ¬LinearIndependent R φ → Polynomial.hasseWronskian φ = 0
```

Apply `Matrix.det_eq_zero_of_not_linearIndependent` to the linear Hasse derivative operators with values in the polynomial domain.

## Preliminary checks · Phase 2

1 body line. The one-line definition test does not apply.

**SMALL** · The easy direction holds independently of the characteristic-zero converse.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `linear dependence implies vanishing Hasse Wronskian finite family polynomials over arbitrary characteristic field` | [ECCC 2026/029, p. 16](https://eccc.weizmann.ac.il/report/2026/029/download/#page=16) puts characteristic bounds on the two-way criterion. |
| General | `Wronskian determinant dependent polynomials integral domain regular coefficients relations torsion free module linear maps` | [Differential Galois notes](https://ksda.ccny.cuny.edu/PostedPapers/drings.pdf#page=31) consider dependence over the constant field. |
| Aliases | `Wronskian criterion linear dependence polynomial determinant positive characteristic linearly dependent implies vanishing` | [Corollary 3.12.3](https://ksda.ccny.cuny.edu/PostedPapers/intro.pdf#page=77) also concerns a differential field. |
| nLab | `site:ncatlab.org Wronskian polynomial linear dependence implies zero characteristic` | [Wronskian](https://ncatlab.org/nlab/show/Wronskian) uses ordinary differential operators. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) Wronskian polynomial linear dependence implies zero characteristic` | Discussion largely concerns the converse and multiple variables. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 Wronskian polynomial linear dependence implies zero characteristic` | [Karp, revised 2023, p. 2](https://arxiv.org/pdf/2110.02301#page=2) states vanishing for dependent families. |
| Local | `clean.tex` | `Wronskian`, `linear relation`, lines 166–173. A rational linear relation passes to the columns. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | No geometric or higher categorical input. |

A relation over constants survives any collection of linear operators. Over a domain at least one coefficient of a nontrivial relation is regular, which suffices for determinant vanishing.

## Generality and essentiality · Phases 4 and 5.5c

| Argument | Role and necessity |
|---|---|
| R, CommRing | Scalar coefficients and signed polynomial determinant. |
| IsDomain | NoZeroDivisors suffices by handling the trivial ring. Genuine zero divisors can break the conclusion. |
| l, φ | Arbitrary finite size and polynomial columns. |
| h | Required. A singleton 1 over ℤ has determinant 1. |

**STRICTLY NARROWER** · `trials/P10.lean` passed cleanly with NoZeroDivisors. Over arbitrary commutative rings it verified that dependence makes the determinant nonregular, and separately that a relation with one regular coefficient forces zero. [Checks.lean 760–779](../evidence/ForMathlib/Checks.lean#L760) treats linear observations in a larger ring when differences of distinct scalar images are regular.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | NoZeroDivisors suffices. |
| 2 Filters | No limits. |
| 3 Universal property | LinearMap.pi collects all observations. |
| 4 Substructures | No bundled subspace needed. |
| 5 Scalars | Use regular coefficients to allow zero divisors. |
| 6 Categories | No categories. |
| 7 Index | Any finite labels for the generic matrix result. |
| 8 Witness | Zero explicit hasseWronskian occurrences and one hasseDeriv used as a linear map. |
| 9 Guard | Over ℤ/4 the singleton constant 2 has relation 2 • 2 = 0 but determinant 2. Arbitrary dependence does not imply zero there. |

**Modern idiom** · `AlternatingMap.map_linearDependent` applies if the proposed alternating map is added. The column argument works today.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Apply determinant vanishing to dependent columns over R[X] and pull independence back to R. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | The existing restriction and composition lemmas avoid P01. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `A linearly dependent family of polynomials over an integral domain has zero Wronskian determinant of Hasse derivatives` | `Polynomial.wronskian_self_eq_zero`, `IsCoprime.wronskian_eq_zero_iff`, `Polynomial.wronskian_zero_right`, `Polynomial.wronskian_zero_left` |
| Lean Finder v4.28 | `Applying linear maps to a dependent family yields a zero determinant whenever differences of distinct scalars act by non-zero-divisors in the target` | `LinearMap.det_zero'`, `LinearMap.det_zero''`, `LinearMap.detAux`, `LinearMap.det_zero` |
| Loogle | `Matrix.det, LinearIndependent, Not` | `Matrix.det_eq_zero_of_not_linearIndependent_cols`, `Matrix.det_eq_zero_of_not_linearIndependent_rows` |
| LeanSearch | `A linearly dependent family of polynomials over an integral domain has zero Wronskian determinant of Hasse derivatives` | `Polynomial.wronskian`, `IsCoprime.wronskian_eq_zero_iff`, `Algebra.discr_zero_of_not_linearIndependent`, `Matrix.det_eq_zero_of_not_linearIndependent_rows` |
| LeanSearch | `Applying linear maps to a dependent family yields a zero determinant whenever differences of distinct scalars act by non-zero-divisors in the target` | `Matrix.det_eq_zero_of_not_linearIndependent_rows`, `LinearMap.det_eq_zero_iff_ker_ne_bot`, `AlternatingMap.map_linearDependent`, `LinearMap.separatingLeft_iff_det_ne_zero` |
| Local source (symbol index warming) | `det_eq_zero_of_not_linearIndependent` | `Matrix.det_eq_zero_of_not_linearIndependent_cols`, `Matrix.det_eq_zero_of_not_linearIndependent_rows` |
| Pinned tree `rg` | `det_eq_zero_of_not_linearIndependent\|theorem LinearIndependent.of_comp\b\|restrict_scalars'\|wronskian_eq_zero\|hasseWronskian\|map_linearDependent\|det_eq_zero_of_mulVec_eq_zero_of_mem_nonZeroDivisors` | `Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean:496` has the column criterion. `Mathlib/LinearAlgebra/Matrix/Adjugate.lean:287` treats a regular kernel entry. |



Loogle `Matrix.det, Matrix.mulVec, nonZeroDivisors` confirmed the regular-entry lemma. `Polynomial.hasseDeriv, LinearIndependent` gave none. The binary coprimality equivalence is a different criterion.

**Phase 5.5** · Normal form OK, vanishing on the right. Syntax OK, dependence fits the caller better than the contrapositive. **RESTATE-BEFORE-SHIP** if retained independently, dropping nontriviality as verified above.

## Call sites · Phase 6

Direct same-file users include `Polynomial.hasseWronskian_eq_zero_iff`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| None | Neither explicit references nor elaborated caller edges |

The reverse implication at line 218 is the sole use. Grepping both trees for `eq_zero_of_not_linearIndependent`, `map_linearDependent` and `linearIndependent.*det` found a multivariate analogue and no inline univariate rederivation.

**COMPOSABLE** · `trials/P01Use.lean` verified the exact univariate proof. The three lemmas are `Matrix.det_eq_zero_of_not_linearIndependent_cols` above, `LinearIndependent.of_comp` in `Mathlib/LinearAlgebra/LinearIndependent/Defs.lean:312` and `LinearIndependent.restrict_scalars'` in `Mathlib/LinearAlgebra/LinearIndependent/Basic.lean:85`. `LinearMap.pi` in `Mathlib/LinearAlgebra/Pi.lean:56` bundles the derivative family.

```lean
Matrix.det_eq_zero_of_not_linearIndependent_cols fun hc ↦
  h (LinearIndependent.of_comp (LinearMap.pi fun i : Fin l ↦ Polynomial.hasseDeriv i)
    (hc.restrict_scalars' R))
```

## Verdict · NO-composable-from-mathlib

Phases 3–4 distinguish this valid domain statement from stronger regularity results. Phases 5–6 give the three-lemma composition without project theorems. Remove P10 and replace its use at line 218 by `fun h ↦` followed by the checked term. If an arbitrary-characteristic entry point is useful, keep it local to the polynomial Wronskian module. A general determinant theorem with a regular coefficient would be a separate proposal.
