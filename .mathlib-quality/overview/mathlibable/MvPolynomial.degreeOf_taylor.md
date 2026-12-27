# `MvPolynomial.degreeOf_taylor`

[Inventory T18](../../../PROJECT_OVERVIEW.md#t18) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Algebra-valued centers](../evidence/ForMathlib/Checks.lean#L549-L583) · [Support preservation and exact criterion](../evidence/ForMathlib/Checks.lean#L622-L659) · [Three semiring proofs](../evidence/ForMathlib/Checks.lean#L134-L156)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/Taylor.lean:106](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L106) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Translation is an algebra map on multivariate polynomials. Hasse derivatives compute its coefficients.

## Statement · Phase 1

Translation preserves each partial degree over a commutative ring. An arbitrary set of variables and a commutative ring of coefficients.

```lean
∀ {σ : Type u_1} {A : Type u_2} [CommRing A] (α : σ → A) (j : σ) (P : MvPolynomial σ A), MvPolynomial.degreeOf j ((MvPolynomial.taylor α) P) = MvPolynomial.degreeOf j P
```

Apply `degreeOf_taylor_le` in both directions, using `taylor_neg_taylor` to identify the reverse translate with the original polynomial.

## Preliminary checks · Phase 2

2 body lines. The one-line definition test does not apply.

**SMALL**. The reverse bound in the current proof uses the inverse translation.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `multivariate polynomial individual degree unchanged translation in each variable shift preserves degree polynomial ring` | [Cslib Frontier](https://www.cslib.io/cslib-frontier/CslibFrontier/Foundations/Data/MvPolynomial/Shift.html) proves the coordinate upper bound for algebra-valued shifts. The equality needs a separate argument. |
| General | `semiring polynomial translation preserves maximal monomials nonzero coefficients individual degrees under substitution` | Polynomial semirings and induction, no direct equality. |
| Aliases | `shifted support multivariate polynomials Newton polytope highest degree monomials under additive shifts individual degree` | Newton polytopes and the same shift bound. A shift can change the full support. |
| nLab | `site:ncatlab.org shifted polynomial individual degree preserved translation polynomial maximal monomial coefficient` | Definitions of degree and monicity, no translation invariant. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) shifted polynomial individual degree preserved translation polynomial maximal monomial coefficient` | Representations by shifted monomials and Gröbner bases, no matching equality. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 shifted polynomial individual degree preserved translation polynomial maximal monomial coefficient` | [Shifted Popov forms](https://arxiv.org/pdf/2203.00940#page=9) use degree offsets for polynomial matrices. No match for variable translation. |
| Local | `clean.tex` | `degree`, `Taylor`, `P_α` at 501–506 and 547–548 give coordinate bounds on a translated expansion over the reals. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Degree and finite support involve no scheme theory or higher categories. |

The univariate semiring precedent is `Polynomial.natDegree_taylor`. Maximal exponents in the coordinatewise order replace the leading exponent.

## Generality and essentiality · Phases 4 and 5.5c

| Input | Role and necessity |
|---|---|
| `σ, j` | Any variables and a chosen coordinate. No decidable equality or finiteness hypothesis. |
| `A` | Weaken `CommRing` to `CommSemiring`. Only the inverse-shift proof uses negatives. |
| `α, P` | Arbitrary point and polynomial. The empty support case is automatic. |
| Coefficient extension | For all inputs at fixed `j`, it is necessary and sufficient that the coefficient map reflect zero. |

**STRICTLY NARROWER THAN STANDARD**. [Checks.lean:134–150](../evidence/ForMathlib/Checks.lean#L134) proves the semiring equality. Every supporting exponent lies below a maximal one whose coefficient survives translation. This gives the reverse inequality without subtraction.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Standard semiring instances. |
| 2 Filters | No limits. |
| 3 Universal property | Translation remains substitution by `aeval`. |
| 4 Substructures | Finite support supplies maximal elements. |
| 5 Scalars | Drop additive inverses and allow a zero-reflecting coefficient map. |
| 6 Categories | No categorical machinery. |
| 7 Index | Variables already unrestricted. |
| 8 Witness | One direct `taylor` use in the body, two references to the degree bound and one inverse law. Any invertible map with both degree bounds would suffice. |
| 9 Guard | Only coefficient change preserves the full support under zero reflection. Translation can add a constant term to `X j`. |
The stronger theorem can dispense with invertibility altogether.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Combine the degree bound with persistence of maximal coefficients. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | Share `coeff_taylor_max` with zero reflection. Use `degreeOf_eq_sup` for coefficient change. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `Translation by a vector preserves the degree in each variable of a multivariate polynomial over a commutative semiring` | `MvPolynomial.degree_finSuccEquiv`, `MvPolynomial.degreeOf_coeff_finSuccEquiv`, `MvPolynomial.degreeOf_rename_of_injective`, `MvPolynomial.natDegree_finSuccEquiv` |
| Lean Finder v4.28 | `Changing coefficients by a semiring map reflecting zero and then shifting by a constant preserves each individual polynomial degree` | `Polynomial.map_natDegree_eq_sub`, `Polynomial.map_natDegree_eq_natDegree`, `Polynomial.mono_map_natDegree_eq`, `Polynomial.degree_taylor` |
| Loogle | `MvPolynomial.degreeOf, MvPolynomial.aeval, _ = _` | No result |
| LeanSearch | `Translation by a vector preserves the degree in each variable of a multivariate polynomial over a commutative semiring` | `Polynomial.algEquivAevalXAddC`, `Polynomial.map_natDegree_eq_natDegree`, `MvPolynomial.degrees_map_of_injective`, `MvPolynomial.degreeOf` |
| LeanSearch | `Changing coefficients by a semiring map reflecting zero and then shifting by a constant preserves each individual polynomial degree` | `Polynomial.degree_map`, `MvPowerSeries.map`, `Polynomial.mapRingHom`, `Polynomial.map_natDegree_eq_natDegree` |
| Local source (symbol index warming) | `degreeOf_taylor` | No result |
| Pinned tree `rg` | `degreeOf_(taylor\|shift\|map\|aeval)\|degrees_(taylor\|shift\|map)\|natDegree_taylor\|support_map_of_injective\|degreeOf_eq_sup\b` | MvPolynomial/Degrees.lean:196,223 gives `degrees_map_of_injective` and `degreeOf_eq_sup`. Polynomial/Taylor.lean:93 handles one variable. No multivariate translation equality. |



Loogle `MvPolynomial.degreeOf, MvPolynomial.map, _ = _` had no hits. `Polynomial.taylor, Polynomial.natDegree, _ = _` found `Polynomial.natDegree_taylor`. The local index was warming.

**RESTATE-BEFORE-SHIP**. Keep the `@[simp]` orientation and argument order. Weaken the coefficient class. All explicit arguments matter.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.eq_sum_Iic_hasseDeriv`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| None | Neither explicit references nor elaborated caller edges |

Grep for `degreeOf_taylor`, degree after `taylor` or `aeval`, and inverse translation showed no independent rederivation. Taylor.lean:127 simplifies the translated support bound. Roth/Index.lean:214 only uses the inequality.

**NOT-COMPOSABLE**. `degrees_map_of_injective` controls coefficient change alone. `degreeOf_eq_natDegree` followed by `Polynomial.natDegree_taylor` would require proving how translation acts on the remaining polynomial coefficients. Both the inverse shift and the upper bound in the source proof are project results.

## Verdict · YES-but-generalise-first

**LITERATURE-WEAKENING · MODERATE**. Match the semiring generality of univariate Taylor degree preservation. The checked proof shares the maximal-coefficient lemma with the zero criterion.

```lean
@[simp] theorem degreeOf_taylor {R : Type*} [CommSemiring R]
    (α : σ → R) (j : σ) (P : MvPolynomial σ R) :
    degreeOf j (taylor α P) = degreeOf j P := by
  refine le_antisymm (degreeOf_taylor_le α j P) (degreeOf_le_iff.mpr fun d hd ↦ ?_)
  obtain ⟨m, hdm, hm⟩ := P.support.exists_le_maximal hd
  refine (hdm j).trans (monomial_le_degreeOf j ?_)
  rw [mem_support_iff, coeff_taylor_max hm]
  exact mem_support_iff.mp hm.1
```

[Checks.lean:549–576](../evidence/ForMathlib/Checks.lean#L549) factors the algebra-valued shift through `map`. [Lines 633–641](../evidence/ForMathlib/Checks.lean#L633) replace injectivity by `∀ r : R, algebraMap R A r = 0 ↔ r = 0` using `coeff_map` to preserve support. The converse passed `lake env lean` in `T18.lean`. If a nonzero `r` maps to zero, `C r * X j` drops from degree one to zero under every shift into that algebra.

Run `$mathlib-quality-for-codex:generalise MvPolynomial.degreeOf_taylor` before submitting the Taylor API.
