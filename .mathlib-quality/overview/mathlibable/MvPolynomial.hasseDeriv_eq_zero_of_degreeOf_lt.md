# `MvPolynomial.hasseDeriv_eq_zero_of_degreeOf_lt`

[Inventory H26](../../../PROJECT_OVERVIEW.md#h26) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Support test and existing bound](../evidence/ForMathlib/Checks.lean#L417-L434)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:257](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L257) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The multivariate Hasse derivative is defined on monomials and extended linearly. Translation recovers its coefficients.

## Statement · Phase 1

If one coordinate of the order exceeds the corresponding degree, the entire derivative vanishes. For some variable the degree of the polynomial over a commutative semiring is strictly below the order in that variable.

```lean
∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] {j : σ} {d : σ →₀ ℕ} {P : MvPolynomial σ R}, MvPolynomial.degreeOf j P < d j → (MvPolynomial.hasseDeriv d) P = 0
```

The shifted exponent in `coeff_hasseDeriv` lies outside the original support by `notMem_support_of_degreeOf_lt`. Thus every coefficient is zero.

## Preliminary checks · Phase 2

3 body lines. The one-line definition test does not apply.

**SMALL** · Vanishing criterion for one excessive coordinate.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"Hasse derivatives" "individual degree" vanish higher order polynomial multivariate` | [Lemma 5.3](https://eprint.iacr.org/2024/765.pdf#page=15) restricts orders in a chain rule by individual degree. |
| General | `"Hasse derivative" zero "degree" exceeds order polynomial monomial multi-index` | The [coefficient formula over commutative rings](https://perso.ens-lyon.fr/gilles.villard/BIBLIOGRAPHIE/PDF/ieee-2015.pdf#page=5) and [ECCC 2021/172, Lemma 2.12](https://eccc.weizmann.ac.il/report/2021/172/download/#page=16) give zero for every monomial failing multi-index domination. |
| Aliases | `"Hasse partial derivatives" "zero" monomial degree characteristic` | [ECCC 2020/179, §3.3](https://eccc.weizmann.ac.il/report/2020/179/download/#page=13) concerns vanishing at a point. |
| nLab | `site:ncatlab.org "Hasse derivatives" multivariate monomial vanish degree greater than order` | No results. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) "Hasse derivatives" multivariate monomial vanish degree greater than order` | A [finite difference question](https://math.stackexchange.com/questions/4525377/multivariate-finite-difference-chain-rule-in-gf2-polynomials/4526899) concerns a chain rule. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 "Hasse derivatives" multivariate monomial vanish degree greater than order` | The filtered hits were older preprints. In [Duals of multiplicity codes, Definition 2.1 (2025)](https://arxiv.org/pdf/2505.14472#page=3), the derivative is a translation coefficient. A monomial contributes only for orders it dominates. |
| Local | `clean.tex` | `Hasse`, `outside the degree box` locate termwise vanishing at 122–135 and its application at 1511. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Polynomial support and coefficient extraction require neither categorical nor scheme-theoretic machinery. |

The monomial rule implies vanishing when each supported exponent falls short somewhere. No common coordinate is required.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ` | Arbitrary variable type. |
| `R`, `[CommSemiring R]` | Coefficients at full polynomial generality. |
| `P`, `d` | Polynomial and mixed order compared on its support. |
| `j`, `h` | A single failing coordinate suffices. Replace both by `∀ m ∈ P.support, ¬d ≤ m`. |

**STRICTLY NARROWER THAN STANDARD** · One verified weakening. For `X + Y` over ℕ with order `(1,1)`, neither degree is exceeded, yet neither support element dominates that order. The scratch file `trials/H26.lean` compiled both statements cleanly with `lake env lean` (exit 0). LSP diagnostics rejected the external scratch path because it lacks a Lean project ancestor.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Standard semiring instance. |
| 2 Filters | Finite support. |
| 3 Universal property | Coefficient extensionality suffices. |
| 4 Substructures | Use existing polynomial support. |
| 5 Scalars | No field needed. |
| 6 Categories | No categorical structure. |
| 7 Index | Finitely supported orders already allow infinite variables. |
| 8 Witness | Zero bare operator occurrences, one `coeff_hasseDeriv` use. A support shift is enough to conclude vanishing. |
| 9 Guard | Keep the strict comparison in the corollary. At order one the derivative of X is 1, ruling out a non-strict bound. |

The support criterion generalizes the premise while retaining the same operator.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Exclude every shifted exponent `e + d` since it dominates `d`. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | `notMem_support_iff` and proposed `coeff_hasseDeriv` finish by extensionality. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `multivariate Hasse derivative vanishes if the differentiation order in some variable exceeds the degree in that variable` | `Polynomial.hasseDeriv_eq_zero_of_lt_natDegree`, `Polynomial.natDegree_hasseDeriv_le`, `Polynomial.hasseDeriv_X`, `Polynomial.natDegree_hasseDeriv` |
| Lean Finder v4.28 | `higher order Hasse derivatives of polynomials are zero beyond the degree` | `Polynomial.hasseDeriv_eq_zero_of_lt_natDegree`, `Polynomial.iterate_derivative_eq_zero`, `Polynomial.iterate_derivative_eq_zero_of_degree_lt`, `Polynomial.natDegree_hasseDeriv_le` |
| Loogle | `Polynomial.hasseDeriv, Polynomial.natDegree, _ < _ → _ = 0` | `Polynomial.hasseDeriv_eq_zero_of_lt_natDegree` |
| LeanSearch | `multivariate Hasse derivative vanishes if the differentiation order in some variable exceeds the degree in that variable` | `Polynomial.hasseDeriv_eq_zero_of_lt_natDegree`, `Polynomial.iterate_derivative_eq_zero`, `MvPolynomial.pderiv`, `Polynomial.hasseDeriv` |
| LeanSearch | `higher order Hasse derivatives of polynomials are zero beyond the degree` | `Polynomial.derivativeFinsupp`, `Polynomial.hasseDeriv_eq_zero_of_lt_natDegree`, `Polynomial.derivativeFinsupp_apply_apply`, `Polynomial.derivativeFinsupp_apply_toFun` |
| Local source (symbol index unavailable) | `hasseDeriv_eq_zero_of` | `Polynomial.hasseDeriv_eq_zero_of_lt_natDegree` |
| Pinned tree `rg` | `hasseDeriv_eq_zero_of\|hasseDeriv.*[Dd]egree\|degreeOf.*hasseDeriv\|pderiv.*degreeOf\|notMem_support_of_degreeOf_lt` | `Algebra/Polynomial/HasseDeriv.lean:89` is univariate. `Algebra/MvPolynomial/Degrees.lean:288` excludes a single exponent. |



Additional Lean Finder and LeanSearch query `a multivariate Hasse derivative vanishes if no exponent in the support of the polynomial dominates its multi-index` returned univariate and ordinary partial lemmas. Loogle `Polynomial.hasseDeriv, Polynomial.support, _ = 0` and `MvPolynomial.pderiv, MvPolynomial.support, _ = 0` returned nothing. Pinned local search and grep found no `hasseDeriv_eq_zero_of_forall_not_le`.

**REFACTOR** · Normal form and syntax OK. Keep zero on the right. The general statement removes the fixed witness, which remains useful in the corollary. No redundant arguments within either form.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.hasseDeriv_mul_of_degreeOf_eq_zero`.

2 references across 2 other files, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [ForMathlib/Algebra/MvPolynomial/Taylor.lean:87](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L87) | `MvPolynomial.degreeOf_taylor_le` · `exact mem_support_taylor.1 he (by rw [hasseDeriv_eq_zero_of_degreeOf_lt h, map_zero])` |
| [Roth/MainLemma.lean:418](../../../Roth/MainLemma.lean#L418) | `Roth.le_index_of_forall_eval_eq_zero` · `exact he <\| by rw [hasseDeriv_eq_zero_of_degreeOf_lt ((hd j).trans_lt hj), map_zero]` |

Grep for vanishing and degree comparisons in both libraries found no independent proof. Both external callers can retain the degree lemma and immediately rewrite by `map_zero`.

**NOT-COMPOSABLE**. `Polynomial.hasseDeriv_eq_zero_of_lt_natDegree` lacks mixed orders. `MvPolynomial.notMem_support_of_degreeOf_lt` and `MvPolynomial.notMem_support_iff` need the missing Hasse coefficient formula. Even proposed H24 would only give degree zero, allowing nonzero constants.

## Verdict · YES-but-generalise-first

**LITERATURE-WEAKENING · CHEAP**. The Phase 3 monomial rule yields the verified Phase 4 support criterion. Phase 5 lacks both forms, and Phase 6 justifies keeping the specialized rewrite. In `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`, after `coeff_hasseDeriv`, use

```lean
variable {σ R : Type*} [CommSemiring R] {d : σ →₀ ℕ} {P : MvPolynomial σ R}

theorem hasseDeriv_eq_zero_of_forall_not_le (h : ∀ m ∈ P.support, ¬d ≤ m) :
    hasseDeriv d P = 0 := by
  ext e
  have he : e + d ∉ P.support := fun hm ↦ h _ hm le_add_self
  simp [coeff_hasseDeriv, notMem_support_iff.1 he]

theorem hasseDeriv_eq_zero_of_degreeOf_lt {j : σ} (h : degreeOf j P < d j) :
    hasseDeriv d P = 0 :=
  hasseDeriv_eq_zero_of_forall_not_le fun _ hm hdm ↦
    notMem_support_of_degreeOf_lt j (h.trans_le (hdm j)) hm
```

Run `$mathlib-quality-for-codex:generalise MvPolynomial.hasseDeriv_eq_zero_of_degreeOf_lt` before proposing both lemmas together.
