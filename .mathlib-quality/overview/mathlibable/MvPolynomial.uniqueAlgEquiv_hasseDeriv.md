# `MvPolynomial.uniqueAlgEquiv_hasseDeriv`

[Inventory H32](../../../PROJECT_OVERVIEW.md#h32) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:323](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L323) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The multivariate Hasse derivative is defined on monomials and extended linearly. Translation recovers its coefficients.

## Statement · Phase 1

For one variable the canonical equivalence to univariate polynomials carries the multivariate Hasse derivative to the ordinary univariate Hasse derivative of the corresponding order. There is exactly one variable and the coefficients form a commutative semiring.

```lean
∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] [Unique σ] (d : σ →₀ ℕ) (P : MvPolynomial σ R), (MvPolynomial.uniqueAlgEquiv R σ) ((MvPolynomial.hasseDeriv d) P) = (Polynomial.hasseDeriv (d default)) ((MvPolynomial.uniqueAlgEquiv R σ) P)
```

Compares coefficients through `coeff_uniqueAlgEquiv`, `coeff_hasseDeriv` and `Polynomial.hasseDeriv_coeff`. By `Finsupp.unique_single` the order is concentrated at the unique variable.

## Preliminary checks · Phase 2

4 body lines. The one-line definition test does not apply.

**BIG** · Main compatibility result at line 32.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"Hasse derivatives" multivariate "univariate case" polynomial one variable Taylor identification` | [On Zeros of a Polynomial in a Finite Grid](https://cage.ugent.be/geometry/Files/421/AlonFuredi.pdf#page=17) treats Hasse operators over rings. |
| General | `univariate multivariate polynomial "Hasse derivatives" one variable multi-index derivatives coefficients` | [Salame, §2.2](https://www.math.tau.ac.il/~amnon/Students/roie.salame.pdf#page=10) uses translation coefficients over fields. |
| Aliases | `"Hasse partial derivatives" multivariate "univariate" m = 1 polynomial` | [Appendix D.1](https://opencryptology.org/2025/2008/versions/20260428T172000Z.pdf#page=52) explicitly uses natural-number orders in the one-variable case. |
| nLab | `site:ncatlab.org "Hasse derivatives" one variable multivariate univariate polynomial` | No results. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) "Hasse derivatives" one variable multivariate univariate polynomial` | [Chain rule question](https://math.stackexchange.com/questions/4527839/the-chain-rule-in-multivariate-partial-hasse-derivatives) concerns substitution. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 "Hasse derivatives" one variable multivariate univariate polynomial` | Filtered hits were older. Compare [Example 2.7](https://arxiv.org/pdf/1801.09852#page=6) with [2025 Definition 2.1](https://arxiv.org/pdf/2505.14472#page=3) for univariate and multivariate translation. |
| Local | `clean.tex` | `univariate`, `one-variable` at 152–155, 621–623 and 695–696 motivate the conversion used for root multiplicity. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Only ordinary algebra equivalences and coefficients enter, without schemes or categorical structure. |

For a single variable the translated coefficient of multi-order `d` is the univariate coefficient of order `d default`. The identification extends from fields and rings to commutative semirings.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ`, `[Unique σ]` | Arbitrary singleton type. `Subsingleton` alone allows the empty type and supplies no coordinate. |
| `R`, `[CommSemiring R]` | Required by the algebra equivalence. |
| `d` | Any finitely supported order, inferred as a single by uniqueness. |
| `P` | Any polynomial in the source of the equivalence. |

**MAXIMALLY GENERAL** for this equivalence. No weakening identified.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Uses `Unique` and semiring instances. |
| 2 Filters | No limits. |
| 3 Universal property | Canonical equivalence already bundles the map. |
| 4 Substructures | No closure condition. |
| 5 Scalars | No characteristic assumptions. |
| 6 Categories | Direct algebra equivalence. |
| 7 Index | Any singleton type suffices. |
| 8 Witness | Zero bare equivalence names and two `coeff_uniqueAlgEquiv` uses on one line. A coefficient-preserving replacement would already agree by extensionality. |
| 9 Guard | An arbitrary algebra equivalence may rescale X. Over ℚ the substitution X ↦ 2X sends its first derivative to 1 while differentiating the image gives 2. |

No beneficial modernization.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Compare coefficients and normalize the order by `Finsupp.unique_single`. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | `coeff_uniqueAlgEquiv` and `Polynomial.hasseDeriv_coeff` match the proposed multivariate coefficient formula. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `one variable algebra equivalence sends a multivariate Hasse derivative to the univariate Hasse derivative of the corresponding order` | `Polynomial.Bivariate.Polynomial.Bivariate.pderiv_one_equivMvPolynomial`, `Polynomial.Bivariate.Polynomial.Bivariate.pderiv_zero_equivMvPolynomial`, `Polynomial.Bivariate.pderiv_zero_equivMvPolynomial`, `Polynomial.Bivariate.pderiv_one_equivMvPolynomial` |
| Lean Finder v4.28 | `compatibility of the equivalence between polynomials in a singleton type and univariate polynomials with higher differentiation` | `MvPolynomial.pUnitAlgEquiv`, `MvPolynomial.pUnitAlgEquiv_apply`, `Polynomial.Bivariate.Polynomial.Bivariate.pderiv_one_equivMvPolynomial`, `Polynomial.Bivariate.pderiv_one_equivMvPolynomial` |
| Loogle | `MvPolynomial.uniqueAlgEquiv, Polynomial.hasseDeriv, _ = _` | No result |
| LeanSearch | `one variable algebra equivalence sends a multivariate Hasse derivative to the univariate Hasse derivative of the corresponding order` | `MvPolynomial.finSuccEquiv`, `MvPolynomial.pUnitAlgEquiv`, `AlgebraicIndependent.mvPolynomialOptionEquivPolynomialAdjoin`, `Polynomial.toMvPolynomial` |
| LeanSearch | `compatibility of the equivalence between polynomials in a singleton type and univariate polynomials with higher differentiation` | `MvPolynomial.pUnitAlgEquiv`, `MvPolynomial.pUnitAlgEquiv_monomial`, `freeRingPunitEquivPolynomialInt`, `freeCommRingPunitEquivPolynomialInt` |
| Local source (symbol index unavailable) | `uniqueAlgEquiv_hasseDeriv` | No result |
| Pinned tree `rg` | `uniqueAlgEquiv.*[dD]eriv\|[dD]eriv.*uniqueAlgEquiv\|coeff_uniqueAlgEquiv\|hasseDeriv_coeff\b\|hasseDeriv.*toMvPolynomial\|toMvPolynomial.*hasseDeriv` | `Algebra/MvPolynomial/Equiv.lean:103,115` transports coefficients in both directions. `Algebra/Polynomial/HasseDeriv.lean:67` handles univariate coefficients. |



Loogle `MvPolynomial.uniqueAlgEquiv, _ = _` found coefficient and evaluation lemmas. The `pUnitAlgEquiv` semantic hits refer to the deprecated abbreviation at `Equiv.lean:123`. Loogle rejected that identifier. After a rate limit, `"pUnitAlgEquiv", Polynomial.hasseDeriv, _ = _` and pinned grep gave no match.

**SHIP-AS-STATED** · Normal form and syntax OK. The right side moves differentiation into `Polynomial` and exposes the order at `default`. No redundant arguments.

## Call sites · Phase 6

No same-file callers.

1 reference across 1 other file, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/Index.lean:226](../../../Roth/Index.lean#L226) | `Roth.index_eq_rootMultiplicity_div` · `rw [Polynomial.taylor_coeff, ← uniqueAlgEquiv_hasseDeriv]` |

Grep for the operator with either equivalence in both libraries found no independent proof. At line 226 the caller rewrites backwards after `Polynomial.taylor_coeff` to apply `MvPolynomial.eval₂_uniqueAlgEquiv`.

**NOT-COMPOSABLE**. `MvPolynomial.coeff_uniqueAlgEquiv` and `Polynomial.hasseDeriv_coeff` still require the new multivariate coefficient rule. Alternatively, applying the inverse equivalence reduces to the proposed H31 embedding law after normalizing the order. H31 itself is absent from mathlib.

## Verdict · YES-add-as-is

Phase 3 confirms the one-variable identification and Phase 4 uses the full singleton API. Phase 5 lacks the operator rewrite. Its direction complements H31, and Phase 6 demonstrates why a named theorem helps with the root multiplicity calculation even with one direct caller.

Proposed PR **feat(Algebra/MvPolynomial): transport Hasse derivatives through the one-variable equivalence** in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`. Group with `hasseDeriv_single_toMvPolynomial` and `coeff_hasseDeriv`.

- [ ] Run `$mathlib-quality-for-codex:generalise MvPolynomial.uniqueAlgEquiv_hasseDeriv`.
- [ ] Run `$mathlib-quality-for-codex:cleanup` on the file and theorem.
- [ ] Select a reviewer from recent directory commits.
