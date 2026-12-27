# `MvPolynomial.pderiv_hasseDeriv`

[Inventory H22](../../../PROJECT_OVERVIEW.md#h22) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:228](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L228) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The multivariate Hasse derivative is defined on monomials and extended linearly. Translation recovers its coefficients.

## Statement · Phase 1

Taking a partial derivative after a Hasse derivative raises the order in that variable by one and scales the result by the new order there. A variable and a finitely supported order are chosen over a commutative coefficient semiring.

```lean
∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (j : σ) (d : σ →₀ ℕ) (P : MvPolynomial σ R), (MvPolynomial.pderiv j) ((MvPolynomial.hasseDeriv d) P) = ↑(d j + 1) • (MvPolynomial.hasseDeriv (d + Finsupp.single j 1)) P
```

Rewrites the partial derivative by `hasseDeriv_single_one`, applies `hasseDeriv_hasseDeriv`, and evaluates the single-coordinate factor with `hasseCoeff_single_left`.

## Preliminary checks · Phase 2

2 body lines. The one-line definition test does not apply.

**BIG** · Main result in the module overview at line 31.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"Hasse derivatives" "partial derivative" higher order composition binomial multi-index` | [ECCC 2021/172](https://eccc.weizmann.ac.il/report/2021/172/download/#page=16) defines Hasse operators by translation over fields. |
| General | `"iterative higher derivation" "multi-index" binomial coefficients Hasse Schmidt` | [Remark 2.5](https://arxiv.org/pdf/1611.01940#page=5) gives the multi-index composition law for iterative higher derivations. |
| Aliases | `"Hasse derivative" "ordinary derivative" derivative of Hasse derivative factorial` | [Conrad, p. 3](https://kconrad.math.uconn.edu/ross2003/analogy5.pdf#page=3) identifies ordinary differentiation at order one in a single variable. |
| nLab | `site:ncatlab.org "Hasse derivatives" "partial derivatives" multivariate composition` | No results. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) "Hasse derivatives" "partial derivatives" multivariate composition` | A [chain rule question](https://math.stackexchange.com/questions/4527839/the-chain-rule-in-multivariate-partial-hasse-derivatives) concerns substitution. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 "Hasse derivatives" "partial derivatives" multivariate composition` | The [regular sequence hit](https://arxiv.org/pdf/1801.09852#page=15) is incidental. Supplementary [2025 discussion after Definition 2.1](https://arxiv.org/pdf/2505.14472#page=3) covers first partials over arbitrary fields. |
| Local | `clean.tex` | `Hasse`, `partial`, `d_j+1` locate the exact recurrence at lines 302–306. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | No categorical or scheme-theoretic structure enters this computation. |

Specializing the outer order in Remark 2.5 to the unit vector at `j` leaves a single factor `choose (d j + 1) 1`. The polynomial proof works without additive inverses.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ` | Arbitrary type of variables and domain of the order. |
| `R`, `[CommSemiring R]` | Coefficients and scalar action at the bound required by `pderiv`. |
| `j` | Determines the increment and multiplier. |
| `d` | Unrestricted finitely supported inner order. |
| `P` | Input for pointwise rewriting. |

**MAXIMALLY GENERAL** for these operators. No weakening identified.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Inferred coefficient structure. |
| 2 Filters | No asymptotic statement. |
| 3 Universal property | Derivation extensionality would require a Leibniz rule for the composite. |
| 4 Substructures | No closure assumptions. |
| 5 Scalars | Commutative semiring suffices. |
| 6 Categories | Fixed endomorphisms. |
| 7 Index | Finite support allows infinite variable types. |
| 8 Witness | Zero standalone occurrences of `pderiv` or `hasseDeriv` in the proof. Two named identities supply the structure an abstract operator family would need to assume. |
| 9 Guard | No guard. At `d = single j 1` on `X j ^ 2` over ℕ the left side is 2 and the unscaled second Hasse derivative is 1. The multiplier may vanish in positive characteristic. |

No further modernization indicated.

| Strategy | Assessment |
|---|---|
| Topology | No neighborhoods. |
| Algebra | Rewrite the partial as order one and compose. |
| Analysis | No limits. |
| Categories | No functoriality required. |
| Helpers | Proposed `hasseCoeff_single_left` computes the scalar via `simp`. |

**MATHLIB-IDIOMATIC**. Definition risks N/A.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `partial derivative of a multivariate Hasse derivative increments the chosen coordinate and multiplies by the new order` | `LaurentSeries.hasseDeriv_single_add`, `LaurentSeries.hasseDeriv_comp`, `LaurentSeries.hasseDeriv_single`, `Polynomial.hasseDeriv_comp` |
| Lean Finder v4.28 | `composition of Hasse derivatives where the outer derivative has order one` | `Polynomial.hasseDeriv_comp`, `LaurentSeries.hasseDeriv_comp`, `Polynomial.hasseDeriv_one'`, `LaurentSeries.hasseDeriv_comp_coeff` |
| Loogle | `Polynomial.derivative, Polynomial.hasseDeriv, _ = _ • _` | No result |
| LeanSearch | `partial derivative of a multivariate Hasse derivative increments the chosen coordinate and multiplies by the new order` | `MvPolynomial.pderiv`, `MvPolynomial.pderiv_monomial`, `MvPolynomial.pderiv_pow`, `Polynomial.Bivariate.pderiv_one_equivMvPolynomial` |
| LeanSearch | `composition of Hasse derivatives where the outer derivative has order one` | `SchwartzMap.iteratedPDeriv_one`, `LaurentSeries.hasseDeriv`, `HasDerivAt.comp`, `HasDerivAt.scomp` |
| Local source (symbol index unavailable) | `derivative_hasseDeriv` | No result |
| Pinned tree `rg` | `pderiv_hasseDeriv\|derivative_hasseDeriv\|(?:lemma\|theorem) (?:hasseDeriv_one\|hasseDeriv_comp\|coeff_pderiv\|factorial_smul_hasseDeriv)\b` | `Algebra/Polynomial/HasseDeriv.lean:100,154` for one variable and `Algebra/MvPolynomial/PDeriv.lean:121` for ordinary partials. No mixed rule. |



Broader Loogle `Polynomial.hasseDeriv, LinearMap.comp, _ = _ • _` returns `Polynomial.hasseDeriv_comp`. Pinned grep for the reverse order `hasseDeriv.*pderiv` is empty.

**SHIP-AS-STATED** · Normal form and syntax OK. A nested application reduces to one Hasse derivative, with the scalar cast in `R` ready for `smul_smul`. Pointwise syntax matches the induction step at line 240. No superfluous arguments.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.factorial_smul_hasseDeriv_single`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| None | Neither explicit references nor elaborated caller edges |

Grep in `Roth/` and `ForMathlib/` for mixed applications and orders ending in `+ Finsupp.single` found only unrelated summed orders elsewhere.

**NOT-COMPOSABLE**. Combining `Polynomial.hasseDeriv_one` and `Polynomial.hasseDeriv_comp` handles a single variable. Starting with `MvPolynomial.coeff_pderiv` still needs the multivariate Hasse coefficient formula and a binomial identity. Both routes lack the new operator in mathlib.

## Verdict · YES-add-as-is

The standard recurrence in Phase 3 has the full semiring generality of Phase 4. It fills the Phase 5 gap between partial and Hasse derivatives and directly supplies the successor step for the Phase 6 factorial identity.

Proposed PR **feat(Algebra/MvPolynomial): differentiate multivariate Hasse derivatives** in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`. Group with `hasseDeriv_single_one`, `hasseDeriv_hasseDeriv` and `factorial_smul_hasseDeriv_single`.

- [ ] Run `$mathlib-quality-for-codex:generalise MvPolynomial.pderiv_hasseDeriv`.
- [ ] Run `$mathlib-quality-for-codex:cleanup` on the file and theorem.
- [ ] Select a reviewer from recent directory commits.
