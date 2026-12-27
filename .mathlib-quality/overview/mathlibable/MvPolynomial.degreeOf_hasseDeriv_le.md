# `MvPolynomial.degreeOf_hasseDeriv_le`

[Inventory H24](../../../PROJECT_OVERVIEW.md#h24) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:244](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L244) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The multivariate Hasse derivative is defined on monomials and extended linearly. Translation recovers its coefficients.

## Statement · Phase 1

The degree in variable `j` after differentiation is bounded by the original degree minus `d j`, with subtraction truncated at zero. The polynomial is over a commutative semiring and the variable and order are arbitrary.

```lean
∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (j : σ) (d : σ →₀ ℕ) (P : MvPolynomial σ R), MvPolynomial.degreeOf j ((MvPolynomial.hasseDeriv d) P) ≤ MvPolynomial.degreeOf j P - d j
```

A surviving exponent `m` gives a nonzero original coefficient at `m + d` by `coeff_hasseDeriv`. Applies `monomial_le_degreeOf` there and subtracts the order.

## Preliminary checks · Phase 2

4 body lines. The one-line definition test does not apply.

**SMALL** · Degree estimate supporting a weaker preservation lemma.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"Hasse derivative" "individual degree" multivariate degree in each variable decreases` | The [individual degree hit, Lemma 5.3](https://eprint.iacr.org/2024/765.pdf#page=15) restricts orders in a chain rule. |
| General | `"Hasse derivative" "degree at most" multivariate polynomial order reduces degree` | [ECCC 2026/032, p. 22](https://eccc.weizmann.ac.il/report/2026/032/download/#page=22) counts conditions by total order. |
| Aliases | `"Hasse partial derivatives" polynomial degrees multi-index bound` | [ECCC 2021/172, p. 16](https://eccc.weizmann.ac.il/report/2021/172/download/#page=16) uses coefficient extraction after translation. |
| nLab | `site:ncatlab.org "Hasse derivatives" multivariate polynomial "degree at most" order` | No results. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) "Hasse derivatives" multivariate polynomial "degree at most" order` | Tag pages and unrelated discussions. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 "Hasse derivatives" multivariate polynomial "degree at most" order` | A regular sequence hit is incidental. Supplementary [2025 Definition 2.1](https://arxiv.org/pdf/2505.14472#page=3) gives the multivariate expansion over a field. |
| Local | `clean.tex` | `Hasse`, `degree` at lines 122–135 and 455–461 give the monomial formula and coordinate bounds. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Degree of a polynomial requires no schemes or categorical structure. |

By the translation formula, selecting order `d` leaves exponent `k j - d j` in a surviving term from `k`. The bound follows over semirings, without any assumption that the scalar survives.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ` | Variable type, possibly infinite. |
| `R`, `[CommSemiring R]` | Coefficients at the bound of the multivariate polynomial API. |
| `j` | Selects both the degree and the decrement. |
| `d` | Any finitely supported order, including mixed orders. |
| `P` | Input whose support bounds the output. |

**MAXIMALLY GENERAL** for coordinate degree. No weakening identified.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Standard coefficient instance. |
| 2 Filters | Finite polynomial support. |
| 3 Universal property | Coefficient support controls the degree. |
| 4 Substructures | No closure hypotheses. |
| 5 Scalars | Zero divisors allowed. |
| 6 Categories | No functorial data. |
| 7 Index | No finiteness or decidability instance. |
| 8 Witness | Zero bare `hasseDeriv` occurrences after one `coeff_hasseDeriv` rewrite. Abstractly, `m ∈ Q.support → m + d ∈ P.support` for all `m` implies the bound for `Q`. The operator-specific step proves precisely that premise. |
| 9 Guard | Retain the inequality. For `P = X² + Y`, differentiating in `Y` leaves degree 0 in `X` against bound 2, even over ℚ. |

A support helper could factor the proof. The concrete theorem remains the direct rewrite for Hasse derivatives.

| Strategy | Assessment |
|---|---|
| Topology | No convergence. |
| Algebra | Support inclusion and natural subtraction. |
| Analysis | No limits. |
| Categories | No transport. |
| Helpers | `degreeOf_le_iff` and `monomial_le_degreeOf` fit the shifted support argument. |

**MATHLIB-IDIOMATIC**. Definition risks N/A.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `degree in one variable of a multivariate Hasse derivative is bounded by degree in that variable minus its order` | `Polynomial.natDegree_hasseDeriv_le`, `Polynomial.natDegree_hasseDeriv`, `ChevalleyThm.MvPolynomialC.degBound_le_degBound`, `Polynomial.hasseDeriv_eq_zero_of_lt_natDegree` |
| Lean Finder v4.28 | `polynomial degree decreases by at least the order of a higher derivative` | `Polynomial.natDegree_iterate_derivative`, `Polynomial.natDegree_hasseDeriv_le`, `Polynomial.natDegree_hasseDeriv`, `Polynomial.aeval_iterate_derivative_of_ge` |
| Loogle | `Polynomial.hasseDeriv, Polynomial.natDegree, _ ≤ _` | `Polynomial.natDegree_hasseDeriv_le` |
| LeanSearch | `degree in one variable of a multivariate Hasse derivative is bounded by degree in that variable minus its order` | `Polynomial.natDegree_hasseDeriv_le`, `MvPolynomial.degreeOf`, `MvPolynomial.degreeOf_mul_X_self`, `MvPolynomial.IsHomogeneous.pderiv` |
| LeanSearch | `polynomial degree decreases by at least the order of a higher derivative` | `Polynomial.degree_derivative_le`, `Polynomial.degree_derivative_lt`, `Polynomial.natDegree_hasseDeriv_le`, `Polynomial.aeval_iterate_derivative_of_ge` |
| Local source (symbol index unavailable) | `degreeOf_hasseDeriv` | No result |
| Pinned tree `rg` | `(?:[Dd]egree(?:Of)?\|degreeOf).*hasseDeriv\|hasseDeriv.*[Dd]egree\|degreeOf_pderiv\|pderiv.*degreeOf\|(?:theorem\|lemma) (?:degreeOf_le_iff\|monomial_le_degreeOf)\b` | `Algebra/Polynomial/HasseDeriv.lean:179,198` gives the univariate bound and torsion-free equality. `Algebra/MvPolynomial/Degrees.lean:235,268` supplies support criteria. |



Loogle `MvPolynomial.degreeOf, MvPolynomial.pderiv, _ ≤ _` returned no result.

**SHIP-AS-STATED** · Normal form and syntax OK. The right side matches univariate truncated subtraction. If the order exceeds the degree, the output has empty support and degree zero. Adding the order on the left would invalidate this case. All arguments contribute.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.degreeOf_hasseDeriv_le_of_le`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| None | Neither explicit references nor elaborated caller edges |

Grep for `degreeOf` with `hasseDeriv` in both libraries found no independent proof. The weaker corollary feeds `Roth/CoeffNorm.lean:257` and `Roth/MainLemma.lean:440,442,467,479`.

**NOT-COMPOSABLE**. The univariate degree theorem lacks arbitrary mixed orders. Applying both multivariate support criteria still needs the proposed `coeff_hasseDeriv` to recover the shifted input exponent.

## Verdict · YES-add-as-is

The Phase 3 monomial argument gives the full Phase 4 semiring bound, sharp for powers of one variable over ℕ. It fills the Phase 5 multivariate gap and supports the Phase 6 degree estimates.

Proposed PR **feat(Algebra/MvPolynomial): bound degrees of Hasse derivatives** in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`, with `coeff_hasseDeriv` and `hasseDeriv_eq_zero_of_degreeOf_lt`.

- [ ] Run `$mathlib-quality-for-codex:generalise MvPolynomial.degreeOf_hasseDeriv_le`.
- [ ] Run `$mathlib-quality-for-codex:cleanup` on theorem and file.
- [ ] Select a reviewer from recent directory commits.
