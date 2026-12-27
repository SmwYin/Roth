# `MvPolynomial.eval_eq_sum_Iic_hasseDeriv`

[Inventory T21](../../../PROJECT_OVERVIEW.md#t21) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Expansion over semirings and all three original statements](../evidence/ForMathlib/Checks.lean#L661-L715) · [Evaluation after base change](../evidence/ForMathlib/Checks.lean#L717-L728)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/Taylor.lean:132](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L132) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Translation is an algebra map on multivariate polynomials. Hasse derivatives compute its coefficients.

## Statement · Phase 1

The value P(x) is a sum over d ≤ r of the Hasse derivative of order d at α times the corresponding product of powers of xⱼ − αⱼ. A commutative ring, decidable equality on the variable set, and a finitely supported vector r bounding every partial degree of P.

```lean
∀ {σ : Type u_1} {A : Type u_2} [CommRing A] [DecidableEq σ] (α x : σ → A) (r : σ →₀ ℕ) (P : MvPolynomial σ A), (∀ (j : σ), MvPolynomial.degreeOf j P ≤ r j) → (MvPolynomial.eval x) P = ∑ d ≤ r, (MvPolynomial.eval α) ((MvPolynomial.hasseDeriv d) P) * d.prod fun j n ↦ (x j - α j) ^ n
```

Apply evaluation at x to `eq_sum_Iic_hasseDeriv` and distribute it over the finite sum and the products over exponent supports.

## Preliminary checks · Phase 2

1 body line. The one-line definition test does not apply.

**BIG**. The evaluated Taylor formula is one of the module’s stated results.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `multivariate Hasse derivative evaluated Taylor formula polynomial values shifted sum using coordinate degree bounds` | [Salame, Def. 2.4](https://www.math.tau.ac.il/~amnon/Students/roie.salame.pdf#page=10) gives the multivariate additive expansion over a field. |
| General | `evaluation polynomial f(a+b) = sum Hasse derivative at a b^i finite support multivariate polynomial function semiring` | Same additive formula. [Cslib Frontier](https://www.cslib.io/cslib-frontier/CslibFrontier/Foundations/Combinatorics/Kakeya/MultiplicityMethod.html) also supplies the translated coefficient identity over commutative semirings. |
| Aliases | `Hasse Taylor expansion evaluated at two points multivariate polynomial additive increments multiplicity codes` | [Green, p. 3](https://webhomes.maths.ed.ac.uk/~jhickman/incidence/JGreen_notes.pdf#page=3) uses evaluations of Hasse derivatives for multiplicity. |
| nLab | `site:ncatlab.org evaluating multivariate polynomial at shifted point Taylor expansion Hasse derivatives multi-index` | Taylor approximation and Hasse–Schmidt background, no exact finite sum found. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) evaluating multivariate polynomial at shifted point Taylor expansion Hasse derivatives multi-index` | Derivative and approximation questions, no matching polynomial identity. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 evaluating multivariate polynomial at shifted point Taylor expansion Hasse derivatives multi-index` | The search included analytic applications. [Duals of multiplicity codes, Def. 2.1](https://arxiv.org/pdf/2505.14472#page=3) gives the field identity that can be evaluated at a center and increment. |
| Local | `clean.tex` | `Taylor`, `degree`, `P_α` at 501–528, 547–549, 1691–1694 give the bounded expansion, support interpretation and application to an upper bound. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Finite polynomial evaluation uses neither schemes nor higher categorical structure. |

The additive identity gives the evaluated form by substituting a center and an increment. The ring case allows the increment to be the difference of any two points.

## Generality and essentiality · Phases 4 and 5.5c

| Input | Role and necessity |
|---|---|
| `σ, P` | Arbitrary variables and polynomial. No global finiteness. |
| `α, x` | Independent center and point. Replace the latter by an increment so the value is taken at `x + α`. |
| `[CommRing A]` | Differences require negatives. The additive formula only needs `CommSemiring`. |
| `r, hP, [DecidableEq σ]` | Degree bounds give support containment in `Iic r`. An explicit finite superset removes the need to construct this interval. |

**STRICTLY NARROWER THAN STANDARD**. [Checks.lean:682–692](../evidence/ForMathlib/Checks.lean#L682) verifies evaluation over semirings and support containment. [Lines 708–713](../evidence/ForMathlib/Checks.lean#L708) verify recovery of T21 with the original hypotheses.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Standard semiring instances. |
| 2 Filters | Finite sums, no limits. |
| 3 Universal property | Apply a ring homomorphism to the polynomial identity. |
| 4 Substructures | Any finite support superset suffices. |
| 5 Scalars | An arbitrary coefficient homomorphism works via `eval₂`. |
| 6 Categories | No categories needed. |
| 7 Index | The degree interval is one choice of finite set. |
| 8 Witness | One `eval` occurrence and no direct Hasse derivative use in the proof. The abstract step is congruence under a homomorphism. |
| 9 Guard | The increment must be added to the center. For `P = X i`, the sum evaluates to `α i + x i`. |
**MODERN-IDIOM**. The general form works with sparse sets and evaluates a polynomial over another coefficient semiring via `eval_map`.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Evaluate the additive finite expansion, then simplify products on each exponent support. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | Reuse the translated coefficient formula and the substitution rule for evaluation. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `Evaluate a multivariate polynomial as a finite sum of its Hasse derivatives at another point times powers of the coordinate differences` | `Polynomial.hasseDeriv_apply`, `Polynomial.aeval_sumIDeriv_eq_eval`, `Lagrange.eval_iterate_derivative_eq_sum`, `Polynomial.hasseDeriv` |
| Lean Finder v4.28 | `Over a commutative semiring evaluate a multivariate polynomial at a sum of two points as a finite sum over the support of the translated polynomial` | `MvPolynomial.eval_sum`, `MvPolynomial.eval₂_sum`, `MvPolynomial.aeval_sum`, `MvPolynomial.eval_add` |
| Loogle | `MvPolynomial.eval, Finset.sum, _ = _` | `MvPolynomial.eval_sum`, `MvPolynomial.eval_eq'`, `MvPolynomial.eval_eq`, `MvPolynomial.schwartz_zippel_sum_degreeOf` |
| LeanSearch | `Evaluate a multivariate polynomial as a finite sum of its Hasse derivatives at another point times powers of the coordinate differences` | `MvPowerSeries.aeval_eq_sum`, `Polynomial.hasseDeriv`, `Polynomial.hasseDeriv_apply`, `Polynomial.binomExpansion` |
| LeanSearch | `Over a commutative semiring evaluate a multivariate polynomial at a sum of two points as a finite sum over the support of the translated polynomial` | `MvPolynomial.eval₂_sum`, `MvPolynomial.eval₂_eq'`, `MvPolynomial.eval_sum`, `MvPolynomial.eval₂_add` |
| Local source (symbol index warming) | `eval_eq_sum` | `Polynomial.eval_eq_sum`, `Polynomial.eval_eq_sum_range`, `Polynomial.eval_eq_sum_range'`, `Polynomial.eval_eq_sum_degreeLTEquiv` |
| Pinned tree `rg` | `eval_eq_sum.*(hasseDeriv\|taylor\|range)\|sum_taylor\|taylor_eval\|theorem eval(₂)?_eq\b\|eval_add.*deriv` | MvPolynomial/Eval.lean:72,259,267 gives `eval₂_eq`, `eval_eq` and `eval_monomial`. Polynomial/Taylor.lean:160,208 covers one variable only. |



Loogle `MvPolynomial.eval₂, MvPolynomial.support, _ = _` returned both ordinary evaluation sums. `Polynomial.taylor, Polynomial.eval, _ = _` found `Polynomial.taylor_eval` and `Polynomial.taylor_coeff`. No multivariate Taylor counterpart. Local indexing was warming.

**RESTATE-BEFORE-SHIP**. Orient the value toward the sum for explicit rewriting. Keep interval data on the bounded corollary only. No unused arguments there.

## Call sites · Phase 6

No same-file callers.

1 reference across 1 other file, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/Taylor.lean:31](../../../Roth/Taylor.lean#L31) | `MvPolynomial.eval_eq_sum_box` · `simpa [Roth.box] using eval_eq_sum_Iic_hasseDeriv α x (Finsupp.equivFunOnFinite.symm r) P hP` |

Grep for interval evaluation, box evaluation and evaluation of the preceding identity found no inline rederivation. The finite-variable wrapper supplies Roth/Main.lean:360 with the coordinate differences needed for the absolute-value estimate.

**NOT-COMPOSABLE**. `MvPolynomial.eval_eq` and `Finset.sum_subset` give an ordinary expansion, still missing the shift and Hasse coefficient identities. The one-line `congrArg` approach requires the project’s multivariate reconstruction theorem.

## Verdict · YES-but-generalise-first

**LITERATURE-WEAKENING and MODERN-IDIOM · CHEAP**. State the additive form alongside the polynomial expansion.

```lean
theorem eval_add_sum_of_subset {R : Type*} [CommSemiring R]
    (α x : σ → R) (P : MvPolynomial σ R)
    (s : Finset (σ →₀ ℕ)) (hs : (taylor α P).support ⊆ s) :
    eval (x + α) P = ∑ d ∈ s, eval α (hasseDeriv d P) * d.prod fun j n ↦ x j ^ n := by
  simpa [Finsupp.prod, eval_taylor, eval_monomial] using
    congrArg (eval x) (taylor_add_sum_of_subset α 0 P s hs)
```

Recover T21 using `eval_add_sum_of_subset α (x - α) P _ (support_taylor_subset α r P hP)` and simplify by `sub_add_cancel` and `Pi.sub_apply`. The caller remains unchanged.

The optional `eval₂` version in `T21.lean` passed `lake env lean`. For `f : R →+* A`, use support of `taylor α (map f P)` and `simpa only [hasseDeriv_map, eval_map] using eval_add_sum_of_subset α x (map f P) s hs`. This works even if coefficient change kills terms.

Run `$mathlib-quality-for-codex:generalise MvPolynomial.eval_eq_sum_Iic_hasseDeriv` before submitting.
