# `MvPolynomial.linearIndependent_kroneckerSubst`

[Inventory M13](../../../PROJECT_OVERVIEW.md#m13) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Substitution and bounded-family corollary](../evidence/ForMathlib/Checks.lean#L17-L66) · [Equivalence and original implication](../evidence/ForMathlib/Checks.lean#L1279-L1301) · [Choice of weights and recovery of M20](../evidence/ForMathlib/Checks.lean#L1375-L1419)

## Baseline · Phase 0

[ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:152](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L152) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Kronecker substitution and a chain rule give a nonzero generalized Wronskian with bounded derivative orders.

## Statement · Phase 1

Kronecker substitution preserves linear independence for families satisfying a common partial degree bound. An arbitrarily indexed linearly independent family over a commutative ring in finitely many enumerated variables. Every partial degree in the family is strictly below one common base.

```lean
∀ {σ : Type u_1} {R : Type u_2} [Fintype σ] [CommRing R] {ι : Type u_3} {k : ℕ} {φ : ι → MvPolynomial σ R}, (∀ (ν : ι) (j : σ), MvPolynomial.degreeOf j (φ ν) < k) → LinearIndependent R φ → LinearIndependent R fun ν ↦ (MvPolynomial.kroneckerSubst k) (φ ν)
```

Test a finite linear relation with `linearIndependent_iff'`. The estimates `degreeOf_sum_le` and `degreeOf_C_mul_le` keep the combination within the bound, so `kroneckerSubst_eq_zero_iff` lifts the relation to the original family.

## Preliminary checks · Phase 2

7 body lines. The one-line definition test does not apply.

**SMALL** · The proof handles a linear combination one degree at a time.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `Kronecker substitution polynomials linearly independent multivariate Wronskian Mahler Roth individual degrees` | [Gao, p. 56](https://ziyangjeremygao.github.io/LectureNotes/DiophantineGeometry.pdf#page=56) uses the equivalence over ℚ in the Wronskian argument. |
| General | `weight substitution preserves linear independence family of sparse polynomials monomials separated basis isolating assignment` | [Basis isolation §3.2](https://zeyuguo.bitbucket.io/papers/roabp.pdf#page=9) treats weights separating selected monomials. [Cslib IsolatedBasis](https://www.cslib.io/cslib-frontier/CslibFrontier/Foundations/LinearAlgebra/IsolatedBasis.html) also allows lower-weight spans, a different criterion. |
| Aliases | `rank preservation univariate projection powers of variables hitting sets multivariate vector polynomials` | Resultant matrices and projections, no suitable independence result. |
| nLab | `site:ncatlab.org Kronecker substitution linear independence multivariate polynomials` | Poincaré duality, unrelated. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) Kronecker substitution linear independence multivariate polynomials` | Matrix minors and Kronecker products. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 Kronecker substitution linear independence multivariate polynomials` | [Wang et al. (2024)](https://arxiv.org/abs/2403.12716) use reversible encodings for multiplication. |
| Local | `clean.tex` | `linearly independent` and `Kronecker` at 228–271 compare coefficients across all rational polynomials in a relation. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Linear algebra over a semiring, no schemes or higher categories. |

The radix iff appears in the classical application. The semiring formulation below follows from the mathlib span API.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ`, `Fintype σ`, `k` | Arbitrary natural weights remove the enumeration and base. |
| `R`, `CommRing R` | Subtraction enters through `linearIndependent_iff'`. Injectivity on a span needs only `CommSemiring R`. |
| `ι`, `φ`, `h` | Any family works. A repeated pair over ℚ shows the forward implication needs independence. Move it into the iff. |
| `hφ` | One set containing every support suffices. With positions 0,1 at base two, X₀² and X₁ are independent over ℚ, but both map to t² although each support is a singleton. |

**STRICTLY NARROWER** · [Checked semiring proof and specialization](../evidence/ForMathlib/Checks.lean#L50). `M13Iff.lean` additionally compiled the iff and the original implication. Injectivity on the union of supports suffices, with no need for a degree box.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Replace CommRing by CommSemiring. |
| 2 Filters | No filters. |
| 3 Universal property | Use aeval as an algebra map. |
| 4 Substructures | restrictSupport contains the span. |
| 5 Scalars | No inverses or subtraction. |
| 6 Categories | No categories. |
| 7 Index | Both variable and family types can be infinite. |
| 8 Witness | Zero direct kroneckerSubst calls and one kroneckerSubst_eq_zero_iff use. Transport uses only injectivity on the span. |
| 9 Guard | A single common weight and common exponent set compare different members. Separate support tests fail. |

**MODERN-IDIOM** · `LinearMap.linearIndependent_iff_of_injOn` works even over ℕ. The [weighted Wronskian proof](../evidence/ForMathlib/Checks.lean#L377) consumes the forward direction.

## Proof strategy · Phase 4.6

| Check | Finding |
|---|---|
| Topology, analysis, categories | N/A for polynomial linear combinations. |
| Algebra | Replace individual sum estimates with `Submodule.span_le`. |
| Missing helper | [Weighted substitution injective on restrictSupport](../evidence/ForMathlib/Checks.lean#L41). |

**REFACTOR-RECOMMENDED · CHEAP** · Four proof lines after the shared helper replace seven while proving both directions. Definition risks are inapplicable.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `Kronecker substitution preserves linear independence of bounded degree polynomials` | `Polynomial.Sequence.linearIndependent`, `bernsteinPolynomial.linearIndependent_aux`, `MvPolynomial.linearIndependent_X`, `bernsteinPolynomial.linearIndependent` |
| Lean Finder v4.28 | `linear independence of a family of polynomials is preserved by a linear map injective on a submodule containing the family` | `LinearIndependent.map_injOn`, `LinearIndepOn.map_injOn`, `LinearMap.linearIndependent_iff_of_injOn`, `LinearMap.linearIndepOn_iff_of_injOn` |
| Loogle | `MvPolynomial.aeval, LinearIndependent` | `Algebra.SubmersivePresentation.linearIndependent_aeval_val_pderiv_relation`, `Algebra.PreSubmersivePresentation.isUnit_jacobian_of_linearIndependent_of_span_eq_top` |
| LeanSearch | `Kronecker substitution preserves linear independence of bounded degree polynomials` | `Polynomial.toMvPolynomial`, `AlgebraicIndependent.aeval_of_algebraicIndependent`, `Poly.map`, `Polynomial.degreeLTEquiv` |
| LeanSearch | `linear independence of a family of polynomials is preserved by a linear map injective on a submodule containing the family` | `LinearIndependent.map_of_injective_injectiveₛ`, `LinearMap.linearIndependent_iff`, `LinearIndependent.map_of_injective_injective`, `LinearIndependent.map'` |
| Local source (symbol index warming) | `LinearIndependent.map_injOn` | `LinearIndependent.map_injOn` |
| Pinned tree `rg` | `(map_injOn\|linearIndependent.*(subst\|aeval\|restrictSupport\|expand\|rename)\|basisRestrictSupport\|restrictSupport_eq_span\|[Kk]ronecker[Ss]ubst\|[Ii]solat.*[Ww]eight)` | RingTheory/MvPolynomial/Basic.lean 93–108 provides restrictSupport. LinearAlgebra/LinearIndependent/Basic.lean 136 provides map_injOn. |



Loogle `LinearIndependent, Set.InjOn` also returned the iff at LinearAlgebra/LinearIndependent/Defs.lean 330. `MvPolynomial.restrictSupport, LinearIndependent` had no hits.

**Phase 5.5** · Put the image on the left of the iff. The index and family binders are appropriate. **RESTATE-BEFORE-SHIP** to remove the superfluous ring requirement and use the common support.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.exists_genWronskian_ne_zero_of_finite`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/GenWronskian.lean:20](../../../Roth/GenWronskian.lean#L20) | Export · `kroneckerSubst_eq_zero_iff linearIndependent_kroneckerSubst` |

Grep for the name, `map_injOn`, `restrictSupport` and `linearIndependent_iff'` found no second derivation. Line 257 applies the implication to establish Wronskian nonvanishing.

**NOT-COMPOSABLE** · The mathlib iff, `Submodule.span_le` and `Set.range_subset_iff` transport an established injection. Proving that injection from the weights still requires new coefficient recovery.

## Verdict · YES-but-generalise-first

**MODERN-IDIOM · CHEAP** · Use the span proof for the following theorem, deriving the radix result with `.mpr`.

```lean
theorem linearIndependent_aeval_X_pow_iff {σ ι R : Type*} [CommSemiring R]
    {w : σ → ℕ} {s : Set (σ →₀ ℕ)} (hw : Set.InjOn (Finsupp.weight w) s)
    {φ : ι → MvPolynomial σ R} (hφ : ∀ i, φ i ∈ restrictSupport R s) :
    (LinearIndependent R fun i ↦ aeval (fun j ↦ (Polynomial.X : Polynomial R) ^ w j) (φ i)) ↔
      LinearIndependent R φ
```

Run `$mathlib-quality-for-codex:generalise MvPolynomial.linearIndependent_kroneckerSubst` before submission.
