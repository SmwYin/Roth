# `MvPolynomial.hasseDeriv_mul_of_degreeOf_eq_zero`

[Inventory H30](../../../PROJECT_OVERVIEW.md#h30) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Separated product, corollary and equivalent disjointness condition](../evidence/ForMathlib/Checks.lean#L462-L495)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:302](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L302) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The multivariate Hasse derivative is defined on monomials and extended linearly. Translation recovers its coefficients.

## Statement · Phase 1

A factor independent of every variable in the order’s support can be pulled outside the Hasse derivative. The factors are over a commutative semiring and the first has degree zero in every variable in the support of `d`.

```lean
∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] {d : σ →₀ ℕ} {f g : MvPolynomial σ R}, (∀ j ∈ d.support, MvPolynomial.degreeOf j f = 0) → (MvPolynomial.hasseDeriv d) (f * g) = f * (MvPolynomial.hasseDeriv d) g
```

For each nonzero suborder, chooses a variable in its support and transfers membership with `Finsupp.support_mono`. The degree bound gives `hasseDeriv_eq_zero_of_degreeOf_lt`, enabling `hasseDeriv_mul_of_hasseDeriv_eq_zero`.

## Preliminary checks · Phase 2

5 body lines. The one-line definition test does not apply.

**SMALL** · A product rule for variables absent from a factor.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"Hasse derivatives" "disjoint" variables polynomial product differentiation` | [Andrews, p. 38](https://files01.core.ac.uk/download/653646088.pdf#page=38) concerns variable-disjoint products in complexity theory. |
| General | `multivariate "Hasse derivatives" variables product Leibniz "constant" factor polynomial` | [Constant-Depth Circuits, Lemma 24](https://drops.dagstuhl.de/storage/00lipics/lipics-vol383-ccc2026/html/LIPIcs.CCC.2026.16/LIPIcs.CCC.2026.16.html) differentiates one variable in a bivariate product. |
| Aliases | `"Hasse-Schmidt" derivation factor subring of constants linearity product` | [Proposition 1.6](https://www.numdam.org/item/10.5802/aif.2513.pdf#page=10) treats linearity over base constants. |
| nLab | `site:ncatlab.org "Hasse derivatives" polynomial product disjoint variables` | No results. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) "Hasse derivatives" polynomial product disjoint variables` | [Chain rule discussion](https://math.stackexchange.com/questions/4527839/the-chain-rule-in-multivariate-partial-hasse-derivatives) concerns substitution. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 "Hasse derivatives" polynomial product disjoint variables` | The filter returned older preprints. [Duals of multiplicity codes, Proposition 2.2 (2025)](https://arxiv.org/pdf/2505.14472#page=3) gives multivariate Leibniz. |
| Local | `clean.tex` | `disjoint`, `\Delta` locate the two-sided separation at 408–424 and the disjoint-variable formula at 632. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Only polynomial degrees and multiplication enter, without categorical or scheme-theoretic machinery. |

The two-sided formula follows from Leibniz. Each factor may depend on variables outside the differentiated coordinates, including variables shared with the other factor.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ` | Arbitrary variables. |
| `R`, `[CommSemiring R]` | Full coefficient generality. |
| `f`, `g` | Both factors participate. |
| `d` | Replace the fixed split `(0,d)` by `(a,b)` with total `a+b`. |
| `hf` | Require independence of `f` on `b.support` and of `g` on `a.support`. |

**STRICTLY NARROWER THAN STANDARD** · One verified extension. The degree hypothesis is equivalent to `Disjoint d.support f.vars` by `mem_vars_iff_degreeOf_ne_zero`. This changes presentation only. Vanishing of positive suborders is weaker, as `X²` in characteristic two shows at order one. The single-split condition is more permissive still since it tests products. The proposed degree test supplies that condition without computing any derivatives.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Standard instances. |
| 2 Filters | Finite support. |
| 3 Universal property | No universal mapping problem. |
| 4 Substructures | Use existing finite supports. |
| 5 Scalars | Arbitrary characteristic. |
| 6 Categories | No categorical structure. |
| 7 Index | No finite index type required. |
| 8 Witness | Zero bare operator names, two lines using Hasse-specific lemmas. The degree argument works on either factor. |
| 9 Guard | The hypotheses do not require disjoint order supports. Overlap forces both factors independent there and both sides vanish. |

`trials/H30.lean` verified the two-sided theorem, its original specialization and the support equivalence with `lake env lean`, exit 0. LSP diagnostics rejected the scratch path outside a Lean project.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | For a different split, some coordinate receives too much differentiation on a factor independent of it. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | Use the proposed single-split rule and `hasseDeriv_eq_zero_of_degreeOf_lt`. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `a multivariate Hasse derivative factors out a polynomial not involving any of the differentiated variables` | `MvPolynomial.X_mul_pderiv_monomial`, `Polynomial.hasseDeriv_mul`, `Polynomial.hasseDeriv`, `Polynomial.hasseDeriv_monomial` |
| Lean Finder v4.28 | `differentiating a product of polynomials in disjoint variable sets gives a product of derivatives` | `Polynomial.derivative_prod`, `Polynomial.derivative_prod_finset`, `MvPolynomial.pderiv_mul`, `Polynomial.derivative_eval₂_C` |
| Loogle | `MvPolynomial.pderiv, MvPolynomial.vars, _ = 0` | `MvPolynomial.pderiv_eq_zero_of_notMem_vars` |
| LeanSearch | `a multivariate Hasse derivative factors out a polynomial not involving any of the differentiated variables` | `MvPolynomial.pderiv_eq_zero_of_notMem_vars`, `Polynomial.hasseDeriv`, `MvPolynomial.mkDerivation_monomial`, `MvPolynomial.pderiv` |
| LeanSearch | `differentiating a product of polynomials in disjoint variable sets gives a product of derivatives` | `Polynomial.derivative_mul`, `Polynomial.derivative_prod_finset`, `Polynomial.derivative'`, `derivWithin_pi` |
| Local source (symbol index unavailable) | `hasseDeriv_mul_of_degreeOf` | No result |
| Pinned tree `rg` | `hasseDeriv_mul_of_degreeOf\|hasseDeriv_mul\b\|pderiv_eq_zero_of_notMem_vars\|pderiv_mul\b\|degreeOf_eq_zero_iff\|notMem_vars_iff\|degreeOf_rename_of_notMem_range` | `Algebra/MvPolynomial/PDeriv.lean:103,110` covers ordinary partials. `Algebra/Polynomial/HasseDeriv.lean:211` is univariate. |



Loogle `MvPolynomial.vars, MvPolynomial.degreeOf, _ ↔ _` found `mem_vars_iff_degreeOf_ne_zero` at `Algebra/MvPolynomial/Variables.lean:148`. `Polynomial.hasseDeriv, _ = _ * _` found a coefficient lemma. Pinned local search and grep found no `hasseDeriv_add_mul_of_degreeOf_eq_zero`.

**REFACTOR** · Normal form and syntax OK. Keep the separated product on the right and degree conditions to accept renaming lemmas directly. No argument is superfluous.

## Call sites · Phase 6

No same-file callers.

2 references across 1 other file, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/Separation.lean:107](../../../Roth/Separation.lean#L107) | `Roth.hasseDeriv_rename_mul_toMvPolynomial` · `hasseDeriv_mul_of_degreeOf_eq_zero fun j hj ↦ by` |
| [Roth/Separation.lean:111](../../../Roth/Separation.lean#L111) | `Roth.hasseDeriv_rename_mul_toMvPolynomial` · `hasseDeriv_mul_of_degreeOf_eq_zero fun j hj ↦ by` |

Grep for factored derivatives and Leibniz expansions in both libraries found no independent proof. The two calls above occur in one proof.

**NOT-COMPOSABLE**. `MvPolynomial.pderiv_mul` and `MvPolynomial.pderiv_eq_zero_of_notMem_vars` only give order one. `Polynomial.hasseDeriv_mul` lacks mixed orders and variable separation.

## Verdict · YES-but-generalise-first

**LITERATURE-WEAKENING · MODERATE**. The separation formula in Phase 3 is precisely the Phase 4 extension missing in Phase 5. For Phase 6, `trials/H30Use.lean` compiled the existing separation statement with one application, eliminating the disjoint-composition step and both product commutations. After the single-split lemma in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`, use

```lean
variable {a b : σ →₀ ℕ} {f g : MvPolynomial σ R}

theorem hasseDeriv_add_mul_of_degreeOf_eq_zero
    (hf : ∀ k ∈ b.support, degreeOf k f = 0)
    (hg : ∀ k ∈ a.support, degreeOf k g = 0) :
    hasseDeriv (a + b) (f * g) = hasseDeriv a f * hasseDeriv b g := by
  refine hasseDeriv_mul_of_single_split rfl fun i j hij hi ↦ ?_
  obtain ⟨k, hk⟩ : ∃ k, i k ≠ a k := by
    by_contra! he
    exact hi (Finsupp.ext he)
  have he : i k + j k = a k + b k := by simpa using DFunLike.congr_fun hij k
  rcases lt_or_gt_of_ne hk with hlt | hgt
  · have hj : degreeOf k g < j k := by
      rw [hg k (Finsupp.mem_support_iff.mpr (by omega))]
      omega
    rw [hasseDeriv_eq_zero_of_degreeOf_lt hj, mul_zero]
  · have hi' : degreeOf k f < i k := by
      rw [hf k (Finsupp.mem_support_iff.mpr (by omega))]
      omega
    rw [hasseDeriv_eq_zero_of_degreeOf_lt hi', zero_mul]
```

Recover H30 by taking `a = 0` and `b = d`. Run `$mathlib-quality-for-codex:generalise MvPolynomial.hasseDeriv_mul_of_degreeOf_eq_zero` before proposing both forms.

### Application to Roth

With the proposed lemma in scope, this was checked in namespace `Roth` after importing `Roth.Separation`. The existing proof uses two one-sided applications.

```lean
open MvPolynomial
variable {τ R : Type*} [CommSemiring R]

example (d : τ →₀ ℕ) (ν : ℕ) (U : MvPolynomial τ R)
    (V : Polynomial R) : hasseDeriv (d.optionElim ν) (rename some U * V.toMvPolynomial none) =
      rename some (hasseDeriv d U) * (Polynomial.hasseDeriv ν V).toMvPolynomial none := by
  classical
  have h : d.optionElim ν = d.mapDomain some + Finsupp.single none ν := by
    ext (_ | j) <;> simp [Finsupp.mapDomain_of_notMem_range,
      Finsupp.mapDomain_apply_of_injective (Option.some_injective τ)]
  rw [h, hasseDeriv_add_mul_of_degreeOf_eq_zero,
    hasseDeriv_rename (Option.some_injective τ), hasseDeriv_single_toMvPolynomial]
  · intro j hj
    rw [Finset.mem_singleton.1 (Finsupp.support_single_subset hj)]
    exact degreeOf_rename_of_notMem_range (by simp) U
  · intro j hj
    rw [toMvPolynomial_eq_rename]
    exact degreeOf_rename_of_notMem_range (by rintro ⟨_, rfl⟩; simp at hj) _
```
