# `MvPolynomial.kroneckerSubst_monomial`

[Inventory M09](../../../PROJECT_OVERVIEW.md#m09) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Substitution and bounded-family corollary](../evidence/ForMathlib/Checks.lean#L17-L66) · [All fibers and the diagonal substitution](../evidence/ForMathlib/Checks.lean#L1153-L1174)

## Baseline · Phase 0

[ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:101](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L101) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Kronecker substitution and a chain rule give a nonzero generalized Wronskian with bounded derivative orders.

## Statement · Phase 1

Kronecker substitution preserves the coefficient of a single monomial and encodes its exponent as the Kronecker exponent. A finite enumerated variable type over a commutative semiring, a monomial and a natural base.

```lean
∀ {σ : Type u_1} {R : Type u_2} [Fintype σ] [CommSemiring R] (k : ℕ) (d : σ →₀ ℕ) (a : R), (MvPolynomial.kroneckerSubst k) ((MvPolynomial.monomial d) a) = Polynomial.C a * Polynomial.X ^ (MvPolynomial.kroneckerExp k) d
```

Expand `aeval_monomial` and combine the powers with `Finset.prod_pow_eq_pow_sum`. The sum of exponents is `kroneckerExp_apply`.

## Preliminary checks · Phase 2

2 body lines. The one-line definition test does not apply.

**SMALL** · A simp rule with one explicit proof caller.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `Kronecker substitution maps a monomial to univariate monomial same coefficient sum exponents formula` | [Kronecker substitution, §2.3.2](https://www.iitgoa.ac.in/~arpita/articles/PITAndLowerBoundsForSumABPs.pdf#page=37) uses monomial encodings for polynomial identity testing. |
| General | `weighted substitution monomials powers single variable coefficients polynomial weighted degree linear weights` | [Cslib Frontier, WeightSubstitution](https://www.cslib.io/cslib-frontier/CslibFrontier/Foundations/Data/MvPolynomial/WeightSubstitution.html) describes the arbitrary-weight monomial formula and coefficient sums over equal weights. Only the indexed excerpt was accessible. |
| Aliases | `multivariate interpolation Kronecker substitutions monomial powers t sum exponents coefficient` | [van der Hoeven](https://www.lix.polytechnique.fr/max/max-web/max/slides/20221212-vdHoeven.pdf#page=26) uses products of different coordinate bounds as exponents. |
| nLab | `site:ncatlab.org Kronecker substitution monomials exponents polynomial sparse interpolation` | Kronecker pairings and unrelated polynomial results. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) Kronecker substitution monomials exponents polynomial sparse interpolation` | Representation and interpolation discussions, no closer identity. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 Kronecker substitution monomials exponents polynomial sparse interpolation` | [Fast interpolation (2023), p. 18](https://arxiv.org/pdf/2312.17664#page=18) discusses Kronecker-style exponent encoding. |
| Local | `clean.tex` | `coefficient` and `polynomials` at 231–245 give the positional monomial formula term by term. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | No categorical or scheme-theoretic input. |

The monomial formula holds even when different monomials have the same image exponent.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ`, `Fintype σ` | The support of d is finite. Only the choice of positional weights needs enumeration. |
| `R`, `CommSemiring`, `a` | Coefficients enter through algebraMap. No nonzero condition on a. |
| `k`, `d` | Any function w into ℕ replaces powers of k. The exponent vector determines the support and multiplicities. |

**STRICTLY NARROWER** · [Compiled weighted version](../evidence/ForMathlib/Checks.lean#L23) removes Fintype. The [support sum, coefficient sum and diagonal case](../evidence/ForMathlib/Checks.lean#L1158) follow with no digit bound.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Keep CommSemiring, remove Fintype. |
| 2 Filters | No limits. |
| 3 Universal property | Use aeval for the chosen images. |
| 4 Substructures | No support restriction for a single term. |
| 5 Scalars | Extend to any commutative R-algebra A. |
| 6 Categories | No categories. |
| 7 Index | Arbitrary natural weights on σ. |
| 8 Witness | One kroneckerSubst unfolding, one kroneckerExp_apply use. The proof only combines powers of one element x in A. |
| 9 Guard | Specializing x to Polynomial.X and w to the positional powers recovers the identical output. |

**MODERN-IDIOM** · The broader calculation uses `algebraMap R A a * x ^ Finsupp.weight w d` and specializes to the all-ones diagonal via `Finsupp.degree_eq_weight_one`.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Evaluate once and group powers over the support without permuting factors manually. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | pow_mul' orders the exponent factors correctly. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `Under Kronecker substitution a multivariate monomial is sent to its coefficient times X raised to the base expansion of the exponent vector` | `MvPolynomial.expand_monomial`, `MvPolynomial.bind₁_monomial`, `MvPolynomial.monomial_eq`, `MvPolynomial.bind₂_monomial` |
| Lean Finder v4.28 | `Evaluating a multivariate monomial at arbitrary natural powers of the same element gives its coefficient times that element raised to the weighted degree` | `MvPolynomial.eval_monomial`, `MvPolynomial.monomial_pow`, `MvPolynomial.aeval_monomial`, `MvPolynomial.eval₂_monomial` |
| Loogle | `MvPolynomial.aeval, MvPolynomial.monomial` | `MvPolynomial.aeval_monomial`, `MvPolynomial.aeval_ite_mem_eq`, `Algebra.Generators.ofComp_toAlgHom_monomial_sumElim` |
| LeanSearch | `Under Kronecker substitution a multivariate monomial is sent to its coefficient times X raised to the base expansion of the exponent vector` | `MvPowerSeries.subst_monomial`, `MvPowerSeries.substAlgHom_monomial`, `MvPolynomial.coe_expand`, `MvPolynomial.bind₁` |
| LeanSearch | `Evaluating a multivariate monomial at arbitrary natural powers of the same element gives its coefficient times that element raised to the weighted degree` | `MvPowerSeries.monomial_pow`, `MvPolynomial.monomial_pow`, `MvPolynomial.eval_monomial`, `MvPolynomial.aeval_monomial` |
| Local source (symbol index warming) | `aeval_monomial` | `MvPolynomial.aeval_monomial`, `Polynomial.aeval_monomial`, `MvPolynomial.aeval_toMvPolynomial`, `MvPolynomial.aeval_comp_toMvPolynomial` |
| Pinned tree `rg` | `theorem aeval_monomial\|theorem eval₂_monomial\|lemma prod_pow_eq_pow_sum\|lemma pow_mul\x27\|theorem weight_apply\|kroneckerSubst_monomial\|[sS]ubst_monomial` | Mathlib/Algebra/MvPolynomial/Eval.lean 681 evaluates monomials. Algebra/Group/Monoid.lean 462 and Algebra/BigOperators/Group/Finset/Basic.lean 656 combine powers. |



Loogle on `Finsupp.weight, MvPolynomial.monomial` gave homogeneity statements. `Finset.prod, HPow.hPow, Finset.sum` found `Finset.prod_pow_eq_pow_sum`.

**Phase 5.5** · The product `C a * X ^ n` works directly with `Polynomial.coeff_C_mul_X_pow`. No dead arguments. **RESTATE-BEFORE-SHIP** around arbitrary weights if a named simp rule is needed.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.coeff_kroneckerSubst`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/GenWronskian.lean:19](../../../Roth/GenWronskian.lean#L19) | Export · `kroneckerExp kroneckerExp_apply kroneckerSubst_monomial kroneckerExp_injOn coeff_kroneckerSubst` |

Searching both trees for the name, `aeval_monomial`, `prod_pow_eq_pow_sum` and `diag_eq_sum` found the all-ones calculation at Roth/CoeffNorm.lean 171–175, without a duplicate positional result.

**COMPOSABLE** · After expanding the substitution, the following passed in mathlib-only `M09Compose.lean`, including the arbitrary algebra version.

```lean
  simp only [aeval_monomial, Finsupp.prod, ← pow_mul', Finset.prod_pow_eq_pow_sum]
  rfl
```

## Verdict · NO-composable-from-mathlib

The three lemmas are `MvPolynomial.aeval_monomial`, `pow_mul'` and `Finset.prod_pow_eq_pow_sum` at the paths above. `Finsupp.prod` is a definitional unfolding at Mathlib/Algebra/BigOperators/Finsupp/Basic.lean 48. The final equality is definitional.

The entire scratch module and export block compiled in `M09Inline.lean`. At line 131 replace the positional rewrite by `kroneckerSubst, aeval_monomial, Finsupp.prod, ← pow_mul', Finset.prod_pow_eq_pow_sum, Polynomial.algebraMap_eq` before `Polynomial.coeff_C_mul_X_pow`. Use `exact ite_eq_left rfl` in the diagonal branch. Remove the wrapper and export at Roth/GenWronskian.lean 19. If shipping M06, keep one weighted simp rule for the coefficient and diagonal applications.
