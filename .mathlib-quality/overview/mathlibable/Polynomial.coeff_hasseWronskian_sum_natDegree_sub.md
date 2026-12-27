# `Polynomial.coeff_hasseWronskian_sum_natDegree_sub`

[Inventory P08](../../../PROJECT_OVERVIEW.md#p08) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Top coefficient and original formula](../evidence/ForMathlib/Checks.lean#L965-L1002)

## Baseline · Phase 0

[ForMathlib/RingTheory/Polynomial/Wronskian.lean:109](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L109) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The determinant of the first Hasse derivatives detects dependence over characteristic-zero domains.

## Statement · Phase 1

At the sum of the natural degrees minus the sum of the derivative orders, the Wronskian coefficient is the product of leading coefficients times the binomial determinant of the degrees. Subtraction is truncated at zero. The family consists of polynomials over a commutative ring. Zero polynomials and repeated degrees are allowed.

```lean
∀ {l : ℕ} {R : Type u_1} [CommRing R] (φ : Fin l → Polynomial R), (Polynomial.hasseWronskian φ).coeff (∑ ν, (φ ν).natDegree - ∑ ν, ↑ν) = (∏ ν, (φ ν).leadingCoeff) * (Matrix.of fun μ ν ↦ ↑((φ ν).natDegree.choose ↑μ)).det
```

Expand by `Matrix.det_apply'`. For each permutation, `coeff_prod_of_natDegree_le'` and `hasseDeriv_coeff` give the product when all orders fit their degrees, while any excessive order kills both the derivative and its binomial factor.

## Preliminary checks · Phase 2

17 body lines. The one-line definition test does not apply.

**SMALL** · Coefficient calculation used in the independence proof.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `polynomial Wronskian leading coefficient product leading coefficients Vandermonde determinant Hasse binomial coefficients degrees` | [Kopparty et al., Lemma A.1](https://www.math.toronto.edu/swastik/improved-frs-mult.pdf#page=58) use the binomial determinant over a prime field with distinct degree residues. |
| General | `generalized Wronskian arbitrary orders Hasse derivatives Wronskian polynomial degrees leading term binomial determinant unequal degrees` | [Bostan–Dumas](https://mathexp.eu/bostan/publications/BoDu10.pdf#page=5) consider generalized Wronskians. No individual degree bound identity located. |
| Aliases | `lacunary Wronskians generalized Vandermonde Wronskian minors binomial determinant top degree polynomial coefficient` | The same finite-field calculation uses consecutive orders. Arbitrary orders need a separate proof. |
| nLab | `site:ncatlab.org polynomial Wronskian leading coefficient degrees Vandermonde determinant` | [Vandermonde](https://ncatlab.org/nlab/show/Vandermonde%2Bdeterminant) and [Wronskian](https://ncatlab.org/nlab/show/Wronskian) describe the two classical determinants. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) polynomial Wronskian leading coefficient degrees Vandermonde determinant` | Related Vandermonde coefficients, no matching derivative identity. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 polynomial Wronskian leading coefficient degrees Vandermonde determinant` | [Banasiak et al., revised 2022](https://arxiv.org/pdf/2112.06665#page=29) use Wronskian minors for differential equations. [Karp, Def. 4.1](https://arxiv.org/pdf/2110.02301#page=16) varies row orders according to node multiplicities. |
| Local | `clean.tex` | `Wronskian`, `leading coefficient`, lines 182–194. The rational case uses distinct degrees to conclude nonvanishing. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Finite coefficient calculation with no geometric or categorical hypothesis. |

Distinct degrees enter nonvanishing applications. The coefficient identity still holds when the displayed coefficient vanishes. For example, X and X+1 have equal degree and Wronskian −1 over ℤ. Their predicted degree-one coefficient is zero.

## Generality and essentiality · Phases 4 and 5.5c

| Argument | Role and necessity |
|---|---|
| R, CommRing | Both signed determinants need it. No characteristic or cancellation assumption. |
| l, Fin l | Family size and consecutive orders. Separate these using arbitrary finite labels and k. |
| φ | Columns are arbitrary polynomials. Exact degrees can be replaced by upper bounds n. |
| New bound hn | Needed for extracting the specified coefficient. For φ = X, n = 0 and k = 1 on one index, dropping hn predicts 0 instead of 1. |

**STRICTLY NARROWER** · `lake env lean` on `trials/P08.lean` verified both widenings and recovered P08 cleanly. Repetitions of k or n give equal rows or columns of the binomial matrix. Strict bounds use the coefficient at the bound, which vanishes.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Fintype and DecidableEq for the determinant. |
| 2 Filters | No limits. |
| 3 Universal property | No object constructed. |
| 4 Substructures | No substructure. |
| 5 Scalars | CommRing suffices. |
| 6 Categories | No categorical input. |
| 7 Index | Separate finite labels from row orders. |
| 8 Witness | One hasseWronskian occurrence, unfolded before the determinant sum. The product calculation uses only numerical orders and bounds. |
| 9 Guard | If the total order is too high, every permutation has an excessive order. Each corresponding derivative and binomial vanish even though subtraction truncates. |

**Modern idiom available** · Expose the determinant with indexed row orders and preserve the named consecutive case.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Expand both determinants. For admissible permutations sum the truncated differences and apply P04. Kill every other permutation at a violating factor. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | Polynomial.natDegree_hasseDeriv_le and Nat.sub_le_sub_right give the bounds. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `The coefficient in the highest possible degree of the Wronskian of polynomials equals the product of the leading coefficients times the binomial determinant of their degrees` | `Polynomial.wronskian`, `Polynomial.wronskianBilin_apply`, `Polynomial.degree_wronskian_lt_add`, `Polynomial.natDegree_wronskian_lt_add` |
| Lean Finder v4.28 | `The coefficient of a determinant of Hasse derivatives with arbitrary row orders at the sum of polynomial degree bounds minus the sum of row orders is the product of the individual top coefficients times a binomial determinant` | `Polynomial.hasseDeriv_coeff`, `Polynomial.sylvesterDeriv`, `Polynomial.sylvesterDeriv_updateRow`, `Matrix.det_matrixOfPolynomials` |
| Loogle | `Matrix.det, Polynomial.hasseDeriv` | No result |
| LeanSearch | `The coefficient in the highest possible degree of the Wronskian of polynomials equals the product of the leading coefficients times the binomial determinant of their degrees` | `Polynomial.wronskian`, `Polynomial.degree_wronskian_lt_add`, `Polynomial.coeff_mul_degree_add_degree`, `Polynomial.natDegree_wronskian_lt_add` |
| LeanSearch | `The coefficient of a determinant of Hasse derivatives with arbitrary row orders at the sum of polynomial degree bounds minus the sum of row orders is the product of the individual top coefficients times a binomial determinant` | `LaurentSeries.hasseDeriv_coeff`, `Polynomial.hasseDeriv_coeff`, `LaurentSeries.hasseDeriv_comp_coeff`, `Polynomial.hasseDeriv_comp` |
| Local source (symbol index warming) | `coeff_det` | `Polynomial.coeff_det_X_add_C_card`, `Polynomial.coeff_det_X_add_C_zero`, `Matrix.coeff_det_one_add_X_smul_one`, `Matrix.coeff_det_one_add_X_smul_eq_sum_minors` |
| Pinned tree `rg` | `coeff.*[wW]ronskian\|leadingCoeff.*[wW]ronskian\|coeff.*[dD]et.*[pP]oly\|coeff_det\|hasseDeriv_coeff\|natDegree_hasseDeriv_le\|coeff_prod_of_natDegree_le` | `Algebra/Polynomial/HasseDeriv.lean:67,89,179` supplies entrywise results. `LinearAlgebra/Matrix/Polynomial.lean:72` treats a linear pencil. `Algebra/Polynomial/BigOperators.lean:230` has a uniform bound only. |



Loogle `Matrix.det, Polynomial, "coeff"` found pencil and minor formulas. `Matrix.det, Nat.choose` found none. No matching general theorem.

**Phase 5.5** · Normal form OK, factored scalar and binomial determinant on the right. Syntax RESTATE with k and n, retaining P08 so ordinary callers need no bounds. No superfluous arguments. **RESTATE-BEFORE-SHIP**.

## Call sites · Phase 6

Direct same-file users include `Polynomial.hasseWronskian_ne_zero_of_natDegree_injective`.

1 reference across 1 other file, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/Wronskian.lean:24](../../../Roth/Wronskian.lean#L24) | `Roth.coeff_wronskian_sum_natDegree_sub` · `alias coeff_wronskian_sum_natDegree_sub := Polynomial.coeff_hasseWronskian_sum_natDegree_sub` |

The sole external entry is an alias. Line 182 uses the coefficient to prove nonvanishing. Grepping both trees for `coeff_hasseWronskian`, `coeff_wronskian_sum` and `hasseDeriv_coeff` found no repeated derivation.

**NOT-COMPOSABLE** · `Matrix.det_apply'`, `Polynomial.finsetSum_coeff` and `Polynomial.hasseDeriv_coeff` still leave the product bounds and excessive-order cases. `Polynomial.coeff_det_X_add_C_card` needs entries affine in X.

## Verdict · YES-but-generalise-first

**MODERN-IDIOM · MODERATE** · The consecutive calculation in Phase 3 extends by the verified proof in Phase 4. Phases 5–6 show the missing variable-order extraction step.

```lean
theorem Polynomial.coeff_det_hasseDeriv_of_natDegree_le
    {R ι : Type*} [CommRing R] [Fintype ι] [DecidableEq ι]
    (φ : ι → R[X]) (k n : ι → ℕ) (hn : ∀ i, (φ i).natDegree ≤ n i) :
    (Matrix.of fun i j ↦ hasseDeriv (k i) (φ j)).det.coeff ((∑ i, n i) - ∑ i, k i) =
      (∏ j, (φ j).coeff (n j)) * (Matrix.of fun i j ↦ ((n j).choose (k i) : R)).det
```

This supports derivative minors formed by `Matrix.submatrix` with skipped orders and bounds from `Polynomial.natDegree_map_le` when specialization lowers degrees. In the Wronskian module set k to Fin.val, n to the actual degrees and use le_rfl to recover P08. Run `$mathlib-quality-for-codex:generalise Polynomial.coeff_hasseWronskian_sum_natDegree_sub` before submission.
