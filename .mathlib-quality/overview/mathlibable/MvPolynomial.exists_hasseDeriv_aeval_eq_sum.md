# `MvPolynomial.exists_hasseDeriv_aeval_eq_sum`

[Inventory M16](../../../PROJECT_OVERVIEW.md#m16) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Chain rule and specialization](../evidence/ForMathlib/Checks.lean#L159-L217) · [Finite set of nonconstant images](../evidence/ForMathlib/Checks.lean#L1303-L1373)

## Baseline · Phase 0

[ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:186](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L186) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Kronecker substitution and a chain rule give a nonzero generalized Wronskian with bounded derivative orders.

## Statement · Phase 1

After any univariate polynomial substitution, the Hasse derivative of order μ is a finite linear combination of substituted multivariate Hasse derivatives of total order at most μ. The coefficients are uniform in the input polynomial. Finitely many variables, a commutative coefficient ring, a univariate polynomial for each variable and a natural derivative order.

```lean
∀ {σ : Type u_1} {R : Type u_2} [CommRing R] [Finite σ] (γ : σ → Polynomial R) (μ : ℕ), ∃ s c, (∀ d ∈ s, Finsupp.degree d ≤ μ) ∧ ∀ (P : MvPolynomial σ R), (Polynomial.hasseDeriv μ) ((MvPolynomial.aeval γ) P) = ∑ d ∈ s, c d * (MvPolynomial.aeval γ) ((MvPolynomial.hasseDeriv d) P)
```

Expand around the substituted values with `coeff_aeval_X_add_C` and extract the coefficient of the auxiliary variable to order μ using `coeff_taylor_map_C`. Each increment is divisible by the auxiliary variable, so `Polynomial.X_pow_dvd_iff` eliminates products of total order above μ.

## Preliminary checks · Phase 2

28 body lines. The one-line definition test does not apply.

**MEDIUM** · Taylor composition, extraction and the uniform order bound are distinct steps.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `Hasse derivative multivariate polynomial substitution univariate curve chain rule composition order coefficients linear combination` | [Salame §2.2](https://www.math.tau.ac.il/~amnon/Students/roie.salame.pdf#page=10) gives the multivariate coefficient expansion. |
| General | `higher Hasse derivatives multivariate chain rule formal Taylor coefficients Faà di Bruno polynomial ring` | [Putz, Theorem 1.29](https://research.vu.nl/files/367784086/Thesis_CasperPutz.pdf#page=32) gives a Hasse chain rule with univariate source over a ring. |
| Aliases | `multiplicity codes derivative along curve Hasse derivative composition univariate multivariate polynomial interpolation` | [Multiplicity codes §3.2.1](https://people.csail.mit.edu/dmoshkov/courses/codes/LDC_now.pdf#page=25) indexes derivatives by total order. |
| nLab | `site:ncatlab.org Hasse derivatives chain rule composition multivariate polynomials` | [Hasse–Schmidt derivative](https://ncatlab.org/nlab/show/Hasse-Schmidt%2Bderivative) treats translation and higher derivations. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) Hasse derivatives chain rule composition multivariate polynomials` | [MSE discussion](https://math.stackexchange.com/questions/4527839/the-chain-rule-in-multivariate-partial-hasse-derivatives) asks about Jacobians. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 Hasse derivatives chain rule composition multivariate polynomials` | The filter returned [ordinary differentiation (2022)](https://arxiv.org/pdf/2207.00847#page=9) and an [older translation example](https://arxiv.org/pdf/1801.09852#page=6), no closer rule. |
| Stacks | `site:stacks.math.columbia.edu Hasse derivatives chain rule composition multivariate polynomials` | Henselian lifting and ordinary derivatives. |
| Local | `clean.tex` | `uniform` and `chain rule` at 290–316 require one list for every input in the family, using ordinary derivatives over ℚ. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab | N/A | Polynomial identities without higher categories. |

Taylor coefficients avoid factorial division. The finite list must work simultaneously for all columns of a Wronskian.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `R`, `CommRing R` | The single subtraction removes a constant term. [Checked semiring proof](../evidence/ForMathlib/Checks.lean#L170) uses X times divX. |
| `σ`, `Finite σ`, `γ` | `M16Finite.lean` passed with only finitely many nonconstant images. A positive order in a constant image gives a zero factor. |
| `μ` | Natural extraction index. The bound is sharp for P = Xᵢ^μ and γᵢ = X over ℤ since every lower-order term is divisible by X for μ positive. |
| `s`, `c`, `P` | Quantify both witnesses before P. The coefficient c d extracts order μ in the product of Taylor increments raised to d. |

**STRICTLY NARROWER** · Two verified weakenings. With infinitely many variables, γᵢ = X over ℤ and μ = 1, pick i outside the union of the supports of the finitely many proposed orders. For P = Xᵢ the left side is 1. Every nonzero order contributes zero and the order-zero term is divisible by X. Thus deleting finiteness without replacement fails.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Use CommSemiring. |
| 2 Filters | No limits. |
| 3 Universal property | Keep aeval and Taylor extraction. |
| 4 Substructures | Use a finite order box supported on the nonconstant images. |
| 5 Scalars | X_mul_divX_add avoids subtraction. |
| 6 Categories | No categories. |
| 7 Index | Keep natural orders. σ may be infinite. |
| 8 Witness | One coeff_taylor_map_C and one coeff_aeval_X_add_C invocation. The argument uses coefficient extraction and divisibility. |
| 9 Guard | A list depending on P would change the theorem. The checked order box depends only on γ and μ. |

**MODERN-IDIOM** · `Finset.Iic` on a finitely supported bound plus a degree filter gives the required orders. This enables substitutions with constant parameters indexed by an infinite set and preserves [determinant expansion](../evidence/ForMathlib/Checks.lean#L342).

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Keep Taylor composition and coefficient extraction. For d of small degree outside the box, one increment factor is zero. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | Use X_mul_divX_add, Finsupp.le_degree and the new multivariate Taylor coefficient identity. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `higher Hasse derivative of univariate substitution in a multivariate polynomial is a sum of evaluated derivatives of bounded order` | `Polynomial.hasseDeriv_apply`, `Polynomial.hasseDeriv_comp`, `Polynomial.hasseDeriv_mul`, `Polynomial.aeval_iterate_derivative_of_ge` |
| Lean Finder v4.28 | `semiring Taylor expansion coefficient of polynomial substitution as sum of Hasse derivatives with uniform coefficients` | `Polynomial.taylor_coeff`, `Polynomial.taylor_coeff_one`, `Polynomial.taylor_apply`, `Polynomial.hasseDeriv_apply` |
| Loogle | `Polynomial.hasseDeriv, MvPolynomial.aeval` | No result |
| LeanSearch | `higher Hasse derivative of univariate substitution in a multivariate polynomial is a sum of evaluated derivatives of bounded order` | `MvPolynomial.mkDerivation`, `Polynomial.hasseDeriv_apply`, `Polynomial.hasseDeriv`, `MvPolynomial.pderiv` |
| LeanSearch | `semiring Taylor expansion coefficient of polynomial substitution as sum of Hasse derivatives with uniform coefficients` | `Polynomial.taylor_coeff`, `Polynomial.taylor_apply`, `Polynomial.taylor`, `Polynomial.hasseDeriv` |
| Local source (symbol index warming) | `hasseDeriv_comp` | `LaurentSeries.hasseDeriv_comp`, `Polynomial.hasseDeriv_comp`, `LaurentSeries.hasseDeriv_comp_coeff` |
| Pinned tree `rg` | `hasseDeriv.*(comp\|aeval\|bind\|subst\|taylor)\|taylor.*hasseDeriv\|X_mul_divX_add\|X_pow_dvd_iff\|finite_of_degree_le` | Algebra/Polynomial/HasseDeriv.lean 154 composes derivative operators. Taylor.lean 68 extracts a univariate coefficient. Inductions.lean 49 and Div.lean 44 supply the semiring decomposition and divisibility test. |



Loogle `Polynomial.taylor, MvPolynomial.aeval` had no hit. `Polynomial.hasseDeriv, Finset.sum` returned only the product rule.

**Phase 5.5** · Preserve the existential witness order, explicit γ and μ and evaluated derivative orientation. **RESTATE-BEFORE-SHIP** with weaker scalar and finiteness hypotheses.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.exists_hasseDeriv_kroneckerSubst_eq_sum`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| None | Neither explicit references nor elaborated caller edges |

Grep for the name, Hasse derivatives with aeval, and Taylor with map C found the specialization at line 229 and coefficient identities. No second uniform expansion.

**NOT-COMPOSABLE** · `Polynomial.taylor_coeff`, `Polynomial.X_pow_dvd_iff` and `Finsupp.finite_of_degree_le` leave the multivariate translated substitution and uniform coefficients unproved.

## Verdict · YES-but-generalise-first

**MODERN-IDIOM · MODERATE** · Use the following form beside the multivariate Hasse coefficient rule. The [finite-variable specialization](../evidence/ForMathlib/Checks.lean#L207) remains useful.

```lean
theorem exists_hasseDeriv_aeval_eq_sum {σ R : Type*} [CommSemiring R]
    (γ : σ → Polynomial R) (μ : ℕ) (hγ : {i | (γ i).natDegree ≠ 0}.Finite) :
    ∃ (s : Finset (σ →₀ ℕ)) (c : (σ →₀ ℕ) → Polynomial R), (∀ d ∈ s, d.degree ≤ μ) ∧
      ∀ P : MvPolynomial σ R, Polynomial.hasseDeriv μ (aeval γ P) =
        ∑ d ∈ s, c d * aeval γ (hasseDeriv d P)
```

Run `$mathlib-quality-for-codex:generalise MvPolynomial.exists_hasseDeriv_aeval_eq_sum` before submission.
