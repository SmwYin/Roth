# `MvPolynomial.hasseDeriv_mul_of_hasseDeriv_eq_zero`

[Inventory H29](../../../PROJECT_OVERVIEW.md#h29) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Single surviving summand](../evidence/ForMathlib/Checks.lean#L436-L460)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:290](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L290) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The multivariate Hasse derivative is defined on monomials and extended linearly. Translation recovers its coefficients.

## Statement · Phase 1

The first factor passes through differentiation when all its nonzero derivatives of orders bounded by `d` vanish. The factors have coefficients in a commutative semiring. Every derivative of the first factor indexed by a nonzero `a ≤ d` is zero.

```lean
∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] {d : σ →₀ ℕ} {f g : MvPolynomial σ R}, (∀ a ≤ d, a ≠ 0 → (MvPolynomial.hasseDeriv a) f = 0) → (MvPolynomial.hasseDeriv d) (f * g) = f * (MvPolynomial.hasseDeriv d) g
```

Applies `hasseDeriv_mul`. Every summand except the split `(0, d)` has a nonzero first order bounded by `d`, so `Finset.sum_eq_single_of_mem` and `hasseDeriv_zero` give the result.

## Preliminary checks · Phase 2

7 body lines. The one-line definition test does not apply.

**SMALL** · A specialization of the product rule.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"Hasse derivatives" "product rule" vanishing lower derivatives of one factor` | [Trace Hermitian Codes Have Vanishing Bias](https://drops.dagstuhl.de/storage/00lipics/lipics-vol383-ccc2026/html/LIPIcs.CCC.2026.35/LIPIcs.CCC.2026.35.html) states the univariate product rule and vanishing on constants. |
| General | `"Hasse derivatives" multivariate "Leibniz rule" polynomial product` | [Cslib Frontier](https://www.cslib.io/cslib-frontier/CslibFrontier/Foundations/Combinatorics/Kakeya/MultiplicityMethod.html) formalizes the multivariate convolution over commutative semirings independently of mathlib. |
| Aliases | `"Hasse-Schmidt" truncated derivation constants subring higher derivatives linearity` | [Tight Closure and Differential Simplicity, §1.1](https://www.usna.edu/Users/math/traves/_files/documents/tightclosureanddiffsimplicity.pdf#page=3) describes the abstract Hasse–Schmidt law. |
| nLab | `site:ncatlab.org "Hasse derivatives" "Leibniz rule" multivariate polynomial` | No direct hit. A follow-up `site:ncatlab.org "Hasse-Schmidt derivation" product` returned a [definition snippet](https://ncatlab.org/nlab/show/Hasse-Schmidt%2Bderivation). The page failed to open. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) "Hasse derivatives" "Leibniz rule" multivariate polynomial` | [MO on differential operators](https://mathoverflow.net/questions/56860/explicit-ring-of-differential-operators-for-polynomial-algebras-over-the-integer) concerns the ambient operator ring. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 "Hasse derivatives" "Leibniz rule" multivariate polynomial` | Filtered hits were older. [Duals of multiplicity codes, Proposition 2.2 (2025)](https://arxiv.org/pdf/2505.14472#page=3) sums over every pair of orders adding to the target. |
| Local | `clean.tex` | `disjoint`, `\Delta` in the separation argument at 408–424 motivate a surviving mixed term. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | This polynomial identity needs no scheme or categorical structure. |

The standard Leibniz sum allows either factor to kill any unwanted term. Keeping one chosen pair is a consequence of that formula.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ` | Arbitrary variables. |
| `R`, `[CommSemiring R]` | Coefficients, allowing positive characteristic and zero divisors. |
| `d`, `f`, `g` | Target order and both factors. |
| `hf` | Sufficient uniformly in `g`. For fixed factors only the other Leibniz products need vanish termwise. |

**STRICTLY NARROWER THAN STANDARD** · One verified weakening. Even for split `(0,2)`, take `f = X`, `g = X²` in characteristic two. The first derivative of `f` is 1, yet the other contributions vanish since the first derivative of `g` and second of `f` are zero. The retained term is X. The generalization and recovery of H29 in `trials/H29.lean` passed `lake env lean` cleanly. LSP diagnostics rejected the scratch path outside a Lean project.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Standard instances. |
| 2 Filters | Finite sum. |
| 3 Universal property | No universal mapping question. |
| 4 Substructures | No closure assumptions. |
| 5 Scalars | No domain required. |
| 6 Categories | No categorical data. |
| 7 Index | No finiteness assumption. |
| 8 Witness | Zero bare operator occurrences and one `hasseDeriv_mul` line. Abstractly `Finset.sum_eq_single_of_mem` already removes the other terms. Allow its chosen index to vary. |
| 9 Guard | Preserve the uniform-in-g corollary. Assuming only the top derivative of f vanishes fails for order two on X times X over ℕ. |

The general formula keeps exactly the specified contribution without assuming it is nonzero.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Isolate a chosen split using the Leibniz rule and additive cancellation of orders. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | `Finset.sum_eq_single_of_mem` and `Finset.mem_antidiagonal`. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `multivariate Hasse derivative of a product equals first factor times derivative of second factor when positive derivatives of first factor vanish through given order` | `Polynomial.hasseDeriv_mul`, `Polynomial.hasseDeriv`, `Polynomial.hasseDeriv_comp`, `MvPolynomial.pderiv_mul` |
| Lean Finder v4.28 | `Leibniz rule for Hasse derivatives of products with only one nonzero antidiagonal summand` | `Polynomial.hasseDeriv_mul`, `LaurentSeries.hasseDeriv_single_add`, `LaurentSeries.hasseDeriv_single`, `Polynomial.hasseDeriv_monomial` |
| Loogle | `Polynomial.hasseDeriv, _ (_ * _) = _ * _` | Unavailable. See search notes. |
| LeanSearch | `multivariate Hasse derivative of a product equals first factor times derivative of second factor when positive derivatives of first factor vanish through given order` | `MvPolynomial.pderiv_mul`, `Polynomial.hasseDeriv_mul`, `MvPolynomial.mkDerivation`, `HasDerivAt.fun_finset_prod` |
| LeanSearch | `Leibniz rule for Hasse derivatives of products with only one nonzero antidiagonal summand` | `derivWithin_fun_finset_prod`, `iteratedDerivWithin_smul`, `Derivation.leibniz`, `iteratedDeriv_fun_mul` |
| Local source (symbol index unavailable) | `hasseDeriv_mul_of` | No result |
| Pinned tree `rg` | `hasseDeriv_mul_of\|hasseDeriv_mul\b\|(?:theorem\|lemma) (?:coeff_mul_of\|sum_eq_single_of_mem\|pderiv_mul\|hasseDeriv_C)\b\|hasseDeriv.*eq_zero.*mul` | `Algebra/Polynomial/HasseDeriv.lean:211` is univariate and `Algebra/MvPolynomial/PDeriv.lean:110` is first-order. |



Loogle rejected the placeholder in function position. Typed retries `Polynomial.hasseDeriv, _ = _ * _` and `Polynomial.hasseDeriv, Finset.antidiagonal, _ = _` gave `Polynomial.hasseDeriv_coeff` and no match. The broader semantic searches returned the univariate rule. Pinned grep and local lookup found no `hasseDeriv_mul_of_single_split`.

**REFACTOR** · Normal form and syntax OK. Keep the simplified product on the right. Equality of first orders determines the complement, so one inequality suffices. No redundant original arguments.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.hasseDeriv_mul_of_degreeOf_eq_zero`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| None | Neither explicit references nor elaborated caller edges |

Grep for Leibniz expansions and factored derivatives in both libraries found no rederivation. The degree corollary supplies two rewrites in `Roth/Separation.lean:107,111`.

**NOT-COMPOSABLE**. `Polynomial.hasseDeriv_mul` plus `Finset.sum_eq_single_of_mem` cannot handle mixed orders. `MvPolynomial.pderiv_mul` only handles one ordinary derivative. Both lack the proposed multivariate Leibniz rule.

## Verdict · YES-but-generalise-first

**LITERATURE-WEAKENING · CHEAP**. The Phase 3 sum supports the Phase 4 weakening. Phase 5 lacks the multivariate formula. Phase 6 motivates retaining the first-factor corollary. After `hasseDeriv_mul` in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`, use

```lean
theorem hasseDeriv_mul_of_single_split {d a b : σ →₀ ℕ} {f g : MvPolynomial σ R}
    (hab : a + b = d)
    (h : ∀ i j, i + j = d → i ≠ a → hasseDeriv i f * hasseDeriv j g = 0) :
    hasseDeriv d (f * g) = hasseDeriv a f * hasseDeriv b g := by
  classical
  rw [hasseDeriv_mul, Finset.sum_eq_single_of_mem (a, b) (Finset.mem_antidiagonal.2 hab)]
  rintro ⟨i, j⟩ hij hne
  replace hij : i + j = d := Finset.mem_antidiagonal.1 hij
  exact h i j hij fun hi ↦ hne (Prod.ext hi (add_left_cancel
    (show i + j = i + b by rw [hi] at hij ⊢; exact hij.trans hab.symm)))
```

Use `zero_add d` for the original split and `hf` to kill every unwanted product. Run `$mathlib-quality-for-codex:generalise MvPolynomial.hasseDeriv_mul_of_hasseDeriv_eq_zero` before proposing the pair.
