# `MvPolynomial.hasseCoeff_eq_zero_iff`

[Inventory H05](../../../PROJECT_OVERVIEW.md#h05) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Simplifications](../evidence/ForMathlib/Checks.lean#L275-L281)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:70](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L70) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The multivariate Hasse derivative is defined on monomials and extended linearly. Translation recovers its coefficients.

## Statement · Phase 1

The natural binomial factor vanishes exactly when some requested order exceeds its corresponding exponent. The two multi-indices have finitely many nonzero natural entries. The product is taken in the natural numbers.

```lean
∀ {σ : Type u_1} (d k : σ →₀ ℕ), MvPolynomial.hasseCoeff d k = 0 ↔ ¬d ≤ k
```

Uses `Finset.prod_eq_zero_iff` to detect a vanishing factor, then `Nat.choose_eq_zero_iff` to identify a violated coordinate inequality in `Finsupp.le_iff`.

## Preliminary checks · Phase 2

2 body lines. The one-line definition test does not apply.

**SMALL** · Supporting vanishing criterion.

## Literature · Phase 3

| Channel | Query | Finding |
|---|---|---|
| Local | `otherwise`, `binom`, `multi-index` | `clean.tex` 122–134 gives the zero branch. |
| Specific | `"Hasse derivative" "products of binomial coefficients" zero multi-index` | [IEEE paper p. 2374](https://perso.ens-lyon.fr/gilles.villard/BIBLIOGRAPHIE/PDF/ieee-2015.pdf#page=5) gives the product and vanishing outside the order interval. |
| General | `"multi-index" binomial coefficient convention zero if not less than or equal` | [Rydh §2](https://davidrydh.se/papers/gengamma20070521.pdf#page=4) treats finitely supported indices and multinomials. Different count. |
| Alias | `"higher derivations" monomial binomial coefficient vanishes order` | Abstract Hasse–Schmidt derivations, no stronger criterion. |
| nLab | `site:ncatlab.org` + Q | [Single-variable case](https://ncatlab.org/nlab/show/Hasse-Schmidt%2Bderivative). |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com)` + Q | [Summation restricted by order](https://math.stackexchange.com/questions/2608977/rank-of-a-polynomial-function-over-finite-fields). |
| Recent arXiv | `site:arxiv.org after:2021-12-25` + Q | [Laurent series p. 4](https://arxiv.org/pdf/2609.06010#page=4) allows negative exponents outside this setting. |
| Stacks / nCatLab | N/A | Integer zero test without schemes or categorical structure. |
| ChatGPT | N/A | `ask_chatgpt_math` unavailable. |

Q = `Hasse derivative multi-index binomial vanishing`. Standard coordinatewise condition. The converse follows by positivity of every admissible integer factor.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ` | Arbitrary variable set, includes finite tuples. |
| `d` | Requested orders determine product support and lower indices. |
| `k` | Exponents determine the upper indices and order comparison. |

**MAXIMALLY GENERAL** for the defined coefficient, zero weakenings. Changing the domain of `k` would change the definition.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | No assumptions. |
| 2 Filters | Finite. |
| 3 Universal property | Numerical equality. |
| 4 Substructures | No closure predicate. |
| 5 Scalars | Already ring-independent. |
| 6 Categories | No morphisms. |
| 7 Index | Natural exponents intrinsic. |
| 8 Concrete witness | One `hasseCoeff` line, zero after expansion. Abstract zero detection already exists as `Finsupp.prod_eq_zero_iff`. |
| 9 Guard | Keep natural values. Casting into characteristic two kills two choose one despite admissibility. |

No further modernization.

| Strategy | Assessment |
|---|---|
| Topology | No neighborhoods. |
| Algebra | No inclusions. |
| Analysis | No limits. |
| Categories | No construction. |
| Missing helpers | None. Use the existing support-product lemma. |

**REFACTOR-RECOMMENDED · CHEAP**. Verified shorter proof in `H05Named.lean`. Risk N/A for a theorem.

## Mathlib · Phase 5

A = `multivariate Hasse derivative binomial coefficient zero iff the requested order exceeds an exponent`. B = `product of natural binomial coefficients over finite support vanishes iff a coordinate is too large`.

| Method | Queries and hits |
|---|---|
| Lean Finder v4.28 | A, B → `Polynomial.hasseDeriv_eq_zero_of_lt_natDegree`, `Nat.choose_eq_zero_iff`. |
| Loogle | `Nat.choose, _ = 0 ↔ _`, `Finsupp.prod, _ = 0 ↔ _` → scalar and product tests. |
| LeanSearch | A, B → univariate Hasse, `Nat.choose_ne_zero_iff`. |
| Pinned tree `rg` | `hasseCoeff_eq_zero_iff`, `Finsupp.choose_eq_zero_iff` absent. `Algebra/BigOperators/Finsupp/Basic` 223, `Data/Nat/Choose/Basic` 122 and `Data/Finsupp/Order` 242 supply separate steps. |
| Local | `hasseCoeff_eq_zero_iff` absent, `choose_eq_zero_iff` and `Finsupp.prod_eq_zero_iff` found. `Finsupp.le_iff` confirmed by compiler. Symbol index unavailable. |

**SHIP-AS-STATED** · Normal form and syntax OK. Prefer zero on the left and failed order on the right over a support witness or nonzero variant. All three callers use the reverse implication. No superfluous arguments.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.hasseDeriv_mul_X`, `MvPolynomial.coeff_hasseDeriv`, `MvPolynomial.hasseDeriv_C`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| None | Neither explicit references nor elaborated caller edges |

Grep of both libraries for `hasseCoeff_eq_zero_iff`, `choose_eq_zero_iff`, `prod_eq_zero_iff` found no rederivation. The Wronskian product concerns differences.

**NOT-COMPOSABLE as a named criterion.** In `H05.lean`, mathlib-only `exact?` failed. The expanded product closes by `simp [Finsupp.prod_eq_zero_iff, Nat.choose_eq_zero_iff, Finsupp.le_iff]`. This is a borderline short simplification. Those three alone with `simp only` leave an existential versus a negated universal. The nonzero route also needs double negation. Both full proofs passed.

## Verdict · YES-add-as-is

Phase 3 supports the unrestricted natural test. Phases 4–6 show a gap between scalar vanishing and multivariate order. With the coefficient API, this equivalence hides support manipulation in `hasseDeriv_mul_X`, `coeff_hasseDeriv` and `hasseDeriv_C` (127, 149, 164). Include it with its definition wherever that lands. If the coefficient moves, follow its argument order.

Proposed PR **feat(Algebra/MvPolynomial): add multi-index Hasse coefficients and their zero criterion** in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`. Use the checked proof `simp [hasseCoeff, Finsupp.prod_eq_zero_iff, Nat.choose_eq_zero_iff, Finsupp.le_iff]`.

- [ ] Run `$mathlib-quality-for-codex:generalise MvPolynomial.hasseCoeff_eq_zero_iff`.
- [ ] Run `$mathlib-quality-for-codex:cleanup` on the file and declaration.
- [ ] Select a reviewer from recent commits in the destination directory.
