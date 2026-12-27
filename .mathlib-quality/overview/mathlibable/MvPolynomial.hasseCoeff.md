# `MvPolynomial.hasseCoeff`

[Inventory H01](../../../PROJECT_OVERVIEW.md#h01) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Definition checks](../evidence/ForMathlib/Risks.lean)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:48](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L48) · public def · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The multivariate Hasse derivative is defined on monomials and extended linearly. Translation recovers its coefficients.

## Statement · Phase 1

Counts the ways to choose `d j` of the `k j` copies of each variable, independently over the variables. The two multi-indices have finite support and natural entries over any index type.

```lean
{σ : Type u_1} → (σ →₀ ℕ) → (σ →₀ ℕ) → ℕ
```

Takes a `Finsupp.prod` of `Nat.choose` over the support of `d`. Coordinates omitted from the product would contribute one.

## Preliminary checks · Phase 2

The definition has a one-line body. The table below examines the three exemptions.

**BIG · ONE-LINER WITH-EXEMPTION.** The module lists this named multi-index binomial coefficient among its main definitions.

| Exemption | Applies | Evidence |
|---|---|---|
| Definitional equality | No | The degree bound explicitly expands the product by `rfl` at line 333. |
| Instance diamonds | No | Plain numerical function with no new instances. |
| Stable API | Yes | `coeff_hasseDeriv` and `hasseDeriv_hasseDeriv` share a coefficient with Pascal, vanishing and product lemmas. |

## Literature · Phase 3

| Channel | Query | Finding |
|---|---|---|
| Local | `hasse`, `binom`, `multi-index`, `factorial` | `clean.tex` 122–154 gives the product on monomials and its shifted coefficient formula. |
| Specific | `"Hasse derivative" "multi-indices" monomial binomial coefficients product` | [IEEE paper, p. 2374](https://perso.ens-lyon.fr/gilles.villard/BIBLIOGRAPHIE/PDF/ieee-2015.pdf#page=5) gives the product and zero convention. |
| General | `"multi-index binomial coefficient" product finitely supported arbitrary variables` | Finite tuples in results, no broader Hasse convention established. |
| Alias | `"higher derivations" "multi-index" binomial coefficients Hasse Schmidt polynomial algebras` | [Takasaki, p. 144](https://www2.yukawa.kyoto-u.ac.jp/~kanehisa.takasaki/res/theta87.pdf#page=2) uses the same product for higher derivations. |
| nLab | `site:ncatlab.org/nlab "multi-index" "binomial coefficient" Hasse derivative` | Renormalization mentions multi-indices, no matching definition. |
| nCatLab | N/A | The number has no categorical data or universal property. |
| Stacks | `site:stacks.math.columbia.edu multi-index binomial coefficients divided powers polynomial algebra` | [Tag 07H4](https://stacks.math.columbia.edu/tag/07H4) gives coordinate factors and arbitrary variables. Multiplying monomials gives the case with top index `d + e`. |
| MathOverflow | `site:mathoverflow.net "multi-index" "binomial coefficients" product` | [Question 254921](https://mathoverflow.net/questions/254921/explicit-expansion-for-certain-product-of-homogeneous-polynomials/254930) uses nested sums of variables, a different coefficient. |
| arXiv web | `site:arxiv.org "Hasse derivatives" "binomial coefficients" multi-indices after:2022-01-01` | No hits. |
| arXiv full text | `"Hasse derivatives" "binomial coefficients" product multivariate Hasse monomials` | [Machida (2025), §4.1.1](https://arxiv.org/pdf/2507.05592#page=13) identifies the product in translated monomials. |
| ChatGPT | N/A | `ask_chatgpt_math` unavailable. |

The direct sources agree on the multi-index binomial coefficient. Polynomial exponents and derivative orders have finite support even for infinitely many variables. The count lives in the naturals before any coefficient-ring cast.

## Generality and essential arguments · Phases 4 and 5.5c

| Variable | Role and standard form | Essentiality and weakening |
|---|---|---|
| `σ : Type*` | Variables, often a finite tuple of coordinates | Required common domain, already unrestricted. |
| `d : σ →₀ ℕ` | Lower index, derivative order | Its support makes the product finite. |
| `k : σ →₀ ℕ` | Upper index, monomial exponent | Values essential. The product alone admits `k : σ → ℕ`, but monomials use finite support. |

**MAXIMALLY GENERAL for polynomial multi-indices.** No typeclasses or hypotheses to remove. One wider combinatorial variant `def coeffAnyTop (d : σ →₀ ℕ) (k : σ → ℕ) : ℕ := d.prod fun j ↦ (k j).choose` and its specialization by `rfl` passed `lake env lean` in `H01.lean`. Replacing only that binder in a scratch copy of the module failed in `H01General.lean` at line 103 on `HAdd` with function codomain and at lines 223 and 229 on simplification of coerced sums. This would require additional API changes. No evidence the broader top index is standard for monomials.

| Modern idiom | Applies | Reason |
|---|---|---|
| 1 Instances | No | No bundled assumptions. |
| 2 Filters | No | Finite product. |
| 3 Universal property | No | Numerical count. |
| 4 Substructures | No | No closure hypotheses. |
| 5 Scalar weakening | No | No coefficient ring. |
| 6 Higher categories | No | No morphisms. |
| 7 Index | No | Variables arbitrary, natural multiplicities needed by `Nat.choose`. |
| 8 Concrete witness | N/A | RHS grep counts one `prod`, one `choose`, zero `hasseCoeff` and zero `MvPolynomial`. No proof after unfolding. |
| 9 Meaning | Pass | The wider top preserves individual counts by `rfl`. Keep finite supports for polynomial arithmetic. |

**Modern idiom unavailable** beyond the existing support product. Namespace and argument order remain design choices.

| Strategy | Applies | Assessment |
|---|---|---|
| Topology | No | No neighborhoods. |
| Algebra | No | No ideal or module inclusion. |
| Analysis | No | No limits. |
| Category theory | No | No universal construction. |
| Missing helpers | No | `Finsupp.prod` and `Nat.choose` suffice. |

**MATHLIB-IDIOMATIC** with no proof or strategy change.

### Definition risk · Phase 4.5

| Risk | Level | Evidence |
|---|---|---|
| Diamond | None | `#synth CommMonoid ℕ` picks `Nat.instCommMonoid`. No instance added. |
| Reducibility | Low | Ordinary `def`, no reducibility attribute. Explicit product equality passes `rfl`. |
| Unfolding | Low | No global simp attribute on the definition. Explicit expansion at lines 71 and 94. |
| Priority | None | No instance declaration. |
| Universes | None | `#check` at 0, 1 and arbitrary universe passed. |
| Coercion | Low | `#synth CoeFun (σ →₀ ℕ) _` returns `DFunLike.toCoeFun`. The result is already a natural. |

**LOW** overall, no high risks. See [definition checks](../evidence/ForMathlib/Risks.lean) and the mathlib-only trial.

## Mathlib search · Phase 5

| Method | Queries | Result |
|---|---|---|
| Lean Finder v4.28 | `multivariate Hasse derivative monomial coefficient, product of Nat.choose over a Finsupp` · `multi-index binomial coefficient product of binomial coefficients of natural numbers over finite support` | `Polynomial.hasseDeriv_monomial`, `MvPolynomial.pderiv_monomial`, `Finsupp.multinomial`. |
| Loogle | `⊢ Finsupp ?σ ℕ → Finsupp ?σ ℕ → ℕ` · `Finsupp.prod, Nat.choose` · `⊢ Finsupp ?σ ℕ → (?σ → ℕ) → ℕ` (turnstile entered as ASCII) | All empty. |
| LeanSearch | `Hasse derivative coefficient of monomial for multivariate polynomials, product of binomial coefficients` · `the multi-index binomial coefficient for two finitely supported functions into natural numbers is the product of choose over coordinates` | Univariate `Polynomial.hasseDeriv_coeff` and `Nat.binomial_eq_choose`, plus `Finsupp.multinomial`. |
| `rg` on pinned Mathlib | `MvPolynomial.hasseCoeff`, `hasseCoeff`, `Finsupp.choose`, `Finsupp.binomial`, `Finsupp.multinomial`, `.prod … .choose`, `∏ … .choose` | Only building blocks. `Data/Nat/Choose/Multinomial.lean` 202 takes one vector and divides a total factorial by coordinate factorials. `Algebra/Polynomial/HasseDeriv.lean` 104 takes scalar orders. |
| Local search scoped to mathlib | `hasseCoeff`, `Finsupp.choose`, `Finsupp.binomial`, `Finsupp.multinomial`, `prod_fintype`, `choose_zero_right` | First three absent from source results. Last three found. Symbol index unavailable. |

A compiled environment check found none of the first three candidate names under the relevant mathlib imports. The untruncated tree search found no named equivalent. `exact?` failed on the finite product equality, which passed with explicit `Finsupp.prod_fintype` and `Nat.choose_zero_right`.

**Shape · SHIP-AS-STATED for Hasse use.** Normal form OK. Prefer the support product to the full product requiring `[Fintype σ]`, with the latter on the RHS only in its expansion theorem. Syntactic generality OK. Order first supports partial application, while upper first would parallel `Nat.choose k d` in a standalone combinatorics API. Superfluous arguments NONE.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.hasseDeriv`, `MvPolynomial.hasseDeriv_monomial`, `MvPolynomial.hasseDeriv_apply`, `MvPolynomial.hasseCoeff_eq_zero_iff`, `MvPolynomial.hasseCoeff_zero_left`, `MvPolynomial.hasseCoeff_single_left`, `MvPolynomial.hasseCoeff_eq_prod`, `MvPolynomial.hasseCoeff_single_add`, `MvPolynomial.hasseCoeff_add_single`, `MvPolynomial.hasseDeriv_mul_X`, `MvPolynomial.coeff_hasseDeriv`, `MvPolynomial.hasseDeriv_zero_apply`, `MvPolynomial.hasseDeriv_C`, `MvPolynomial.hasseDeriv_map`, `MvPolynomial.hasseDeriv_rename`, `MvPolynomial.hasseCoeff_mul_hasseCoeff`, `MvPolynomial.hasseDeriv_hasseDeriv`, `MvPolynomial.hasseDeriv_hasseDeriv_of_disjoint`, `MvPolynomial.hasseDeriv_single_one`, `MvPolynomial.pderiv_hasseDeriv`, `MvPolynomial.degreeOf_hasseDeriv_le`, `MvPolynomial.hasseDeriv_eq_zero_of_degreeOf_lt`, `MvPolynomial.hasseDeriv_single_toMvPolynomial`, `MvPolynomial.uniqueAlgEquiv_hasseDeriv`, `MvPolynomial.hasseCoeff_le_two_pow`.

4 references across 2 other files, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/CoeffNorm.lean:130](../../../Roth/CoeffNorm.lean#L130) | `Roth.hasseCoeff_le_two_pow_sum_aux` · `(hk : ∀ j, k j ≤ r j) : hasseCoeff d k ≤ 2 ^ (∑ j, r j) :=` |
| [Roth/CoeffNorm.lean:144](../../../Roth/CoeffNorm.lean#L144) | `Roth.abs_coeff_hasseDeriv_le` · `· have hc : (hasseCoeff d (e + d) : ℝ) ≤ 2 ^ (∑ j, r j) := by` |
| [Roth/CoeffNorm.lean:154](../../../Roth/CoeffNorm.lean#L154) | `Roth.normOne_hasseDeriv_le` · Elaborated dependency at declaration starting here |
| [Roth/Index.lean:99](../../../Roth/Index.lean#L99) | `Roth.index_sub_weight_le_index_hasseDeriv` · Elaborated dependency at declaration starting here |

The `Roth/` and `ForMathlib/` grep for `hasseCoeff`, `.choose` and `Nat.choose` found no independent rederivation. The Wronskian file uses scalar choices. Two external declarations spell the name and two inherit it through rewrites.

**Composition · COMPOSABLE as a value.** This mathlib-only trial passed.

```lean
example {σ : Type*} (d k : σ →₀ ℕ) : ℕ :=
  Finsupp.prod d fun j ↦ Nat.choose (k j)
```

The primitives are `Mathlib/Algebra/BigOperators/Finsupp/Basic.lean` 48 and `Mathlib/Data/Nat/Choose/Basic.lean` 50. A second route via the full product needs finite variables. Neither primitive supplies a named operation for the zero, Pascal and composition formulas.

## Verdict · BORDERLINE-needs-human

Phase 3 identifies an independent combinatorial coefficient. Phase 4 supports the current monomial domain with low risk. Phases 5–6 show that two calls compute it. Inlining at every occurrence would expose support products throughout the derivative identities, so the API exemption matters. The decision is how much of that API to expose independently.

1. Should the public operation be upper-index first as `Finsupp.choose k d` beside `Finsupp.multinomial`, or derivative-order first as `MvPolynomial.hasseCoeff d k` with the Hasse API?
2. If independent, is an arbitrary upper function worth changing the addition and rewriting lemmas, or should both indices remain finitely supported?

**Next step** · Settle ownership and domain, then rerun `$mathlib-quality-for-codex:mathlibable` on the selected signature. Keep one public name and direct the coefficient lemmas to it.
