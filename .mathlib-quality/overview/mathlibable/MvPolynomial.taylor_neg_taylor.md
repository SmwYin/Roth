# `MvPolynomial.taylor_neg_taylor`

[Inventory T15](../../../PROJECT_OVERVIEW.md#t15) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Equivalence and restriction](../evidence/ForMathlib/Checks.lean#L585-L620)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/Taylor.lean:95](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L95) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Translation is an algebra map on multivariate polynomials. Hasse derivatives compute its coefficients.

## Statement · Phase 1

Translating by α and then by −α recovers the original polynomial. An arbitrary set of variables and a commutative ring of coefficients.

```lean
∀ {σ : Type u_1} {A : Type u_2} [CommRing A] (α : σ → A) (P : MvPolynomial σ A), (MvPolynomial.taylor (-α)) ((MvPolynomial.taylor α) P) = P
```

Combine the shifts with `taylor_taylor` and reduce the zero shift by `taylor_zero`.

## Preliminary checks · Phase 2

1 body line. The one-line definition test does not apply.

**SMALL**. A one-line simplification uses the translation composition law.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `multivariate polynomial translation by a constant vector inverse negative vector polynomial ring automorphism` | Polynomial-ring introductions, no explicit inverse law. |
| General | `group action polynomial algebra shifts adding constants translations automorphisms subtraction inverse commutative ring` | Generic group actions, no exact polynomial specialization. |
| Aliases | `elementary automorphism polynomial algebra triangular translation inverse adding constant multivariate polynomial ring` | [Triangular Factorizations, p. 5](https://www.cs.ru.nl/E.Hubbers/pubs/Triangular-Factorizations-of-Special-Polynomial-Automor_2001_Journal-of-Alge.pdf#page=5) places vector translations among triangular maps. The inverse follows by negating the vector. |
| nLab | `site:ncatlab.org translation automorphism polynomial ring inverse multivariate shift` | Ring theory and Laurent polynomials, no matching theorem. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) translation automorphism polynomial ring inverse multivariate shift` | [MSE on shifting](https://math.stackexchange.com/questions/170087/how-to-see-that-the-shift-x-mapsto-x-c-is-an-automorphism-of-rx) explicitly gives the opposite shift in one variable. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 translation automorphism polynomial ring inverse multivariate shift` | [2024 paper](https://arxiv.org/abs/2401.11072) investigates truncated automorphisms, no closer translation law. |
| Local | `clean.tex` | `translation`, `Taylor`, `P_α` at 501–506 and 547–548 connect the translated coefficients with reconstruction in powers of the differences. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | The inverse of polynomial substitution requires neither schemes nor higher categories. |

The natural object is a translation automorphism, with cancellation in both orders.

## Generality and essentiality · Phases 4 and 5.5c

| Input | Role and necessity |
|---|---|
| `σ, α` | Arbitrary variables and translation vector, no finiteness or distinctness. |
| `A` | The ring gives additive inverses for all centers. Over ℕ, translation by one cannot map a polynomial to `X`, as evaluation at one would force the input to vanish. |
| `P` | Arbitrary input, moved to application of the equivalence. |

**MAXIMALLY GENERAL** for arbitrary negative shifts. No typeclass drop. Over a semiring, two specified vectors summing to zero already reduce by composition.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Standard ring instance. |
| 2 Filters | No limits. |
| 3 Universal property | Substitution via `aeval` is already canonical. |
| 4 Substructures | Bundle the two inverse algebra maps as an `AlgEquiv`. |
| 5 Scalars | Negation requires additive inverses. |
| 6 Categories | An algebra equivalence suffices. |
| 7 Index | Variables unrestricted. |
| 8 Witness | Zero standalone `taylor` occurrences in the body, one `taylor_taylor` use. The general identity is `AlgEquiv.symm_apply_apply`. |
| 9 Guard | The forward and inverse functions reduce to the original translations. A pair of arbitrary unrelated shifts need not cancel. |
**MODERN-IDIOM**. The bundled statement gives a two-sided inverse and a linear equivalence without changing the underlying maps.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Use composition and the zero shift for both inverse laws. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | Retain `taylor_neg_taylor` for direct rewriting and the symmetric formula for the inverse. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `Substituting every variable plus a constant and then minus the same constant gives the original multivariate polynomial over a commutative ring` | `MvPolynomial.expand_one_apply`, `Polynomial.algEquivAevalXAddC_symm_apply`, `Polynomial.taylorEquiv`, `MvPolynomial.expand_eq_C` |
| Lean Finder v4.28 | `Translation by a vector is an algebra equivalence of polynomial rings with inverse translation by its negative` | `Polynomial.algEquivAevalXAddC`, `Polynomial.algEquivAevalXAddC_symm`, `Polynomial.algEquivAevalXAddC_symm_apply`, `Polynomial.taylorEquiv` |
| Loogle | `Polynomial.taylor, Polynomial.taylor, _ = _` | `Polynomial.taylor_zero'`, `Polynomial.leadingCoeff_taylor`, `Polynomial.natDegree_taylor`, `Polynomial.degree_taylor` |
| LeanSearch | `Substituting every variable plus a constant and then minus the same constant gives the original multivariate polynomial over a commutative ring` | `Polynomial.algEquivAevalXAddC`, `Polynomial.algEquivAevalXAddC_apply`, `Polynomial.algEquivAevalXAddC_symm`, `PowerSeries.subst` |
| LeanSearch | `Translation by a vector is an algebra equivalence of polynomial rings with inverse translation by its negative` | `Polynomial.algEquivAevalXAddC`, `Polynomial.taylorEquiv_symm`, `Polynomial.toAlgHom_taylorEquiv`, `Polynomial.taylorEquiv` |
| Local source (symbol index warming) | `taylorEquiv` | `Polynomial.taylorEquiv`, `Polynomial.taylorEquiv_symm`, `Polynomial.coe_taylorEquiv`, `Polynomial.toAlgHom_taylorEquiv` |
| Pinned tree `rg` | `taylor_neg_taylor\|taylor_(neg\|taylor)\|neg_taylor\|taylorEquiv\|shiftEquiv\|algEquivAevalXAddC\|algEquiv.*[sS]hift` | Polynomial/Taylor.lean:157,191–202 has univariate composition and `Polynomial.taylorEquiv`. A focused grep of Algebra/MvPolynomial found neither multivariate form. |



Loogle `Polynomial.taylorEquiv, AlgEquiv.symm, _ = _` gives `Polynomial.taylorEquiv_symm`. `MvPolynomial.aeval, MvPolynomial.X, MvPolynomial.C, _ = _` found unrelated equivalences. The local symbol index was warming. `AlgEquiv.ofAlgHom` still requires both composition proofs.

**RESTATE-BEFORE-SHIP**. The cancellation direction and arguments are right for a rewrite. Bundle the automorphism first. No redundant hypotheses.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.taylor_injective`, `MvPolynomial.degreeOf_taylor`, `MvPolynomial.eq_sum_support_taylor`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| None | Neither explicit references nor elaborated caller edges |

Grep for nested translations, composition and opposite shifts confirmed three callers at lines 99, 109 and 116. No inline rederivation.

**COMPOSABLE for the identity, borderline under Phase 6b**. After unfolding, `simp [comp_aeval_apply, add_assoc, aeval_X_left_apply]` passed with only `Mathlib.Algebra.MvPolynomial.Eval` in `T15Math.lean`. Project composition and zero lemmas do not count as pinned ingredients. **NOT-COMPOSABLE for the equivalence**. The univariate equivalence has a different domain and the generic constructor needs both inverse laws.

## Verdict · YES-but-generalise-first

**MODERN-IDIOM · CHEAP**. Follow the univariate automorphism precedent. The checked construction supplies both inverse laws while keeping the pointwise rewrite for three callers.

```lean
noncomputable def taylorEquiv (α : σ → A) : MvPolynomial σ A ≃ₐ[A] MvPolynomial σ A where
  invFun := taylor (-α)
  left_inv P := by simp [taylor_taylor]
  right_inv P := by simp [taylor_taylor]
  __ := taylor α
```

`T15.lean` passed `lake env lean` with the inverse identified by extensionality, cancellation via `(taylorEquiv α).symm_apply_apply P` and injectivity via `.injective`. It also used the degree bound and `.toLinearEquiv.ofSubmodules` to restrict translation to `restrictDegree σ A n`, mirroring Polynomial/DegreeLT.lean:161–172. A one-sided identity alone gives no inverse map to pass to that API. No new instance is needed.

Run `$mathlib-quality-for-codex:generalise MvPolynomial.taylor_neg_taylor` before submitting the Taylor API.
