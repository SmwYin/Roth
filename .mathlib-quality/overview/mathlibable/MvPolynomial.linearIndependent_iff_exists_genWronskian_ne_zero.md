# `MvPolynomial.linearIndependent_iff_exists_genWronskian_ne_zero`

[Inventory M21](../../../PROJECT_OVERVIEW.md#m21) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Combined criterion](../evidence/ForMathlib/Checks.lean#L373-L392) · [Equivalence for an injective restriction to the span](../evidence/ForMathlib/Checks.lean#L1421-L1450)

## Baseline · Phase 0

[ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:283](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L283) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Kronecker substitution and a chain rule give a nonzero generalized Wronskian with bounded derivative orders.

## Statement · Phase 1

A finite polynomial family is linearly independent exactly when it admits a nonzero generalized Wronskian whose row μ uses a derivative of total order at most μ. A finite family of polynomials over a characteristic-zero domain in an arbitrary set of variables.

```lean
∀ {σ : Type u_1} {l : ℕ} {R : Type u_2} [CommRing R] [IsDomain R] [CharZero R] {φ : Fin l → MvPolynomial σ R}, LinearIndependent R φ ↔ ∃ D, (∀ (μ : Fin l), Finsupp.degree (D μ) ≤ ↑μ) ∧ MvPolynomial.genWronskian D φ ≠ 0
```

Use `exists_genWronskian_ne_zero` for existence and `genWronskian_eq_zero_of_not_linearIndependent` to rule out dependence in the presence of a nonzero witness.

## Preliminary checks · Phase 2

3 body lines. The one-line definition test does not apply.

**SMALL** · The implications need different hypotheses.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `multivariate polynomial linear independence if and only if some generalized Wronskian does not vanish partial derivatives order` | [Princeton lectures §15.1](https://web.math.princeton.edu/mathlab/jr02/diophantine.pdf#page=143) give both directions over ℚ with the same row bounds. |
| General | `generalized Wronskian criterion linear independence polynomials partial derivatives characteristic p degree less than characteristic` | [Guruswami–Kopparty, Lemma 10](https://www.math.toronto.edu/swastik/subspace-designs.pdf#page=7) treats the bounded univariate case. [Bostan–Dumas, p. 2](https://arxiv.org/pdf/1301.6598#page=2) record the characteristic-p obstruction. |
| Aliases | `algebraic independence Wronskian rank criterion Hasse derivative generalized polynomial matrices partial derivative characteristic zero Bostan Dumas` | [Bostan–Dumas, Theorem 3](https://arxiv.org/pdf/1301.6598#page=4) treats multivariate series over characteristic-zero fields. |
| nLab | `site:ncatlab.org generalized multivariate Wronskian criterion linear dependence polynomials Hasse derivatives` | [Hasse–Schmidt derivatives](https://ncatlab.org/nlab/show/Hasse-Schmidt%2Bderivative) explain the higher derivatives. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) generalized multivariate Wronskian criterion linear dependence polynomials Hasse derivatives` | [MO reference request](https://mathoverflow.net/questions/487552/wronskian-linear-dependence-and-multi-variables) concerns differentiable functions. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 generalized multivariate Wronskian criterion linear dependence polynomials Hasse derivatives` | Filtered results included older work. [David et al. (2025)](https://arxiv.org/abs/2511.06534) use a different Hermite-type determinant. |
| Stacks | `site:stacks.math.columbia.edu generalized multivariate Wronskian criterion linear dependence polynomials Hasse derivatives` | Field extensions and characters only. |
| Local | `clean.tex` | `generalized Wronskian` at 206–225 gives dependence over a field and existence over ℚ. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab | N/A | Finite determinants without higher category theory. |

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ`, `l`, `φ` | Arbitrary variables. Fin l carries the row order, including the empty determinant 1. |
| `CommRing R`, `IsDomain R` | Determinants use the ring. Over ℤ × ℤ the singleton constant (1,0) is annihilated by (0,1) but its order-zero determinant is nonzero. |
| `CharZero R` | Only M20 needs a replacement. Over 𝔽ₚ the independent pair 1, Xᵖ has all permitted determinants zero. M05 needs no characteristic or order bound. |

**STRICTLY NARROWER** · [Verified weighted criterion](../evidence/ForMathlib/Checks.lean#L377) uses separation across all supports and natural casts injective below B. In characteristic p take B = p and require degrees **after substitution** below p. `M21Span.lean` verified the weaker condition of injectivity on the family span and recovered the weighted criterion.

These hypotheses suffice but are not necessary. Over 𝔽₂ the family 1, X, Y has determinant 1 for orders 0, eₓ, eᵧ. Its three-dimensional span cannot inject into univariate polynomials of degree below two. Thus small original degrees alone do not supply the substitution condition.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Retain domain, localize the cast bound. |
| 2 Filters | No limits. |
| 3 Universal property | Use aeval unchanged. |
| 4 Substructures | Injectivity on Submodule.span suffices. |
| 5 Scalars | CharP.natCast_injOn_Iio applies to bounded images. |
| 6 Categories | No categories. |
| 7 Index | Weight choice accepts arbitrary finite labels. Row bounds still use Fin l. |
| 8 Witness | Zero direct genWronskian calls, one existence call and one vanishing call. Abstract the substitution in the former. |
| 9 Guard | [Weight choice](../evidence/ForMathlib/Checks.lean#L1379) preserves independence without a degree guarantee. In characteristic zero any finite image family admits an adequate bound. |

**MODERN-IDIOM** · Apply `LinearIndependent.map_injOn` before the [bounded existence theorem](../evidence/ForMathlib/Checks.lean#L1402). The [checked recovery](../evidence/ForMathlib/Checks.lean#L1410) and M05 give the original iff without asking the caller for a substitution.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Keep the two implications separate. Use substitution only for existence. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | M05 and M20 are project dependencies. The bounded variant adds map_injOn. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `linear independence of multivariate polynomials equivalent to existence of a nonzero determinant of partial Hasse derivatives` | `Algebra.SubmersivePresentation.linearIndependent_aeval_val_pderiv_relation`, `MvPolynomial.linearIndependent_X`, `Polynomial.Sequence.linearIndependent`, `Algebra.PreSubmersivePresentation.isUnit_jacobian_of_linearIndependent_of_span_eq_top` |
| Lean Finder v4.28 | `linear independence equivalent to nonzero Wronskian of a family of bounded degree under separating polynomial substitution` | `Polynomial.Sequence.linearIndependent`, `Algebra.SubmersivePresentation.linearIndependent_aeval_val_pderiv_relation`, `bernsteinPolynomial.linearIndependent_aux`, `bernsteinPolynomial.linearIndependent` |
| Loogle | `LinearIndependent, Matrix.det, MvPolynomial` | No result |
| LeanSearch | `linear independence of multivariate polynomials equivalent to existence of a nonzero determinant of partial Hasse derivatives` | `MvPolynomial.linearIndependent_X`, `Matrix.linearIndependent_rows_of_det_ne_zero`, `Algebra.SubmersivePresentation.linearIndependent_aeval_val_pderiv_relation`, `Matrix.linearIndependent_cols_of_det_ne_zero` |
| LeanSearch | `linear independence equivalent to nonzero Wronskian of a family of bounded degree under separating polynomial substitution` | `Polynomial.wronskian`, `linearIndependent_subsingleton_index_iff`, `linearDepOn_iff'`, `LinearIndependent` |
| Local source (symbol index warming) | `linearIndependent_iff_exists` | No result |
| Pinned tree `rg` | `([Ww]ronskian\|[Hh]asseDeriv.*[Dd]et\|[Pp]deriv.*[Ll]inearIndependent\|linearIndependent_iff.*det\|det.*[Ll]inearIndependent)` | RingTheory/Polynomial/Wronskian.lean 29 lists larger families as a TODO. LinearAlgebra/Matrix/Determinant/Basic.lean 492 provides independence of columns of a given matrix. |



Loogle found no hits for `Polynomial.wronskian, LinearIndependent` or `Polynomial.hasseDeriv, Matrix.det`.

**Phase 5.5** · Normal iff orientation and implicit family. No argument can simply be deleted. **RESTATE-BEFORE-SHIP** for the bounded companion.

## Call sites · Phase 6

No same-file callers.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| None | Neither explicit references nor elaborated caller edges |

Grep for both directions, the iff and nonzero witnesses found no rederivation. Separation.lean 353 needs only existence.

**NOT-COMPOSABLE** · The two local implications package the criterion. Mathlib's column independence, scalar restriction and `LinearIndependent.of_comp` can address the reverse implication only. No such combination constructs the bounded witness.

## Verdict · YES-but-generalise-first

**MODERN-IDIOM · CHEAP** · With the M20 helper available, add this criterion in the same module.

```lean
theorem independent_iff_of_aeval_injOn {l B : ℕ} {σ R : Type*} [CommRing R] [IsDomain R]
    {φ : Fin l → MvPolynomial σ R} {γ : σ → Polynomial R}
    (hcast : Set.InjOn (Nat.cast : ℕ → R) (Set.Iio B))
    (hd : ∀ i, (aeval γ (φ i)).natDegree < B)
    (hi : Set.InjOn (aeval (R := R) γ) (Submodule.span R (Set.range φ))) :
    LinearIndependent R φ ↔
      ∃ D : Fin l → (σ →₀ ℕ), (∀ μ, (D μ).degree ≤ μ) ∧ genWronskian D φ ≠ 0
```

Run `$mathlib-quality-for-codex:generalise MvPolynomial.linearIndependent_iff_exists_genWronskian_ne_zero` before submission.
