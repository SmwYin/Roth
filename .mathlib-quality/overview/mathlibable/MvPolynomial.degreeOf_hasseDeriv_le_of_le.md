# `MvPolynomial.degreeOf_hasseDeriv_le_of_le`

[Inventory H25](../../../PROJECT_OVERVIEW.md#h25) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:252](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L252) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The multivariate Hasse derivative is defined on monomials and extended linearly. Translation recovers its coefficients.

## Statement · Phase 1

Every upper bound on a polynomial’s degree in one variable remains an upper bound after any Hasse derivative. The coefficients form a commutative semiring and the original degree in `j` is at most the given natural number.

```lean
∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] {j : σ} {d : σ →₀ ℕ} {P : MvPolynomial σ R} {n : ℕ}, MvPolynomial.degreeOf j P ≤ n → MvPolynomial.degreeOf j ((MvPolynomial.hasseDeriv d) P) ≤ n
```

Composes `degreeOf_hasseDeriv_le` with `Nat.sub_le` and the given bound.

## Preliminary checks · Phase 2

1 body line. The one-line definition test does not apply.

**SMALL** · A one-line corollary with a repeated application pattern.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"Hasse derivatives" "individual degree" "at most" polynomial multivariate` | [ECCC 2022/063, p. 13](https://eccc.weizmann.ac.il/report/2022/063/download/#page=13) treats Hasse derivatives of polynomials of bounded individual degree. |
| General | `"Hasse derivatives" "degree" preserve space of polynomials bounded degree` | [ECCC 2021/172, Lemma 2.12](https://eccc.weizmann.ac.il/report/2021/172/download/#page=16) gives the monomial rule. The next lemma addresses total degree. |
| Aliases | `"Hasse derivative" "does not increase" degree polynomial` | Casas-Alvero root results do not establish this coordinate bound. |
| nLab | `site:ncatlab.org "Hasse derivative" "individual degree" bounded polynomial` | No results. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) "Hasse derivative" "individual degree" bounded polynomial` | No results. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 "Hasse derivative" "individual degree" bounded polynomial` | No direct hits. Supplementary [2025 Definition 2.1](https://arxiv.org/pdf/2505.14472#page=3) gives the expansion by translation. |
| Local | `clean.tex` | `individual degrees`, `Hasse` at 122–135 and 435 show the monomial rule and the unchanged bounds needed for determinant entries. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | No categorical or scheme-theoretic input. |

Every surviving monomial has each exponent bounded by the corresponding original exponent. Thus every given coordinate bound survives, also over semirings.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ` | Arbitrary variable type. |
| `R`, `[CommSemiring R]` | Required by the polynomial operators. |
| `j`, `d` | Coordinate and arbitrary order inferred from the goal. |
| `P` | Input polynomial. |
| `n`, `h` | Prescribed cap and evidence. Order zero returns the original inequality, so the premise is necessary uniformly. |

**MAXIMALLY GENERAL** for passing along an existing bound. No weakening identified.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Standard instance. |
| 2 Filters | No limits. |
| 3 Universal property | No universal mapping problem. |
| 4 Substructures | Pointwise bounds allow variable-dependent caps. |
| 5 Scalars | Already semiring-valued. |
| 6 Categories | No categorical data. |
| 7 Index | No finite index assumption. |
| 8 Witness | Zero bare operator occurrences, one use of `degreeOf_hasseDeriv_le`. The abstract statement `a ≤ b - c → b ≤ n → a ≤ n` already follows by transitivity. |
| 9 Guard | Dropping the premise fails on `X j` over ℕ with zero order and cap zero. |

No beneficial modernization.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Chain the sharp coordinate bound with natural subtraction and the hypothesis. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | `Nat.sub_le` supplies the intermediate inequality. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `a Hasse derivative of a multivariate polynomial preserves any given upper bound on degree in a fixed variable` | `Polynomial.natDegree_hasseDeriv_le`, `Polynomial.natDegree_hasseDeriv`, `Polynomial.hasseDeriv_eq_zero_of_lt_natDegree`, `Polynomial.hasseDeriv` |
| Lean Finder v4.28 | `derivation leaves the space of polynomials of bounded degree invariant` | `Polynomial.derivativeFinsupp`, `Polynomial.derivative'`, `Polynomial.derivativeFinsupp_derivative`, `Differential.mapCoeffs` |
| Loogle | `Polynomial.hasseDeriv, Polynomial.natDegree, _ ≤ _ → _ ≤ _` | No result |
| LeanSearch | `a Hasse derivative of a multivariate polynomial preserves any given upper bound on degree in a fixed variable` | `Polynomial.natDegree_hasseDeriv_le`, `Polynomial.hasseDeriv`, `MvPolynomial.pderiv`, `Polynomial.hasseDeriv_apply` |
| LeanSearch | `derivation leaves the space of polynomials of bounded degree invariant` | `Polynomial.degree_derivative_le`, `Polynomial.derivativeFinsupp`, `Polynomial.degree_derivative_lt`, `Polynomial.mkDerivation` |
| Local source (symbol index unavailable) | `degreeOf_hasseDeriv_le_of_le` | No result |
| Pinned tree `rg` | `degreeOf_hasseDeriv\|natDegree_hasseDeriv\|degreeOf_pderiv\|(?:theorem\|lemma) (?:degreeOf_\w+_le_of_le\|degreeOf_le_iff\|natDegree_derivative_le_of_le)\b` | `Algebra/Polynomial/HasseDeriv.lean:179` is univariate. `Algebra/MvPolynomial/Degrees.lean:235` gives a support criterion. |



Broader Loogle `Polynomial.hasseDeriv, Polynomial.natDegree, _ ≤ _` found `Polynomial.natDegree_hasseDeriv_le`. The query `MvPolynomial.degreeOf, MvPolynomial.pderiv, _ ≤ _ → _ ≤ _` returned nothing.

**SHIP-AS-STATED** · Normal form and syntax OK. The unchanged right side enables repeated application. The implicit parameters leave only `h` explicit. Compare `Polynomial.natDegree_neg_le_of_le` at `Algebra/Polynomial/Degree/Defs.lean:287`. All arguments contribute.

## Call sites · Phase 6

No same-file callers.

5 references across 2 other files, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/CoeffNorm.lean:257](../../../Roth/CoeffNorm.lean#L257) | `Roth.degreeOf_det_hasseDeriv_le` · `degreeOf_det_le _ j fun _ _ ↦ degreeOf_hasseDeriv_le_of_le (hP j)` |
| [Roth/MainLemma.lean:440](../../../Roth/MainLemma.lean#L440) | `Roth.abs_eval_iterated_hasseDeriv_lt_aux` · `have hdQ : ∀ j, degreeOf j (hasseDeriv k P) ≤ r j := fun j ↦ degreeOf_hasseDeriv_le_of_le (hP j)` |
| [Roth/MainLemma.lean:442](../../../Roth/MainLemma.lean#L442) | `Roth.abs_eval_iterated_hasseDeriv_lt_aux` · `(fun j ↦ degreeOf_hasseDeriv_le_of_le (hdQ j))` |
| [Roth/MainLemma.lean:467](../../../Roth/MainLemma.lean#L467) | `Roth.exists_hasseDeriv_index_eval_bound_aux` · `fun j ↦ degreeOf_hasseDeriv_le_of_le (hd j), ?_, hQev, fun i ↦ ?_⟩` |
| [Roth/MainLemma.lean:479](../../../Roth/MainLemma.lean#L479) | `Roth.abs_coeff_diag_hasseDeriv_modByMonic_le_aux` · `have hdP : ∀ k, degreeOf k (hasseDeriv j P) ≤ r k := fun k ↦ degreeOf_hasseDeriv_le_of_le (hd k)` |

Grep for `degreeOf` with `hasseDeriv` and the sharp bound in both libraries found no independent rederivation.

**NOT-COMPOSABLE** from current mathlib. `Polynomial.natDegree_hasseDeriv_le` followed by `Nat.sub_le` only covers one variable. `MvPolynomial.degreeOf_le_iff` still needs control of derivative support. With the proposed H24, the checked source at line 254 proves exactly H25 by
```lean
(degreeOf_hasseDeriv_le j d P).trans ((Nat.sub_le _ _).trans h)
```
The inner transitivity step is needed to reach the supplied cap.

## Verdict · YES-add-as-is

The standard Phase 3 consequence holds at full Phase 4 generality. Phase 5 supplies an analogous bound-passing idiom. The five Phase 6 uses justify a named corollary in the same PR as the sharp estimate. At `MainLemma.lean:440,442` two successive differentiations preserve the same cap, avoiding a repeated subtraction argument.

Proposed PR **feat(Algebra/MvPolynomial): preserve individual degree bounds under Hasse derivatives** in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`. Group with `degreeOf_hasseDeriv_le` and `coeff_hasseDeriv`.

- [ ] Run `$mathlib-quality-for-codex:generalise MvPolynomial.degreeOf_hasseDeriv_le_of_le`.
- [ ] Run `$mathlib-quality-for-codex:cleanup` on the file and theorem.
- [ ] Select a reviewer from recent directory commits.
