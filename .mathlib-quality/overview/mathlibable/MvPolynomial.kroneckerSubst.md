# `MvPolynomial.kroneckerSubst`

[Inventory M06](../../../PROJECT_OVERVIEW.md#m06) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Substitution and bounded-family corollary](../evidence/ForMathlib/Checks.lean#L17-L66) · [All fibers and the diagonal substitution](../evidence/ForMathlib/Checks.lean#L1153-L1174) · [Definition checks](../evidence/ForMathlib/Risks.lean)

## Baseline · Phase 0

[ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:87](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L87) · public def · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Kronecker substitution and a chain rule give a nonzero generalized Wronskian with bounded derivative orders.

## Statement · Phase 1

Kronecker substitution sends each variable to a power of the univariate indeterminate, with exponent equal to a successive power of the base. A finite enumerated variable type, a commutative semiring and any natural base.

```lean
{σ : Type u_1} → {R : Type u_2} → [Fintype σ] → [CommSemiring R] → ℕ → MvPolynomial σ R →ₐ[R] Polynomial R
```

Enumerate variables using `Fintype.equivFin` and extend these images by `MvPolynomial.aeval` to an algebra homomorphism.

## Preliminary checks · Phase 2

The definition has a one-line body. The table below examines the three exemptions.

**BIG · ONE-LINER WITH-EXEMPTION** · Named polynomial encoding.

| Exemption | Applies | Evidence |
|---|---|---|
| Control unfolding | No | The chain rule specializes evaluation directly. |
| Avoid diamonds | No | No instance selection depends on the name. |
| Stable API | Yes | Seven internal declarations use this map, including coefficient recovery, independence and the Wronskian expansion. |

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `Kronecker substitution multivariate to univariate polynomials powers base degree bound distinct exponents` | [Waterloo, slide 78](https://student.cs.uwaterloo.ca/~cs487/PDF/18-19/CS487-lecture-1.pdf#page=78) gives the classical multivariate encoding. |
| General | `generalized Kronecker substitution weighted exponents multivariate interpolation sparse deterministic weights linear forms` | [Arnold and Roche](https://arxiv.org/abs/1401.6694) also use chosen exponents to trade degree against collisions. |
| Aliases | `monomial substitution weighted degree monomial curve algebra map polynomial univariate powers exponents collision` | [Cslib Frontier](https://www.cslib.io/cslib-frontier/CslibFrontier/Foundations/Data/MvPolynomial/Substitution.html) bounds the output degree via weights on monomials. |
| nLab | `site:ncatlab.org Kronecker substitution polynomial multivariate weights interpolation` | Kronecker symbols and representation weights, no relevant substitution hit. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) Kronecker substitution polynomial multivariate weights interpolation` | Tensor products dominated the results. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 Kronecker substitution polynomial multivariate weights interpolation` | [A New Reduction Method (2024)](https://arxiv.org/abs/2403.12716) studies alternative univariate encodings and recovery. |
| Local | `clean.tex` | `variables`, `linear dependence` and `coefficient` at 228–257 give successive powers and bounded digit recovery. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Finite exponent encoding needs neither scheme theory nor higher categorical structure. |

Further `site:cslib.io` searches found [base-B coding and recovery](https://www.cslib.io/cslib-frontier/CslibFrontier/Computability/Circuit/Arithmetic/PIT/SparseAllCharInterpolation.html) on Fin n and [scaled powers](https://www.cslib.io/cslib-frontier/CslibFrontier/Foundations/Data/MvPolynomial/WeightedHomogeneous.html). These external results came from indexed excerpts. Direct page access failed.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `R`, `CommSemiring` | Standard coefficients for the source and target algebra. No subtraction. |
| `σ`, `Fintype σ` | Only the built-in enumeration needs finiteness. Monomials have finite support even for infinite σ. |
| `k` | Any natural base defines a map. At one all variables map to X. Higher bases alone do not prevent collisions outside a bounded box. |

**STRICTLY NARROWER** · [Compiled substitution](../evidence/ForMathlib/Checks.lean#L16) takes arbitrary weights. Recovery assumes `Set.InjOn (Finsupp.weight w) s` on the allowed exponent set. The original follows with weights `fun j ↦ k ^ (Fintype.equivFin σ j : ℕ)`.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Drop Fintype with explicit weights. |
| 2 Filters | No limits. |
| 3 Universal property | aeval already extends generator images uniquely. |
| 4 Substructures | restrictSupport carries the injectivity hypothesis downstream. |
| 5 Scalars | The result is bundled as an R-algebra map. |
| 6 Categories | No category. |
| 7 Index | Natural exponents fit ordinary polynomials. |
| 8 Witness | One equivFin occurrence, only to assign powers. Abstract to w : σ → ℕ. |
| 9 Guard | Arbitrary weights can collide. Reserve the Kronecker name for positional coding and state recovery separately. |

**MODERN-IDIOM** · The compiled `M06Scaled.lean` also recovers the original and `Roth.diag` from images `C (b i) * X ^ w i` with b identically one.

## Definition risks · Phase 4.5

| Risk | Level | [Probe evidence](../evidence/ForMathlib/Risks.lean#L14) |
|---|---|---|
| Diamond | None | Ring synthesis uses Polynomial and AddMonoidAlgebra instances. |
| Reducibility | Low | A plain noncomputable definition unfolds to aeval by rfl. |
| Noncanonical unfolding | Low | Fintype.equivFin chooses an enumeration. Do not assume the identity even on Fin n. Expose weights. |
| Priority | None | No instance is installed. |
| Universes | None | Checks at 0, 1 and independent variable and scalar levels passed. |
| Coercion | None | AlgHom uses DFunLike.toCoeFun. |

**LOW** overall. No high risks.

## Strategy · Phase 4.6

| Check | Assessment |
|---|---|
| Topology, analysis, categories | No limiting argument or abstract category. |
| Algebra | Keep aeval and pass the powers explicitly. |
| Helpers | Use Finsupp.weight and restrictSupport for separate recovery lemmas. |

**MATHLIB-IDIOMATIC** · The construction itself is already minimal.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `Kronecker substitution algebra homomorphism from multivariate polynomials to univariate polynomials sending variable i to X raised to the i-th power of a base` | `PolynomialLaw.φ`, `Polynomial.toMvPolynomial`, `MvPolynomial.bind₁`, `MvPolynomial.join₁` |
| Lean Finder v4.28 | `Weighted substitution from multivariate polynomials over a commutative semiring to a polynomial algebra sending each variable to X raised to a user specified natural exponent` | `MvPolynomial.expand`, `MvPolynomial.bind₁`, `MvPolynomial.coe_expand`, `MvPolynomial.monomialOneHom` |
| Loogle | `MvPolynomial.aeval, Polynomial.X` | `MvPolynomial.optionEquivRight_apply`, `MvPolynomial.optionEquivLeft_apply`, `AlgebraicIndependent.mvPolynomialOptionEquivPolynomialAdjoin_apply`, `Polynomial.aeval_homogenize_X_one` |
| LeanSearch | `Kronecker substitution algebra homomorphism from multivariate polynomials to univariate polynomials sending variable i to X raised to the i-th power of a base` | `MvPolynomial.bind₁`, `Poly.map`, `PowerSeries.substAlgHom_X`, `MvPowerSeries.subst` |
| LeanSearch | `Weighted substitution from multivariate polynomials over a commutative semiring to a polynomial algebra sending each variable to X raised to a user specified natural exponent` | `MvPolynomial.rename`, `MvPolynomial.coe_expand`, `MvPolynomial.eval₂`, `MvPolynomial.bind₁` |
| Local source (symbol index warming) | `kronecker` | `Matrix.GeneralLinearGroup._root_.Matrix.IsUnit.kronecker`, `Matrix.GeneralLinearGroup.kronecker`, `Matrix.IsDiag.kronecker`, `Matrix.IsHadamard.kronecker` |
| Pinned tree `rg` | `[kK]ronecker(Subst\|[ _-]substitution)\|[wW]eighted(Subst\|[ _-]substitution)\|aeval.*Polynomial.X \^\|MvPolynomial.*→ₐ.*Polynomial \|aeval_X_pow\|[wW]eight.*[sS]ubst` | Algebra/MvPolynomial/Eval.lean 569 supplies aeval. Expand.lean 36 retains multiple variables. RingTheory/NoetherNormalization.lean 78 is a triangular change of variables. |



Loogle on `Finsupp.weight, MvPolynomial.aeval` returned nothing. `MvPolynomial.aeval, Polynomial, AlgHom` found evaluation and degree lemmas. **Phase 5.5** · Bundled homomorphism canonical. **RESTATE-BEFORE-SHIP** to remove Fintype from the core.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.kroneckerSubst_monomial`, `MvPolynomial.coeff_kroneckerSubst`, `MvPolynomial.kroneckerSubst_eq_zero_iff`, `MvPolynomial.linearIndependent_kroneckerSubst`, `MvPolynomial.exists_hasseDeriv_kroneckerSubst_eq_sum`, `MvPolynomial.hasseWronskian_kroneckerSubst_eq_sum`, `MvPolynomial.exists_genWronskian_ne_zero_of_finite`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/GenWronskian.lean:18](../../../Roth/GenWronskian.lean#L18) | Export · `export MvPolynomial (genWronskian map_genWronskian rename_genWronskian kroneckerSubst` |

Searching both trees for Kronecker substitution and evaluation at powers found no repeated base-power encoding. CoeffNorm.lean 168 is the all-ones specialization.

**COMPOSABLE as a term** · `MvPolynomial.aeval (fun j ↦ Polynomial.X ^ k ^ (Fintype.equivFin σ j : ℕ))` is definitionally exact. The semantic exemption supports a named map together with its coefficient and independence API.

## Verdict · YES-but-generalise-first

**LITERATURE-WEAKENING and MODERN-IDIOM · CHEAP** · The definition is cheap. Extending the support lemmas is separate work, already [checked](../evidence/ForMathlib/Checks.lean#L28).

```lean
noncomputable def MvPolynomial.weightedSubst {σ R : Type*} [CommSemiring R]
    (w : σ → ℕ) : MvPolynomial σ R →ₐ[R] Polynomial R :=
  MvPolynomial.aeval fun i ↦ Polynomial.X ^ w i
```

Run `$mathlib-quality-for-codex:generalise MvPolynomial.kroneckerSubst` before submission.
