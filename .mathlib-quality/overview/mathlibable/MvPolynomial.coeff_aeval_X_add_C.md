# `MvPolynomial.coeff_aeval_X_add_C`

[Inventory H27](../../../PROJECT_OVERVIEW.md#h27) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Generic point](../evidence/ForMathlib/Checks.lean#L244-L251)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:265](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L265) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The multivariate Hasse derivative is defined on monomials and extended linearly. Translation recovers its coefficients.

## Statement · Phase 1

The coefficient at order `d` after translation by an algebra-valued point equals the Hasse derivative evaluated at that point. The base is a commutative semiring. Each translation coordinate belongs to a commutative semiring algebra over the base.

```lean
∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] {S : Type u_3} [CommSemiring S] [Algebra R S] (α : σ → S) (d : σ →₀ ℕ) (P : MvPolynomial σ R), ((MvPolynomial.aeval fun i ↦ MvPolynomial.X i + MvPolynomial.C (α i)) P).coeff d = (MvPolynomial.aeval α) ((MvPolynomial.hasseDeriv d) P)
```

Uses `MvPolynomial.induction_on` with variable order. Constants follow from `hasseDeriv_zero` and `hasseDeriv_C`, addition preserves the identity, and multiplication by a variable matches `coeff_mul_X'` with `hasseDeriv_mul_X`.

## Preliminary checks · Phase 2

11 body lines. The one-line definition test does not apply.

**BIG** · Listed as a main result at line 34.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"Hasse derivative" "coefficient" "Taylor" multivariate polynomial translation evaluation` | [Cslib Frontier](https://www.cslib.io/cslib-frontier/CslibFrontier/Foundations/Combinatorics/Kakeya/MultiplicityMethod.html) has a separate semiring formalization, `coeff_shift_eq_eval_mvHasseDeriv`, for base-valued points. |
| General | `"Hasse derivatives" "commutative ring" "multivariate" Taylor expansion polynomial coefficients` | [FOCS 2022, §B](https://ieee-focs.org/FOCS-2022-Papers/pdfs/FOCS2022-4Bu7jGV9xIcveUWYj3oWoi/551900a221/551900a221.pdf#page=8) defines Hasse derivatives by the generic translation coefficient over commutative rings. |
| Aliases | `"Hasse-Schmidt" higher derivation polynomial translation Taylor coefficients expansion` | [Hasse–Schmidt higher derivations](https://www.i-repository.net/contents/osakacu/sugaku/111F0000002-02302-19.pdf#page=4) concerns more general operators. |
| nLab | `site:ncatlab.org "Hasse derivatives" Taylor expansion multivariate polynomials coefficients` | No results. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) "Hasse derivatives" Taylor expansion multivariate polynomials coefficients` | [Formal series discussion](https://mathoverflow.net/questions/516698/algebraic-formal-power-series/516706) concerns a different application. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 "Hasse derivatives" Taylor expansion multivariate polynomials coefficients` | Filtered hits were older. [Duals of multiplicity codes, Definition 2.1 (2025)](https://arxiv.org/pdf/2505.14472#page=3) gives the generic expansion over fields. |
| Stacks | `site:stacks.math.columbia.edu "Hasse derivatives" Taylor expansion multivariate polynomials coefficients` | No results. |
| Local | `clean.tex` | `Taylor` at 501–506 gives the real expansion at a point. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab | N/A | The identity uses ordinary polynomial algebra without higher categorical machinery. |

The generic coefficient and evaluation formulas agree by specialization. The algebra-valued form permits a change of coefficients and needs no factorial inverses.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ` | Arbitrary variable type, extending finite lists. |
| `R`, `[CommSemiring R]` | Input coefficients and Hasse operator. |
| `S`, `[CommSemiring S]` | Coordinates and translated polynomial coefficients. |
| `[Algebra R S]` | Supplies the coefficient map for both evaluations. |
| `α` | Arbitrary center, including indeterminates. |
| `d`, `P` | Chosen coefficient and input. |

**MAXIMALLY GENERAL** for `aeval`. An explicit `R →+* S` could induce this algebra structure. No weakening identified.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Standard instances. |
| 2 Filters | Finite expansion. |
| 3 Universal property | `aeval` already packages substitution. |
| 4 Substructures | No closure predicates. |
| 5 Scalars | Both coefficient types are commutative semirings. |
| 6 Categories | No categorical structure needed. |
| 7 Index | No finiteness restriction. |
| 8 Witness | Zero bare `hasseDeriv` occurrences, two lines invoking `hasseDeriv_C` and `hasseDeriv_mul_X`. Abstracting the operator would assume its defining recursion. |
| 9 Guard | Restricting `α` to base values would lose polynomial-valued centers and the generic point. |

No beneficial modernization.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Polynomial induction generalizing the order matches translation on constants, sums and variable multiplication. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | `coeff_mul_X'` pairs with proposed `hasseDeriv_mul_X`. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `coefficient after translation of a multivariate polynomial by an algebra valued point equals the Hasse derivative evaluated at that point` | `Polynomial.taylor_coeff`, `Polynomial.hasseDeriv_coeff`, `Polynomial.hasseDeriv_apply`, `Polynomial.hasseDeriv` |
| Lean Finder v4.28 | `the Taylor coefficient of a polynomial at a point is the evaluation of its higher derivative` | `Polynomial.taylor_coeff_one`, `Polynomial.taylor_coeff`, `taylorCoeffWithin`, `taylorWithin` |
| Loogle | `Polynomial.taylor, Polynomial.hasseDeriv, Polynomial.coeff, _ = _` | Unavailable. See search notes. |
| LeanSearch | `coefficient after translation of a multivariate polynomial by an algebra valued point equals the Hasse derivative evaluated at that point` | `Polynomial.taylor_coeff`, `Polynomial.hasDerivAt`, `Polynomial.deriv_aeval`, `Polynomial.hasseDeriv` |
| LeanSearch | `the Taylor coefficient of a polynomial at a point is the evaluation of its higher derivative` | `Polynomial.taylor_coeff`, `Polynomial.taylor_coeff_one`, `taylorCoeffWithin`, `Polynomial.deriv_aeval` |
| Local source (symbol index unavailable) | `coeff_aeval_X_add_C` | No result |
| Pinned tree `rg` | `coeff_aeval_X_add_C\|coeff_taylor\b\|taylor_coeff\b\|coeff_aeval\b\|aeval_X_left_apply\|aeval.*hasseDeriv\|hasseDeriv.*aeval\|taylor.*hasseDeriv` | `Algebra/Polynomial/Taylor.lean:68` gives the univariate formula. `Algebra/MvPolynomial/Eval.lean:604` simplifies evaluation at X. |



Loogle rejected `Polynomial.coeff` as unknown. Retry `Polynomial.taylor, Polynomial.hasseDeriv, _ = _` found `Polynomial.taylor_coeff`. `MvPolynomial.aeval, MvPolynomial.X, MvPolynomial.C, _ = _` found substitution lemmas including `aeval_sumElim`. Pinned grep for `MvPolynomial.shift`, `MvPolynomial.taylor` and `mvHasseDeriv` returned nothing.

**SHIP-AS-STATED** · Normal form and syntax OK. Coefficient extraction simplifies to evaluation in `S`. Writing the substitution explicitly allows `rw` at arbitrary algebra-valued centers. All parameters contribute.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.hasseDeriv_mul`.

2 references across 2 other files, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [ForMathlib/Algebra/MvPolynomial/Taylor.lean:53](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L53) | `MvPolynomial.coeff_taylor` · `rw [taylor_apply, coeff_aeval_X_add_C, aeval_eq_eval]` |
| [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:209](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L209) | `MvPolynomial.exists_hasseDeriv_aeval_eq_sum` · `have hQ (d : σ →₀ ℕ) : Q.coeff d = aeval γ (hasseDeriv d P) := coeff_aeval_X_add_C γ d P` |

Grep for translated `aeval` and coefficients in both libraries found no independent proof. The same-file application at 285–286 takes `S = MvPolynomial σ R` and `α = X`. The [compiled examples](../evidence/ForMathlib/Checks.lean#L244) verify both
```lean
(aeval (fun i ↦ X i + C (X i : MvPolynomial σ R)) P).coeff d = hasseDeriv d P
(taylor (X : σ → MvPolynomial σ R) (map C P)).coeff d = hasseDeriv d P
```
The first follows by `aeval_X_left_apply`, the second by unfolding translation and using `eval₂_map`.

**NOT-COMPOSABLE**. `Polynomial.taylor_coeff` cannot express mixed orders. `MvPolynomial.aeval_monomial` expands each translated monomial but still requires multivariate coefficient extraction and the Hasse operator.

## Verdict · YES-add-as-is

Phase 3 confirms both standard readings. The Phase 4 algebra generality fills the Phase 5 gap. In Phase 6 the generic specialization combines with `map_mul` and `MvPolynomial.coeff_mul` for Leibniz, while the Wronskian proof takes polynomial-valued centers.

Proposed PR **feat(Algebra/MvPolynomial): identify multivariate Taylor coefficients with Hasse derivatives** in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`. Group with `hasseDeriv_mul_X`, the generic-point specialization and `hasseDeriv_mul`.

- [ ] Run `$mathlib-quality-for-codex:generalise MvPolynomial.coeff_aeval_X_add_C`.
- [ ] Run `$mathlib-quality-for-codex:cleanup` on the file and theorem.
- [ ] Select a reviewer from recent directory commits.
