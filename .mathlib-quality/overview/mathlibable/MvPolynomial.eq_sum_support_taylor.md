# `MvPolynomial.eq_sum_support_taylor`

[Inventory T19](../../../PROJECT_OVERVIEW.md#t19) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Expansion over semirings and all three original statements](../evidence/ForMathlib/Checks.lean#L661-L715)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/Taylor.lean:112](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L112) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Translation is an algebra map on multivariate polynomials. Hasse derivatives compute its coefficients.

## Statement · Phase 1

The polynomial equals the sum of its nonzero Taylor terms at α, with coefficients given by Hasse derivatives and powers of Xⱼ − αⱼ. An arbitrary set of variables and a commutative ring of coefficients.

```lean
∀ {σ : Type u_1} {A : Type u_2} [CommRing A] (α : σ → A) (P : MvPolynomial σ A), P = ∑ d ∈ ((MvPolynomial.taylor α) P).support, MvPolynomial.C ((MvPolynomial.eval α) ((MvPolynomial.hasseDeriv d) P)) * d.prod fun j n ↦ (MvPolynomial.X j - MvPolynomial.C (α j)) ^ n
```

Expand the translated polynomial by `as_sum` and translate back term by term using `taylor_neg_taylor`. The formulas `taylor_monomial` and `coeff_taylor` identify the factors.

## Preliminary checks · Phase 2

5 body lines. The one-line definition test does not apply.

**BIG**. This is the finite multivariate Taylor formula itself.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `multivariate Taylor formula finite sum Hasse derivatives polynomial f(x+y) expansion support` | [Putz, prerequisites](https://research.vu.nl/ws/portalfiles/portal/367784086/Thesis_CasperPutz.pdf#page=32) identifies Taylor coefficients with Hasse derivatives. |
| General | `multivariate Hasse Taylor expansion coefficient commutative semiring addition translation multivariate polynomial shift` | [Cslib Frontier, multiplicity method](https://www.cslib.io/cslib-frontier/CslibFrontier/Foundations/Combinatorics/Kakeya/MultiplicityMethod.html) formalizes `coeff_shift_eq_eval_mvHasseDeriv` for arbitrary commutative semirings. |
| Aliases | `algebraic Taylor formula Hasse-Schmidt expansion several variables polynomial ring higher derivations` | [Brox, slide 26](https://www.math.bas.bg/algebra/seminarAiL/2021/No6_2021_02_19_J_Brox/seminarAiL20210219JoseBrox.pdf#page=26) covers centered bivariate expansion. |
| nLab | `site:ncatlab.org Taylor expansion Hasse derivatives multivariate polynomials f(x+y) coefficient` | Taylor series and analytic examples, no finite semiring formula. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) Taylor expansion Hasse derivatives multivariate polynomials f(x+y) coefficient` | Low-order expansions of real functions, no matching algebraic theorem. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 Taylor expansion Hasse derivatives multivariate polynomials f(x+y) coefficient` | [Novacoski and Spivakovsky](https://arxiv.org/pdf/2203.00576#page=6) use a univariate Hasse expansion. [Duals of multiplicity codes, Def. 2.1](https://arxiv.org/pdf/2505.14472#page=3) gives the multivariate additive formula over fields. |
| Local | `clean.tex` | `Taylor`, `P_α` at 501–528, 547–549 give the real bounded sum, monomial proof and translated support interpretation. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Finite sums and substitution use neither schemes nor higher categories. |

Substitute the center α and the polynomial vector X + β into the additive formula. The resulting identity only uses addition, multiplication and finite sums. Its semiring form is verified below.

## Generality and essentiality · Phases 4 and 5.5c

| Input | Role and necessity |
|---|---|
| `σ` | Arbitrary variables. Finite translated support and `Finsupp.prod` suffice. |
| `[CommRing A]` | Needed for arbitrary differences. Weaken to a commutative semiring for additive shifts. |
| `α, P` | The center controls coefficients and support. The input polynomial is unrestricted. |
| Second vector `β` | Freely chosen, including zero. Only reconstruction of `P` forces cancellation of the total shift for all inputs. |

**STRICTLY NARROWER THAN STANDARD**. One verified reformulation replaces subtraction by a second independent translation. [Checks.lean:667–673](../evidence/ForMathlib/Checks.lean#L667) proves it and [lines 696–699](../evidence/ForMathlib/Checks.lean#L696) recover the original. Both also compiled with the Taylor import alone.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Ordinary semiring instances. |
| 2 Filters | Finite sums, no limits. |
| 3 Universal property | Use polynomial substitution via `aeval`. |
| 4 Substructures | The finite support already gives the canonical index set. |
| 5 Scalars | Eliminate the need for negatives in the main statement. |
| 6 Categories | No categorical upgrade. |
| 7 Index | No finite variable type required. |
| 8 Witness | Three direct `taylor` applications on two lines, none after distributing over the sum. The abstract step is evaluation by a second substitution. |
| 9 Guard | The left side must translate by `β + α`. For `P = X i`, dropping that shift loses the constant term `β i + α i`. |
The additive theorem specializes to ordinary reconstruction and to expansion of the translated polynomial itself.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Combine the translations, distribute the outer map over the monomial expansion and identify coefficients. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | Reuse `as_sum` and `map_sum` with project results `taylor_monomial` and `coeff_taylor`. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `Taylor expansion of a multivariate polynomial as a sum of its Hasse derivatives at a point times powers of shifted variables over the support` | `Polynomial.taylor_coeff`, `Polynomial.sum_taylor_eq`, `Polynomial.taylor`, `Polynomial.hasseDeriv_apply` |
| Lean Finder v4.28 | `A multivariate polynomial translated by the sum of two vectors equals a finite sum of the first translated coefficients times monomials shifted by the second vector` | `MvPolynomial.iterToSum`, `MvPolynomial.sumToIter`, `MvPolynomial.sumToIter_Xr`, `MvPolynomial.iterToSum_C_X` |
| Loogle | `MvPolynomial.support, MvPolynomial.aeval, Finsupp.prod, _ = _` | No result |
| LeanSearch | `Taylor expansion of a multivariate polynomial as a sum of its Hasse derivatives at a point times powers of shifted variables over the support` | `Polynomial.taylor_apply`, `Polynomial.taylor_coeff`, `Polynomial.taylor`, `Polynomial.hasseDeriv_apply` |
| LeanSearch | `A multivariate polynomial translated by the sum of two vectors equals a finite sum of the first translated coefficients times monomials shifted by the second vector` | `translate_sum_right`, `MvPolynomial.eval_eq`, `WittVector.verschiebungFun_isPoly`, `LinearMap.toMvPolynomial_add` |
| Local source (symbol index warming) | `sum_taylor` | `Polynomial.sum_taylor_eq` |
| Pinned tree `rg` | `sum_taylor\|taylor_add_sum\|taylor.*hasseDeriv\|eq_sum.*taylor\|theorem (as_sum\|aeval_eq\|eval₂_eq)\b\|shift.*hasseDeriv` | Polynomial/Taylor.lean:208 has `Polynomial.sum_taylor_eq` in one variable. MvPolynomial/Basic.lean:967 and Eval.lean:72 have `as_sum` and `eval₂_eq`, without Hasse coefficients. |



Loogle `MvPolynomial.support, MvPolynomial.eval₂, _ = _` found both evaluation sums. `Polynomial.taylor, Polynomial.sum, _ = _` confirms the univariate theorem. Local indexing was warming. Neither multivariate form surfaced.

**RESTATE-BEFORE-SHIP**. Keep the expansion oriented from polynomial to sum for explicit rewriting. No global simp attribute or redundant parameters. Preserve the ring statement as a corollary.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.eq_sum_Iic_hasseDeriv`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| None | Neither explicit references nor elaborated caller edges |

Grep for both sum name orders, `as_sum` on a translation and centered powers found one caller at Taylor.lean:128. Roth/Taylor.lean:24 uses its bounded consequence without rederiving the support formula.

**NOT-COMPOSABLE**. `eval₂_eq` expands a substitution but leaves the translated coefficients unidentified. `as_sum`, `map_sum` and `aeval_monomial` still need a composition law and the project Hasse coefficient theorem. The univariate formula has no arbitrary index set.

## Verdict · YES-but-generalise-first

**LITERATURE-WEAKENING · CHEAP**. Use the additive Taylor identity as the primary theorem.

```lean
theorem taylor_add_sum {R : Type*} [CommSemiring R] (α β : σ → R) (P : MvPolynomial σ R) :
    taylor (β + α) P = ∑ d ∈ (taylor α P).support, C (eval α (hasseDeriv d P)) *
      d.prod fun j n ↦ (X j + C (β j)) ^ n := by
  rw [← taylor_taylor]
  conv_lhs => rw [(taylor α P).as_sum, map_sum]
  simp [taylor_monomial, coeff_taylor]
```

Keep the ring form via `simpa [sub_eq_add_neg] using taylor_add_sum α (-α) P`. The same proof supports arbitrary finite supersets via `Finset.sum_subset` and evaluation at a second point, as verified in [Checks.lean:675–686](../evidence/ForMathlib/Checks.lean#L675).

Run `$mathlib-quality-for-codex:generalise MvPolynomial.eq_sum_support_taylor` before submitting.
