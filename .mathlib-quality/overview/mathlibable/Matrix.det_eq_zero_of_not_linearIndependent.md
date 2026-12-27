# `Matrix.det_eq_zero_of_not_linearIndependent`

[Inventory P01](../../../PROJECT_OVERVIEW.md#p01) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Regular differences and the domain case](../evidence/ForMathlib/Checks.lean#L754-L780)

## Baseline · Phase 0

[ForMathlib/RingTheory/Polynomial/Wronskian.lean:33](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L33) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The determinant of the first Hasse derivatives detects dependence over characteristic-zero domains.

## Statement · Phase 1

Evaluating a square family of linear maps on a dependent family of vectors gives determinant zero. The vectors lie in a module over a commutative semiring and are linearly dependent. The maps take values in a commutative domain algebra with faithful scalar action, and both families use the same finite index type with decidable equality.

```lean
∀ {R : Type u_1} {A : Type u_2} {V : Type u_3} {ι : Type u_4} [CommSemiring R] [CommRing A] [IsDomain A] [Algebra R A] [FaithfulSMul R A] [AddCommMonoid V] [Module R V] [Fintype ι] [DecidableEq ι] (D : ι → V →ₗ[R] A) {v : ι → V}, ¬LinearIndependent R v → (Matrix.of fun i j ↦ (D i) (v j)).det = 0
```

A nonzero determinant would give independent columns by `Matrix.linearIndependent_cols_of_det_ne_zero`. Restricting scalars and applying `LinearIndependent.of_comp` to the joint map `LinearMap.pi D` would make the original vectors independent.

## Preliminary checks · Phase 2

3 body lines. The one-line definition test does not apply.

**SMALL**. This general matrix step needs no characteristic bound or derivative properties.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `commutative ring determinant linear dependence columns zero divisor McCoy theorem singular linear maps matrix` | [McCoy’s criterion, §13.1](https://math.uchicago.edu/~amathew/CRing.pdf#page=355) relates column dependence to annihilators of maximal minors. [Lecture 1](https://stacky.net/files/written/CommRings/CommRing.pdf#page=3) spells out the square regular-determinant criterion. |
| General | `linear independence via determinant of matrix evaluation family linear forms vectors scalar extension commutative ring non zero divisor` | Standard field results. Follow-up `Tan 2016 free sets free subsemimodules nonsingular columns` found [Tan’s semimodule treatment](https://www.sciencedirect.com/science/article/pii/S0024379516000975), cited by Matrix/Nonsingular.lean. |
| Aliases | `Wronskian linearly dependent functions generalized determinant of linear operators zero algebra scalar extension` | Ordinary differential Wronskians. The local proof isolates the general linear maps. |
| nLab | `site:ncatlab.org determinant linearly dependent columns regular non zero divisor commutative ring McCoy` | Zero divisors and quasideterminants, no matching scalar-restriction result. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) determinant linearly dependent columns regular non zero divisor commutative ring McCoy` | Questions on [ranks over semirings](https://mathoverflow.net/questions/158121/separations-between-notions-of-rank-for-modules-over-commutative-semi-rings-wi) distinguish independence notions. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 determinant linearly dependent columns regular non zero divisor commutative ring McCoy` | [2025 McCoy-property paper](https://arxiv.org/pdf/2504.19241#page=3) concerns skew series, no corresponding matrix statement. |
| Stacks | `site:stacks.math.columbia.edu determinant linearly dependent columns regular non zero divisor commutative ring McCoy` | [Regular sequences](https://stacks.math.columbia.edu/tag/00LF), no matching matrix result. |
| Local | `clean.tex` | `determinant`, `Wronskian`, `linearly dependent` at 166–173 and 206–221 apply a linear dependence to each operator, producing dependent columns. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab | N/A | Ordinary modules and determinants suffice. |

In a domain a nonregular determinant is zero. For general commutative rings these statements differ.

## Generality and essentiality · Phases 4 and 5.5c

| Input | Role and necessity |
|---|---|
| `R, V` | A commutative semiring and additive module suffice to form the joint linear map. |
| `A` | A commutative ring supplies the determinant. Dropping the domain condition alone fails over ℤ/4 with identity map and singleton vector 2. This family is dependent and its determinant is 2. |
| `Algebra R A, FaithfulSMul R A` | Needed to restrict independence. Without faithfulness take ℤ acting on 𝔽₂ and the identity applied to the singleton 1. Its determinant is 1 despite dependence over ℤ. |
| `ι` | The determinant uses a finite square index with decidable equality. No nonempty assumption. |
| `D, v, h` | Arbitrary tests and inputs. Dependence is essential, as the identity matrix shows. |

**STRICTLY NARROWER** than the verified scalar condition below. This changes two assumptions together. There is no unconditional deletion of either one in the nontrivial domain setting.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Ordinary algebra and module classes. |
| 2 Filters | No limits. |
| 3 Universal property | `LinearMap.pi` bundles the tests by the product property. |
| 4 Substructures | No substructure required. |
| 5 Scalars | Scalar restriction already uses faithful action. |
| 6 Categories | No categories needed. |
| 7 Index | Arbitrary finite square index. |
| 8 Witness | Zero direct `Matrix.of` occurrences after the statement. The proof only uses independence of the composite and restriction of scalars. |
| 9 Guard | Nonregularity recovers literal vanishing in domains. The ℤ/4 example rules out conflating them. |
The broad matrix criterion uses the existing `nonZeroDivisors` API.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Use column dependence directly, restricting scalars and pulling back through the joint map. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | No custom determinant manipulation for the domain case. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `A square matrix formed by applying a family of linear maps into a domain algebra to linearly dependent vectors has zero determinant` | `Matrix.det_eq_zero_of_not_linearIndependent_rows`, `Matrix.det_eq_zero_of_not_linearIndependent_cols`, `Matrix.exists_mulVec_eq_zero_iff`, `Matrix.det_vecMulVec` |
| Lean Finder v4.28 | `A square matrix over a commutative ring whose determinant is a non zero divisor has linearly independent columns even after restriction of scalars` | `Matrix.linearIndependent_cols_of_det_ne_zero`, `Matrix.linearIndependent_cols_of_isUnit`, `Matrix.linearIndependent_rows_of_det_ne_zero`, `Matrix.linearIndependent_cols_of_invertible` |
| Loogle | `Matrix.det, LinearIndependent, _ = 0` | `Matrix.det_eq_zero_of_not_linearIndependent_cols`, `Matrix.det_eq_zero_of_not_linearIndependent_rows` |
| LeanSearch | `A square matrix formed by applying a family of linear maps into a domain algebra to linearly dependent vectors has zero determinant` | `Matrix.det_eq_zero_of_not_linearIndependent_cols`, `Matrix.det_eq_zero_of_not_linearIndependent_rows`, `Matrix.linearIndependent_cols_of_det_ne_zero`, `Matrix.gram_apply` |
| LeanSearch | `A square matrix over a commutative ring whose determinant is a non zero divisor has linearly independent columns even after restriction of scalars` | `Matrix.linearIndependent_cols_of_det_ne_zero`, `Matrix.linearIndependent_rows_of_det_ne_zero`, `Matrix.linearIndependent_cols_of_isUnit`, `Matrix.linearIndependent_cols_of_invertible` |
| Local source (symbol index warming) | `det_eq_zero_of_not_linearIndependent` | `Matrix.det_eq_zero_of_not_linearIndependent_cols`, `Matrix.det_eq_zero_of_not_linearIndependent_rows` |
| Pinned tree `rg` | `det_eq_zero_of_not_linearIndependent\|linearIndependent_cols_of_det\|linearIndependent_cols_of_nonsingular\|nonsingular_iff_det_mem_nonZeroDivisors\|LinearIndependent\.restrict_scalars'\|LinearIndependent\.of_comp\b` | Matrix/Determinant/Basic.lean:492–500 gives the domain column criteria. Matrix/Nonsingular.lean:46,93 connects regular determinants and column independence. |



Loogle `Matrix.Nonsingular, LinearIndependent` found `Matrix.Nonsingular.linearIndependent_col`. `Matrix.det, nonZeroDivisors` found `Matrix.mulVec_injective_of_det_mem_nonZeroDivisors` and the adjugate criterion below. Local indexing was warming. The Nonsingular object file was absent, so the regularity trial used the available Nondegenerate and ToLin imports.

**SHAPE**. The displayed matrix and conclusion are conventional. No redundant explicit arguments. Separate generalizations are described below.

## Call sites · Phase 6

Direct same-file users include `Polynomial.hasseWronskian_eq_zero_of_not_linearIndependent`.

1 reference across 1 other file, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:78](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L78) | `MvPolynomial.genWronskian_eq_zero_of_not_linearIndependent` · `Matrix.det_eq_zero_of_not_linearIndependent (A := MvPolynomial σ R)` |

Grep for dependence and determinant criteria found only the wrapper and its two uses. No inline rederivation.

**COMPOSABLE**. Three chained theorems after forming the test map. `LinearMap.pi` in Mathlib/LinearAlgebra/Pi.lean:56 constructs the argument. It contributes no inference about independence.

```lean
  Matrix.det_eq_zero_of_not_linearIndependent_cols fun hc ↦
    h (LinearIndependent.of_comp (LinearMap.pi D) (hc.restrict_scalars' R))
```

The three declarations are `Matrix.det_eq_zero_of_not_linearIndependent_cols` in Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean:496, `LinearIndependent.of_comp` in Mathlib/LinearAlgebra/LinearIndependent/Defs.lean:312 and `LinearIndependent.restrict_scalars'` in Mathlib/LinearAlgebra/LinearIndependent/Basic.lean:85. The columns are definitionally the evaluations of `LinearMap.pi D`.

## Verdict · NO-composable-from-mathlib

The present helper adds no proof beyond that composition. The mathlib-only proof in `P01.lean` and both replacements in `P01Use.lean` passed `lake env lean`.

1. In ForMathlib/RingTheory/Polynomial/Wronskian.lean:143, use the displayed proof with `D` replaced by `fun i : Fin l ↦ Polynomial.hasseDeriv i`.
2. In ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:78, use `fun i : Fin l ↦ MvPolynomial.hasseDeriv (D i)` instead.
3. Remove the wrapper and docstring at Polynomial/Wronskian.lean:31–39. A shared dependency helper could stay local if desired.

**Separate broader statements**. Two checked alternatives belong near Mathlib/LinearAlgebra/Matrix/Adjugate.lean and Nondegenerate.lean if needed beyond this project.

- Keep faithfulness and drop `IsDomain A`. Dependence implies `M.det ∉ nonZeroDivisors A`. The checked proof uses `Matrix.mulVec_injective_of_det_mem_nonZeroDivisors` and `Matrix.mulVec_injective_iff`, then the same restriction and pullback. `mem_nonZeroDivisors_iff_ne_zero` recovers the domain result.
- For exact vanishing, replace `IsDomain A` and `FaithfulSMul R A` by `∀ r s : R, r ≠ s → algebraMap R A r - algebraMap R A s ∈ nonZeroDivisors A`. The diagonal ℤ-algebra ℤ × ℤ qualifies. In `P01Scalar.lean`, two distinct coefficient vectors with equal combinations yield a kernel vector by subtraction in A. A differing entry is regular, so `Matrix.det_eq_zero_of_mulVec_eq_zero_of_mem_nonZeroDivisors` applies. The proof and recovery of the domain case passed locally. This broader argument is the substantive candidate for separate submission.
