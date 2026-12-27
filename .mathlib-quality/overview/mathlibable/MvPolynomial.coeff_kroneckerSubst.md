# `MvPolynomial.coeff_kroneckerSubst`

[Inventory M11](../../../PROJECT_OVERVIEW.md#m11) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Substitution and bounded-family corollary](../evidence/ForMathlib/Checks.lean#L17-L66) · [All fibers and the diagonal substitution](../evidence/ForMathlib/Checks.lean#L1153-L1174) · [One isolated exponent](../evidence/ForMathlib/Checks.lean#L1231-L1252)

## Baseline · Phase 0

[ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:126](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L126) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Kronecker substitution and a chain rule give a nonzero generalized Wronskian with bounded derivative orders.

## Statement · Phase 1

At the encoded exponent, the coefficient after substitution equals the original multivariate coefficient. A polynomial over a commutative semiring in finitely many enumerated variables. Every partial degree and every coordinate of the requested exponent must be strictly below the base.

```lean
∀ {σ : Type u_1} {R : Type u_2} [Fintype σ] [CommSemiring R] {k : ℕ} {P : MvPolynomial σ R}, (∀ (j : σ), MvPolynomial.degreeOf j P < k) → ∀ {d : σ →₀ ℕ}, (∀ (j : σ), d j < k) → ((MvPolynomial.kroneckerSubst k) P).coeff ((MvPolynomial.kroneckerExp k) d) = P.coeff d
```

Expand the polynomial over its support and apply `kroneckerSubst_monomial`. By `kroneckerExp_injOn` only the requested exponent can contribute, and its coefficient is zero if absent.

## Preliminary checks · Phase 2

10 body lines. The one-line definition test does not apply.

**SMALL** · The support calculation separates the encoding from coefficient recovery.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `Kronecker substitution coefficient recovery multivariate monomial individual degrees bound coefficients digit decoder` | [Multiple Variables, §7.1, p. 8](https://kaltofen.math.ncsu.edu/bibliography/11/KaNe11.pdf#page=8) uses degree bounds to prevent monomial collisions. |
| General | `weight substitution powers univariate coefficient sum exponent vectors weight e isolated terms sparse polynomial` | [Cslib Frontier, WeightSubstitution](https://www.cslib.io/cslib-frontier/CslibFrontier/Foundations/Data/MvPolynomial/WeightSubstitution.html) lists `MvPolynomial.coeff_aeval_X_pow` for the full sum and a separate nonvanishing result for isolated weights. Indexed excerpt only, direct access failed. |
| Aliases | `sparse interpolation Kronecker substitution noncolliding term coefficient recovered exponents collisions` | [SFU interpolation example](https://www.cecm.sfu.ca/CAG/posters/JesseCMD2016.pdf#page=1) uses chosen substitution exponents. |
| nLab | `site:ncatlab.org Kronecker substitution recovering coefficient sparse polynomial collision` | Kronecker symbols and pairings, no matching result. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) Kronecker substitution recovering coefficient sparse polynomial collision` | Tensor products and unrelated coefficient questions. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 Kronecker substitution recovering coefficient sparse polynomial collision` | Filtered search returned older multiplication results and unrelated work. [Fast interpolation (2023), p. 18](https://arxiv.org/pdf/2312.17664#page=18) discusses encoded exponents. |
| Local | `clean.tex` | `coefficient` and `representation` at 242–257 isolate a bounded vector using unique digits. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Finite support arithmetic without schemes or higher categories. |

Every output coefficient sums the input coefficients of that weight. The [compiled formula](../evidence/ForMathlib/Checks.lean#L1163) matches Cslib's description. Cslib is external to pinned mathlib.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ`, `Fintype σ`, `k` | Natural weights suffice on arbitrary variables because the support is finite. |
| `R`, `P`, `d` | Commutative semiring, polynomial and queried exponent. The query may lie outside the support. |
| `hP` | With base two and positions 0,1, take P = X₀² and query X₁. The output coefficient is one instead of zero over ℕ. |
| `hd` | Reversing P and the query violates only the query bound. Even injectivity on the singleton support misses this collision. |

**STRICTLY NARROWER** · `M11Isolated.lean` compiled the single-query condition below and recovered the original via M10. Other weights may collide. For recovery on a whole family, use the [checked restrictSupport rule](../evidence/ForMathlib/Checks.lean#L28) with a set containing both support and query.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Drop Fintype with explicit weights. |
| 2 Filters | Finite sums only. |
| 3 Universal property | Use aeval unchanged. |
| 4 Substructures | restrictSupport handles repeated queries on a common set. |
| 5 Scalars | No subtraction needed. |
| 6 Categories | No categories. |
| 7 Index | The variable type can be infinite. |
| 8 Witness | One kroneckerSubst_monomial and one kroneckerExp_injOn invocation, no standalone substitution occurrence. Only separation at d is used. |
| 9 Guard | This is a sufficient condition. Colliding coefficients may cancel, so avoid claiming necessity for each polynomial. |

**MODERN-IDIOM** · The common-set form feeds [injectivity and linear independence](../evidence/ForMathlib/Checks.lean#L41). The all-ones sum covers diagonal substitution.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Compute the coefficient as a sum over a filtered support, then apply Finset.sum_eq_single. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | Use the weighted monomial identity and Polynomial.finsetSum_coeff. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `Kronecker substitution preserves the coefficient at a given exponent vector for polynomials and queried exponents of degrees less than the base` | `MvPolynomial.coeff_expand_smul`, `Polynomial.coeff_expand_mul'`, `Polynomial.coeff_expand_mul`, `MvPolynomial.finSuccEquiv_coeff_coeff` |
| Lean Finder v4.28 | `Coefficient of the substitution of arbitrary powers of a single variable into a multivariate polynomial is a sum of coefficients over all exponent vectors with the same weight` | `MvPowerSeries.coeff_subst`, `MvPolynomial.coeff_expand_smul`, `MvPowerSeries.HasSubst.X_pow`, `PowerSeries.coeff_subst` |
| Loogle | `MvPolynomial.aeval, Polynomial, Finset.sum` | No result |
| LeanSearch | `Kronecker substitution preserves the coefficient at a given exponent vector for polynomials and queried exponents of degrees less than the base` | `MvPowerSeries.subst_monomial`, `Poly.map`, `MvPowerSeries.coeff_subst`, `Polynomial.toMvPolynomial` |
| LeanSearch | `Coefficient of the substitution of arbitrary powers of a single variable into a multivariate polynomial is a sum of coefficients over all exponent vectors with the same weight` | `MvPowerSeries.coeff_subst`, `PowerSeries.coeff_subst`, `MvPowerSeries.subst_monomial`, `PowerSeries.coeff_subst'` |
| Local source (symbol index warming) | `coeff_aeval` | `Polynomial.coeff_zero_eq_aeval_zero`, `Polynomial.coeff_zero_eq_aeval_zero'`, `Polynomial.isCoprime_iff_aeval_ne_zero`, `MvPolynomial.coeff_rTensorAlgEquiv_monomial_tmul` |
| Pinned tree `rg` | `coeff_.*aeval\|coeff_.*[kK]ronecker\|coeff_.*weighted\|coeff_.*[sS]ubst\|weightedHomogeneousComponent_apply\|coeff_C_mul_X_pow\|def restrictSupport` | Algebra/Polynomial/Coeff.lean 146 selects one monomial. Algebra/MvPolynomial/Expand.lean 81 retains multiple variables. RingTheory/MvPowerSeries/Substitution.lean 310 needs series substitution hypotheses. |



Loogle found `weightedHomogeneousComponent_apply` for `Finsupp.weight, MvPolynomial.support, Finset.sum` and nothing for `MvPolynomial.aeval, Polynomial, MvPolynomial.monomial`.

**Phase 5.5** · Canonical orientation with an implicit query. **RESTATE-BEFORE-SHIP** by replacing both bounds with a local isolation hypothesis. Neither bound can simply be omitted.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.kroneckerSubst_eq_zero_iff`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/GenWronskian.lean:19](../../../Roth/GenWronskian.lean#L19) | Export · `kroneckerExp kroneckerExp_apply kroneckerSubst_monomial kroneckerExp_injOn coeff_kroneckerSubst` |

Searching both trees for coefficient recovery, `coeff_C_mul_X_pow`, `sum_eq_single d` and `diag_eq_sum` found only a related diagonal sum at CoeffNorm.lean 171–183. Line 146 uses the result on supported exponents.

**NOT-COMPOSABLE** · `MvPolynomial.as_sum`, `Polynomial.finsetSum_coeff` and `Polynomial.coeff_C_mul_X_pow` still leave the weight calculation and exclusion of collisions. `MvPolynomial.weightedHomogeneousComponent_apply` at RingTheory/MvPolynomial/WeightedHomogeneous.lean 395 gives a multivariate component, leaving its relation to the univariate coefficient to prove.

## Verdict · YES-but-generalise-first

**LITERATURE-WEAKENING and MODERN-IDIOM · CHEAP** · Use the unrestricted coefficient sum as the primary result. In MvPolynomial derive

```lean
theorem coeff_aeval_X_pow_of_isolated {σ R : Type*} [CommSemiring R]
    {w : σ → ℕ} {P : MvPolynomial σ R} {d : σ →₀ ℕ}
    (hd : ∀ e ∈ P.support, Finsupp.weight w e = Finsupp.weight w d → e = d) :
    (aeval (fun i ↦ (Polynomial.X : Polynomial R) ^ w i) P).coeff (Finsupp.weight w d) = P.coeff d
```

Run `$mathlib-quality-for-codex:generalise MvPolynomial.coeff_kroneckerSubst` before submission.
