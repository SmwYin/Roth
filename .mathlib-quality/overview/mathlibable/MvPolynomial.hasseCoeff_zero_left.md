# `MvPolynomial.hasseCoeff_zero_left`

[Inventory H06](../../../PROJECT_OVERVIEW.md#h06) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Simplifications](../evidence/ForMathlib/Checks.lean#L275-L281)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:76](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L76) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The multivariate Hasse derivative is defined on monomials and extended linearly. Translation recovers its coefficients.

## Statement · Phase 1

The binomial factor of the zero order equals one at every exponent. The exponent is any finitely supported natural multi-index.

```lean
∀ {σ : Type u_1} (k : σ →₀ ℕ), MvPolynomial.hasseCoeff 0 k = 1
```

In `hasseCoeff` the support of the zero multi-index is empty, so its product equals one.

## Preliminary checks · Phase 2

1 body line. The one-line definition test does not apply.

**SMALL** · Empty product specialization.

## Literature · Phase 3

| Channel | Query | Finding |
|---|---|---|
| Local | `zero`, `i_j`, `k_j` | `clean.tex` 122–134 specializes at order zero. |
| Specific | `"Hasse derivative" "order zero" monomial binomial` | [Hanson p. 4](https://personal.science.psu.edu/rcv4/stepanovs-method-hyperelliptic.pdf#page=4) treats scalar factors. |
| General | `"multi-index" "binomial coefficient" zero lower index equals one` | Finite coordinate products, as in [the IEEE formula p. 2374](https://perso.ens-lyon.fr/gilles.villard/BIBLIOGRAPHIE/PDF/ieee-2015.pdf#page=5). |
| Alias | `"zeroth Hasse derivative" identity polynomial` | [Kalinov–Kruglyak p. 1334](https://nyjm.albany.edu/j/2021/27-51v.pdf#page=7) gives the scalar formula. |
| nLab | `site:ncatlab.org` + Q | No results. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com)` + Q | No results. |
| Recent arXiv | `site:arxiv.org after:2021-12-25` + Q | No results. |
| arXiv full text | `order ¯0` in [Machida (2025), §4.1.1](https://arxiv.org/pdf/2507.05592#page=13) | Product coefficients, order zero gives the original polynomial. |
| Stacks / nCatLab | N/A | Empty product with no scheme or categorical assumptions. |
| ChatGPT | N/A | `ask_chatgpt_math` unavailable. |

Q = `"Hasse derivative" "order zero" polynomial`. The finite-variable formula has every factor one. With finite support the indexing set is empty, so the result holds for arbitrary factors.

## Generality and essentiality · Phases 4 and 5.5c

| Argument | Assessment |
|---|---|
| `σ` | Variable set, already arbitrary. |
| `k` | Arbitrary exponent required to state the coefficient, irrelevant to the empty product. |

**MAXIMALLY GENERAL** for this coefficient. No hypotheses to weaken.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | No premises. |
| 2 Filters | Finite. |
| 3 Universal property | Numerical value. |
| 4 Substructures | No closure. |
| 5 Scalars | No coefficient ring. |
| 6 Categories | No morphisms. |
| 7 Index | Natural orders required by the operation. |
| 8 Concrete witness | One `hasseCoeff` line, zero after expansion. Abstract form `(0 : α →₀ M).prod h = 1` already available for any `h : α → M → N` with `[Zero M] [CommMonoid N]`. |
| 9 Guard | Valid specialization at `h j = (k j).choose`. |

Modern abstraction available directly in mathlib.

| Strategy | Assessment |
|---|---|
| Topology | No neighborhoods. |
| Algebra | No inclusions. |
| Analysis | No limits. |
| Category theory | No construction. |
| Helpers | Existing empty-product rule suffices. |

**MATHLIB-IDIOMATIC**. Risk N/A for a theorem.

## Mathlib · Phase 5

A = `multivariate Hasse binomial coefficient of zero order equals one`. B = `product over the support of the zero finitely supported function is one`.

| Method | Queries and results |
|---|---|
| Lean Finder v4.28 | A → `Ring.choose_zero_right`. B → `Finsupp.prod_zero_index`. |
| Loogle | `Finsupp.prod, _ = 1`, `Nat.choose, _ = 1` → `Finsupp.prod_zero_index`, `Nat.choose_zero_right`. |
| LeanSearch | A → scalar and `MvPolynomial.esymm_zero`. B → `Finsupp.prod_zero_index`. |
| Pinned tree `rg` | `hasseCoeff_zero_left`, `Finsupp.choose_zero_right` absent. `prod_zero_index` found with proof `rfl`. |
| Local | `hasseCoeff_zero_left` absent. `prod_zero_index`, `choose_zero_right` found. Symbol index unavailable. |

**SHIP-AS-STATED** if kept locally. Normal form OK, one on the right. Syntax OK, pointwise equality simplifies applications more directly than function equality. No superfluous arguments.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.hasseDeriv_zero_apply`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| None | Neither explicit references nor elaborated caller edges |

Grep for `hasseCoeff 0`, `hasseCoeff_zero_left` and `Finsupp.prod_zero_index` in both libraries found no independent derivation.

## Verdict · NO-mathlib-has-it

**COMPOSABLE** directly. The Phase 3 normalization is a specialization of the Phase 4 abstract product. Phase 5 identified `Finsupp.prod_zero_index` at `Mathlib/Algebra/BigOperators/Finsupp/Basic.lean:87`. The following passed `lake env lean` in `H06.lean` with `MvPolynomial` open.

```lean
example {σ : Type*} (k : σ →₀ ℕ) : hasseCoeff 0 k = 1 := Finsupp.prod_zero_index
```

No external callers. Replace the sole same-file use in `hasseDeriv_zero_apply` with `simp [coeff_hasseDeriv, hasseCoeff]` and delete the duplicate. A bundled `@[simp]` rule in `ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean` remains useful if the coefficient becomes public and callers should avoid explicit unfolding. No independent submission.
