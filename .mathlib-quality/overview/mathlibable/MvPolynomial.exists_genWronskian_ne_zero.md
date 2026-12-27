# `MvPolynomial.exists_genWronskian_ne_zero`

[Inventory M20](../../../PROJECT_OVERVIEW.md#m20) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Finite and unrestricted variables](../evidence/ForMathlib/Checks.lean#L334-L371) · [Combined criterion](../evidence/ForMathlib/Checks.lean#L373-L392) · [Choice of weights and recovery of M20](../evidence/ForMathlib/Checks.lean#L1375-L1419)

## Baseline · Phase 0

[ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:264](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L264) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Kronecker substitution and a chain rule give a nonzero generalized Wronskian with bounded derivative orders.

## Statement · Phase 1

An independent finite polynomial family in any variable set has a nonzero generalized Wronskian with total derivative order at most the row index in each row. A finite family linearly independent over a characteristic-zero domain. The ambient variable set can be infinite.

```lean
∀ {σ : Type u_1} {l : ℕ} {R : Type u_2} [CommRing R] [IsDomain R] [CharZero R] {φ : Fin l → MvPolynomial σ R}, LinearIndependent R φ → ∃ D, (∀ (μ : Fin l), Finsupp.degree (D μ) ≤ ↑μ) ∧ MvPolynomial.genWronskian D φ ≠ 0
```

Restrict to the union of the variables occurring in the family with `exists_rename_eq_of_vars_subset_range`. Apply `exists_genWronskian_ne_zero_of_finite` there, then transport the witness back with `rename_genWronskian` and `rename_injective`.

## Preliminary checks · Phase 2

14 body lines. The one-line definition test does not apply.

**SMALL** · The proof lifts a finite-variable witness to the ambient family.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `generalized Wronskian nonzero linearly independent multivariate polynomials derivatives order Roth characteristic zero` | [Princeton lectures §15.1](https://web.math.princeton.edu/mathlab/jr02/diophantine.pdf#page=143) give the rational theorem with the same row bounds. |
| General | `independent polynomials multivariate generalized Wronskians positive characteristic bounded order Hasse derivatives` | [Guruswami–Kopparty, Lemma 10](https://www.math.toronto.edu/swastik/subspace-designs.pdf#page=7) relates bounded degrees and characteristic for univariate Wronskians. |
| Aliases | `Wronskian criterion linear independence partial differential fields admissible generalized Wronskians power series` | [Bostan–Dumas, Theorem 3](https://arxiv.org/pdf/1301.6598#page=4) treats multivariate formal series over characteristic-zero fields. Series require separate theory. |
| nLab | `site:ncatlab.org generalized Wronskians multivariate linear independence criterion` | [nLab](https://ncatlab.org/nlab/show/Wronskian) covers ordinary Wronskians. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) generalized Wronskians multivariate linear independence criterion` | [Multivariable reference request](https://mathoverflow.net/questions/487552/wronskian-linear-dependence-and-multi-variables) concerns differentiable functions. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 generalized Wronskians multivariate linear independence criterion` | [David et al. (2025)](https://arxiv.org/abs/2511.06534) use Hermite-type determinants in a different independence problem. |
| Stacks | `site:stacks.math.columbia.edu generalized Wronskians multivariate linear independence criterion` | Field extensions and characters, no matching criterion. |
| Local | `clean.tex` | `generalized Wronskian` at 206–225 and the substitution at 228–271 give the ℚ argument. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab | N/A | Ordinary linear algebra with no higher category theory. |

The polynomial theorem already exceeds the classical coefficient field and variable range. Its proof separates the transfer of a determinant from the choice of curve.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ`, `l`, `φ` | Any variables. A finite family uses finitely many. Fin l records row bounds and includes the empty determinant 1. |
| `CommRing R`, `IsDomain R` | Determinants need the ring. The domain enters the univariate independence criterion. No claim of necessity for the implication. |
| `CharZero R` | Without a substitute hypothesis, 1 and Xᵖ over 𝔽ₚ are independent but every permitted row of order one vanishes and repeating order zero gives zero determinant. |
| `h` | A dependent family over a domain gives only zero determinants. A single nonzero substituted determinant is an alternative sufficient hypothesis. |

**STRICTLY NARROWER as a transfer rule** · [Transfer](../evidence/ForMathlib/Checks.lean#L355) works over any commutative ring. [Bounded independence](../evidence/ForMathlib/Checks.lean#L377) assumes a domain, a weight separating the combined support and injectivity of natural casts below B, with every substituted degree below B. In characteristic p take B = p. An individual degree bound before substitution does not ensure this test.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Keep standard instances. |
| 2 Filters | No limits. |
| 3 Universal property | Any aeval with nonzero image Wronskian works. |
| 4 Substructures | Use restrictSupport for the bounded variant. |
| 5 Scalars | Only transfer avoids domain and characteristic hypotheses outright. |
| 6 Categories | No categories. |
| 7 Index | Keep Fin l for order bounds. |
| 8 Witness | Zero direct genWronskian occurrences, one finite helper call and one rename_genWronskian. The proof transports a witness. |
| 9 Guard | Requiring a curve would burden existing callers. M20Bound.lean 193–231 constructs one and recovers the exact public statement. |

**MODERN-IDIOM** · The checked recovery extends radix weights from the finite variable union by `Function.extend`, preserving independence over semirings. Over a characteristic-zero domain take B one above the largest image degree and use `Nat.cast_injective.injOn`.

## Proof strategy · Phase 4.6

| Check | Finding |
|---|---|
| Topology, analysis, categories | N/A for polynomial determinants. |
| Algebra | Factor out transfer and use the univariate theorem only to provide its premise. |
| Helpers | `exists_rename_eq_of_vars_subset_range` and `aeval_rename` transport the family. |

**REFACTOR-RECOMMENDED · MODERATE** · The public corollary shortens. Transfer reuses the current finite restriction and row expansion. Definition risks are inapplicable.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `finite linearly independent family multivariate polynomials in characteristic zero has a nonzero generalized Wronskian bounded by row number` | `Polynomial.isAlt_wronskianBilin`, `Algebra.SubmersivePresentation.linearIndependent_aeval_val_pderiv_relation`, `Polynomial.natDegree_wronskian_lt_add`, `Matrix.det_mvPolynomialX_ne_zero` |
| Lean Finder v4.28 | `linearly independent bounded degree polynomials under separating substitution have nonzero determinant of Hasse derivatives` | `Matrix.det_mvPolynomialX_ne_zero`, `Algebra.SubmersivePresentation.linearIndependent_aeval_val_pderiv_relation`, `Polynomial.Sequence.linearIndependent`, `det_traceMatrix_ne_zero'` |
| Loogle | `MvPolynomial, LinearIndependent, Matrix.det` | No result |
| LeanSearch | `finite linearly independent family multivariate polynomials in characteristic zero has a nonzero generalized Wronskian bounded by row number` | `Polynomial.wronskian`, `Polynomial.wronskianBilin`, `Polynomial.wronskian_add_left`, `Polynomial.wronskianBilin_apply` |
| LeanSearch | `linearly independent bounded degree polynomials under separating substitution have nonzero determinant of Hasse derivatives` | `det_traceMatrix_ne_zero'`, `Polynomial.Separable.eval₂_derivative_ne_zero`, `Matrix.det_matrixOfPolynomials`, `Matrix.det_eval_matrixOfPolynomials_eq_det_vandermonde` |
| Local source (symbol index warming) | `wronskian` | `Polynomial.wronskian`, `Polynomial.wronskianBilin`, `Polynomial.wronskian_neg_eq`, `Polynomial.wronskian_add_left` |
| Pinned tree `rg` | `[Ww]ronskian\|linearIndependent.*[Pp]deriv\|linearIndependent.*MvPolynomial\|exists_rename_eq_of_vars_subset_range\|[Hh]asseDeriv.*[Dd]et` | RingTheory/Polynomial/Wronskian.lean 29 explicitly calls for larger families. Algebra/MvPolynomial/Variables.lean 104 supplies only restriction. |



Loogle on `Polynomial.hasseDeriv, Matrix.det` and `MvPolynomial.pderiv, Matrix.det` found nothing. `MvPolynomial, LinearIndependent, "rename"` returned no hits after a rate-limit retry.

**Phase 5.5** · Standard existential order and implicit family. No redundant premise in the current proof. **RESTATE-BEFORE-SHIP** for the primary transfer lemma, preserving the implication.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.linearIndependent_iff_exists_genWronskian_ne_zero`.

1 reference across 1 other file, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/GenWronskian.lean:21](../../../Roth/GenWronskian.lean#L21) | Export · `exists_hasseDeriv_kroneckerSubst_eq_sum exists_genWronskian_ne_zero)` |
| [Roth/Separation.lean:353](../../../Roth/Separation.lean#L353) | `Roth.exists_rat_factors_det_hasseDeriv_aux` · `obtain ⟨D, hD, hG⟩ := exists_genWronskian_ne_zero hψ` |

Grep for the name, nonzero generalized determinants and the univariate criterion found the finite helper and no second derivation. Separation uses both nonvanishing and row bounds over ℚ.

**NOT-COMPOSABLE** · Restriction, `LinearIndependent.of_comp` and `rename_injective` still require the finite nonvanishing theorem and compatibility of the determinant with renaming.

## Verdict · YES-but-generalise-first

**MODERN-IDIOM · MODERATE** · Add the following rule beside M20. It accepts nonzero images directly, even over rings with zero divisors, and supports `CharP.natCast_injOn_Iio` via the bounded criterion.

```lean
theorem exists_genWronskian_ne_zero_of_hasseWronskian_ne_zero
    {l : ℕ} {σ R : Type*} [CommRing R]
    (γ : σ → Polynomial R) (φ : Fin l → MvPolynomial σ R)
    (hne : Polynomial.hasseWronskian (fun i ↦ aeval γ (φ i)) ≠ 0) :
    ∃ D : Fin l → (σ →₀ ℕ), (∀ μ, (D μ).degree ≤ μ) ∧ genWronskian D φ ≠ 0
```

Run `$mathlib-quality-for-codex:generalise MvPolynomial.exists_genWronskian_ne_zero` before submission.
