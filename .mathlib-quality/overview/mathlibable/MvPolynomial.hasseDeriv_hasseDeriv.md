# `MvPolynomial.hasseDeriv_hasseDeriv`

[Inventory H19](../../../PROJECT_OVERVIEW.md#h19) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:207](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L207) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The multivariate Hasse derivative is defined on monomials and extended linearly. Translation recovers its coefficients.

## Statement · Phase 1

Composing Hasse derivatives of orders `e` and `d` gives the derivative of their sum scaled by `hasseCoeff d (d + e)`. The coefficients form a commutative semiring and both orders are arbitrary.

```lean
∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (d e : σ →₀ ℕ) (P : MvPolynomial σ R), (MvPolynomial.hasseDeriv d) ((MvPolynomial.hasseDeriv e) P) = ↑(MvPolynomial.hasseCoeff d (d + e)) • (MvPolynomial.hasseDeriv (d + e)) P
```

Applies `coeff_hasseDeriv` to the composite and to the single derivative. The shifted coefficients coincide and `hasseCoeff_mul_hasseCoeff` combines the scalar factors before casting.

## Preliminary checks · Phase 2

3 body lines. The one-line definition test does not apply.

**BIG** · Main composition theorem listed in the module.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"Hasse derivatives" "composition" multi-index multivariate iterative formula binomial` | [Nie–Wang p. 16](https://math.mit.edu/documents/spur/2013NieWang.pdf#page=16) gives the one-parameter composition law. |
| General | `"iterative higher derivation" "multi-index" binomial coefficients Hasse Schmidt` | [Remark 2.5](https://arxiv.org/pdf/1611.01940#page=5) gives the exact multi-index law and explains commuting coordinate operators. |
| Aliases | `"Hasse derivative" "Hasse derivative" iterative application polynomial binomial coefficient` | [ECCC 2026/032 p. 11](https://eccc.weizmann.ac.il/report/2026/032/download/#page=11) notes the binomial multiplier under iteration. |
| nLab | `site:ncatlab.org "Hasse derivatives" "iterative" polynomials multivariate` | No results. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) "Hasse derivatives" "iterative" polynomials multivariate` | No results. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 "Hasse derivatives" "iterative" polynomials multivariate` | Web query empty. Full-text `"Hasse derivatives" "iterative" multi-index Hasse derivative composition binomial` found [Machida (2025), §4.1.1](https://arxiv.org/pdf/2507.05592#page=13) for the factors only. |
| Local | `clean.tex` | `composition`, `Hasse`, `i_j` at 579–583 give this exact formula. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Polynomial iteration here requires no schemes or categorical construction. |

The standard iterativity law has the product of coordinate binomials as multiplier. For an abstract iterative higher derivation this is a defining condition. For polynomials it requires proof.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ` | Arbitrary variables extend finite tuples. |
| `R`, `[CommSemiring R]` | Coefficient type, natural cast and scalar action for the given polynomial operator. |
| `d`, `e` | Arbitrary outer and inner orders, both needed for the factor. |
| `P` | Arbitrary input for the pointwise rule. |

**MAXIMALLY GENERAL** for this operator. No assumptions to weaken.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Already typeclass-based. |
| 2 Filters | Finite support. |
| 3 Universal property | Direct operator equality. |
| 4 Substructures | No closure. |
| 5 Scalars | Already commutative semirings. |
| 6 Categories | No higher structure needed. |
| 7 Index | Natural multiplicities intrinsic. |
| 8 Witness | Zero bare `hasseDeriv` occurrences, three `coeff_hasseDeriv` rewrites on one line. Abstracting the operator would require its full coefficient formula, which uniquely determines it. |
| 9 Guard | The factor cannot be canceled. At order one twice in characteristic two it vanishes. |

No further modernization.

| Strategy | Assessment |
|---|---|
| Topology | No neighborhoods. |
| Algebra | Coefficient extensionality avoids dividing by factorials. |
| Analysis | No limits. |
| Categories | No construction. |
| Helpers | Use the proposed coefficient and binomial product lemmas. |

**MATHLIB-IDIOMATIC**. Risk N/A for a theorem.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `the Hasse derivative of a Hasse derivative of a multivariate polynomial is a binomial multiple of their combined derivative` | `Polynomial.hasseDeriv_comp`, `LaurentSeries.hasseDeriv_comp`, `LaurentSeries.hasseDeriv_comp_coeff`, `Polynomial.hasseDeriv_mul` |
| Lean Finder v4.28 | `composition of two Hasse derivative linear maps equals choose times the derivative of summed orders` | `Polynomial.hasseDeriv_comp`, `LaurentSeries.hasseDeriv_comp`, `LaurentSeries.hasseDeriv_comp_coeff`, `Polynomial.hasseDeriv` |
| Loogle | `Polynomial.hasseDeriv, LinearMap.comp, _ = _ • _` | `Polynomial.hasseDeriv_comp` |
| LeanSearch | `the Hasse derivative of a Hasse derivative of a multivariate polynomial is a binomial multiple of their combined derivative` | `Polynomial.hasseDeriv_comp`, `LaurentSeries.hasseDeriv_comp_coeff`, `MvPolynomial.mkDerivation`, `Polynomial.binomExpansion` |
| LeanSearch | `composition of two Hasse derivative linear maps equals choose times the derivative of summed orders` | `Polynomial.hasseDeriv_comp`, `LaurentSeries.hasseDeriv_comp_coeff`, `LaurentSeries.hasseDeriv_comp`, `HasDerivAt.clm_comp` |
| Local source (symbol index unavailable) | `hasseDeriv_comp` | `LaurentSeries.hasseDeriv_comp`, `Polynomial.hasseDeriv_comp`, `LaurentSeries.hasseDeriv_comp_coeff` |
| Pinned tree `rg` | `MvPolynomial\.hasseDeriv_hasseDeriv\|(?:lemma\|theorem) (?:hasseDeriv_hasseDeriv\|hasseDeriv_comp\|hasseDeriv_comp_coeff)\b` | `Polynomial.hasseDeriv_comp` in `Algebra/Polynomial/HasseDeriv.lean` 154 is univariate. `LaurentSeries.hasseDeriv_comp` in `RingTheory/LaurentSeries.lean` 165 has scalar orders too. |



Additional Loogle `Polynomial.hasseDeriv _ (Polynomial.hasseDeriv _ _) = _` returned no direct pointwise match.

**SHIP-AS-STATED** · Normal form and syntax OK. A single derivative on the right reduces nesting. The pointwise equality rewrites under evaluation, whereas an equality of composed linear maps would first need application. Casting into `R` supports `MvPolynomial.smul_eq_C_mul`. No superfluous arguments.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.hasseDeriv_hasseDeriv_of_disjoint`, `MvPolynomial.pderiv_hasseDeriv`.

1 reference across 1 other file, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/Index.lean:103](../../../Roth/Index.lean#L103) | `Roth.index_sub_weight_le_index_hasseDeriv` · `rw [hasseDeriv_hasseDeriv, smul_eq_C_mul, map_mul, eval_C] at hi` |

Grep for nested derivatives, `hasseDeriv_comp`, `hasseDeriv_hasseDeriv` and `hasseCoeff_mul_hasseCoeff` in both libraries found no rederivation. `Roth/MainLemma.lean` estimates the nested value directly.

**NOT-COMPOSABLE**. Neither univariate composition theorem handles arbitrary variables. `MvPolynomial.coeff_smul` and `Nat.choose_mul` still require the multivariate shifted coefficient law and a proof combining products across supports.

## Verdict · YES-add-as-is

The Phase 3 iteration law holds in the Phase 4 semiring setting. Phases 5–6 identify the missing multivariate analogue. It combines directly with `MvPolynomial.smul_eq_C_mul` and evaluation in `Roth/Index.lean` 103 and yields the disjoint and partial derivative specializations. The companion scratch module `H18.lean` verified the same statement with the generalized product lemma specialized at `f + d + e`.

Proposed PR **feat(Algebra/MvPolynomial): compose multivariate Hasse derivatives** in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`. Group with `coeff_hasseDeriv` and `hasseCoeff_mul_hasseCoeff`.

- [ ] Run `$mathlib-quality-for-codex:generalise MvPolynomial.hasseDeriv_hasseDeriv`.
- [ ] Run `$mathlib-quality-for-codex:cleanup` on the file and theorem.
- [ ] Select a reviewer from recent directory commits.
