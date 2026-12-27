# `MvPolynomial.coeff_taylor_X_map_C`

[Inventory T08](../../../PROJECT_OVERVIEW.md#t08) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Generic point](../evidence/ForMathlib/Checks.lean#L244-L251)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/Taylor.lean:60](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L60) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Translation is an algebra map on multivariate polynomials. Hasse derivatives compute its coefficients.

## Statement · Phase 1

The coefficient of Yᵈ in P(X + Y), viewed as a polynomial in Y with coefficients in the X-polynomials, is the full Hasse derivative of P of order d. An arbitrary set of variables and a commutative semiring of coefficients.

```lean
∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (d : σ →₀ ℕ) (P : MvPolynomial σ R), ((MvPolynomial.taylor MvPolynomial.X) ((MvPolynomial.map MvPolynomial.C) P)).coeff d = (MvPolynomial.hasseDeriv d) P
```

Use `coeff_taylor` at the generic point X, move the derivative past coefficient extension with `hasseDeriv_map`, and evaluate the embedded polynomial by `eval₂_eta`.

## Preliminary checks · Phase 2

1 body line. The one-line definition test does not apply.

**SMALL** · A generic-point specialization of the coefficient identity.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"Hasse derivatives" "generic point" coefficients shifted polynomial multivariate` | [Sinhababu, p. 27](https://www.cse.iitk.ac.in/users/nitin/theses/sinhababu-2019.pdf#page=27) explicitly identifies shifted coefficients at a generic point as Hasse derivatives. |
| General | `"Hasse derivative" multivariate "coefficient" polynomial f(x+z) commutative ring expansion` | [Salame, §2.2](https://www.math.tau.ac.il/~amnon/Students/roie.salame.pdf#page=10) gives the polynomial-valued coefficient formula and product rule. |
| Aliases | `"Taylor expansion" "Hasse derivatives" polynomial coefficients indeterminates translated multivariate polynomial` | [Taylor expansion, p. 5](https://perso.ens-lyon.fr/gilles.villard/BIBLIOGRAPHIE/PDF/ieee-2015.pdf#page=5) works over commutative rings. |
| nLab | `site:ncatlab.org "Hasse derivatives" multivariate coefficient polynomial translation` | No results. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) "Hasse derivatives" multivariate coefficient polynomial translation` | [Chain rule discussion](https://math.stackexchange.com/questions/4527839/the-chain-rule-in-multivariate-partial-hasse-derivatives) addresses substitutions. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 "Hasse derivatives" multivariate coefficient polynomial translation` | The filtered results were older. [2025 Definition 2.1](https://arxiv.org/pdf/2505.14472#page=3) defines the derivative by this generic expansion. |
| Local | `clean.tex` | `Hasse`, `Taylor` give the monomial rule at 122–135 and evaluated formula at 547–548. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Formal translation uses polynomial arithmetic without schemes or categorical structures. |

The literature recovers the derivative polynomial itself by extracting a coefficient in a second family of variables. The semiring statement captures that formula without division.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ` | Labels both families of indeterminates, with no finiteness restriction. |
| `R`, `[CommSemiring R]` | Base of the iterated polynomial ring. |
| `d` | Extracted exponent and derivative order. |
| `P` | Arbitrary input polynomial. |

**MAXIMALLY GENERAL** for recovering the derivative polynomial. The arbitrary algebra-valued evaluation identity already appears as H27.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Standard instances. |
| 2 Filters | Finite expansion. |
| 3 Universal property | The generic substitution uses the free algebra generators. |
| 4 Substructures | No closure assumptions. |
| 5 Scalars | Semirings suffice. |
| 6 Categories | An algebra homomorphism realizes substitution. |
| 7 Index | Unrestricted index type. |
| 8 Witness | One `coeff_taylor` use, no bare `X` or `C` in the proof. The abstract evaluation formula is H27. |
| 9 Guard | Changing X to a point evaluates the derivative. For order zero on a variable, evaluation at zero loses the polynomial. |

No beneficial modernization of the mathematical statement.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Extend the coefficients by C and evaluate at the generic point. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | Proposed `coeff_taylor` and `hasseDeriv_map` precede `MvPolynomial.eval_map` and `MvPolynomial.eval₂_eta`. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `the coefficient of a monomial in P of X plus Y viewed as a polynomial in Y over a polynomial ring in X equals the full multivariate Hasse derivative` | `Polynomial.hasseDeriv_coeff`, `Polynomial.hasseDeriv`, `Polynomial.hasseDeriv_apply`, `Polynomial.hasseDeriv_monomial` |
| Lean Finder v4.28 | `the Taylor expansion at the generic point has Hasse derivatives as its polynomial coefficients` | `Polynomial.taylor_coeff`, `Polynomial.taylor_coeff_one`, `Polynomial.hasseDeriv_apply`, `Polynomial.hasseDeriv_coeff` |
| Loogle | `Polynomial.taylor, Polynomial.map, Polynomial.hasseDeriv, _ = _` | No result |
| LeanSearch | `the coefficient of a monomial in P of X plus Y viewed as a polynomial in Y over a polynomial ring in X equals the full multivariate Hasse derivative` | `Polynomial.taylor_coeff`, `Polynomial.hasseDeriv`, `MvPolynomial.coeff_add`, `MvPolynomial.coeff_sum` |
| LeanSearch | `the Taylor expansion at the generic point has Hasse derivatives as its polynomial coefficients` | `Polynomial.taylor_coeff`, `taylorCoeffWithin`, `Polynomial.taylor_coeff_one`, `taylorWithinEval_hasDerivAt_Ioo` |
| Local source (symbol index unavailable) | `coeff_taylor_X_map_C` | No result |
| Pinned tree `rg` | `coeff_taylor_X_map_C\|coeff_taylor_map_C\|coeff_aeval_X_add_C\|MvPolynomial\.taylor\b\|taylor_coeff\b\|(?:lemma\|theorem) (?:eval₂_eta\|eval₂_map\|aeval_X_left_apply\|hasseDeriv_map)\b` | `Algebra/MvPolynomial/Eval.lean:222,432,441,604` supplies the evaluation rules. `Algebra/Polynomial/Taylor.lean:68` is univariate. Neither generic multivariate statement occurs. |



**SHIP-AS-STATED** if retained · Normal form and syntax OK. The RHS removes the extra polynomial layer. Both arguments contribute. Choosing which left side deserves a public rewrite is the remaining design issue.

## Call sites · Phase 6

No same-file callers.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| None | Neither explicit references nor elaborated caller edges |

Grep for generic shifts and `map C` found an equivalent inline derivation at `HasseDeriv.lean:284–287` in the Leibniz proof. `Wronskian.lean:179` is univariate. The [compiled comparison](../evidence/ForMathlib/Checks.lean#L244) verifies both presentations.

| Expression whose coefficient is taken | Route to `hasseDeriv d P` |
|---|---|
| `aeval (fun i ↦ X i + C (X i : MvPolynomial σ R)) P` | H27 and `aeval_X_left_apply`, in `coeff_generic`. |
| `taylor (X : σ → MvPolynomial σ R) (map C P)` | Unfold Taylor and `aeval`, then use `eval₂_map` to reduce to the preceding expression, in `universal_shift`. |

**NOT-COMPOSABLE** from pinned mathlib. `Polynomial.taylor_coeff` and `Polynomial.hasseDeriv_map` handle one variable. `MvPolynomial.eval₂_map` and `MvPolynomial.aeval_X_left_apply` still require the proposed H27.

## Verdict · BORDERLINE-needs-human

Phases 3–4 establish the standard identity. Phase 5 lacks both forms. Phase 6 favors exposing the generic `aeval` specialization in `HasseDeriv.lean` first. Its existing caller precedes the definition of Taylor, since `Taylor.lean` imports that file. The second name would make `rw` on an explicit Taylor shift easier, with zero current callers.

1. Should the initial API expose both generic-point rewrites, or only the `aeval` form used by Leibniz?

Prefer the `aeval` form alone for the initial PR. If both spellings are wanted, keep T08 next to `coeff_taylor` and derive it from the first form as in the compiled comparison. Re-run `$mathlib-quality-for-codex:mathlibable MvPolynomial.coeff_taylor_X_map_C` after settling the public API.
