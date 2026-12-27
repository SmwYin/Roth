# `MvPolynomial.genWronskian`

[Inventory M02](../../../PROJECT_OVERVIEW.md#m02) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Alternating map, both Wronskians and an update proof](../evidence/ForMathlib/Checks.lean#L894-L934) · [General row indices](../evidence/ForMathlib/Checks.lean#L107-L126) · [Definition checks](../evidence/ForMathlib/Risks.lean)

## Baseline · Phase 0

[ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:56](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L56) · public def · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Kronecker substitution and a chain rule give a nonzero generalized Wronskian with bounded derivative orders.

## Statement · Phase 1

The generalized Wronskian is the determinant with one prescribed Hasse derivative per row and one polynomial per column. Two families of the same finite length, one of multi-indices and one of polynomials over a commutative ring. The variable set is arbitrary.

```lean
{σ : Type u_1} → {l : ℕ} → {R : Type u_2} → [CommRing R] → (Fin l → σ →₀ ℕ) → (Fin l → MvPolynomial σ R) → MvPolynomial σ R
```

Form the square matrix of `MvPolynomial.hasseDeriv` values with `Matrix.of` and take `Matrix.det`.

## Preliminary checks · Phase 2

The definition has a one-line body. The table below examines the three exemptions.

**BIG · ONE-LINER WITH-EXEMPTION** · Named mathematical object.

| Exemption | Applies | Evidence |
|---|---|---|
| Control unfolding | No | Separation.lean 286 unfolds the determinant explicitly. No dependence on a special transparency barrier surfaced. |
| Avoid diamonds | No | The definition introduces no instances. |
| Stable API | Yes | Coefficient mapping, renaming, the independence criterion and separated determinant factorization use the same object. |

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `generalized Wronskians of multivariate polynomials determinant Hasse derivatives partial multi-index operators` | [Definition 2.23](https://pure.mpg.de/rest/items/item_3634762_1/component/file_3634763/content#page=11) uses multi-index rows with order bounds. |
| General | `Wronskian of several variables linear differential operators multivariate Wronskians determinants alternating forms arbitrary derivations` | [Bostan and Dumas, p. 725](https://mathexp.eu/bostan/publications/BoDu10.pdf#page=4) treat selected ordinary partial derivatives of formal series. |
| Aliases | `generalised Wronskian generalized Jacobian determinant Hasse partial derivatives positive characteristic` | [IMPA notes](https://library.impa.br/cbm/25CBM/25CBM_10.pdf#page=25) relate higher Wronskians to Hasse–Schmidt derivations. |
| nLab | `site:ncatlab.org generalized Wronskians multivariate polynomials determinant partial derivatives` | [nLab](https://ncatlab.org/nlab/show/Wronskian) uses successive ordinary derivatives in one variable. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) generalized Wronskians multivariate polynomials determinant partial derivatives` | [Multivariate reference request](https://mathoverflow.net/questions/487552/wronskian-linear-dependence-and-multi-variables) concerns the independence criterion. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 generalized Wronskians multivariate polynomials determinant partial derivatives` | [Jacobi identities (2025)](https://arxiv.org/abs/2511.03848) permits selected multi-indices up to a jet order. |
| Stacks | `site:stacks.math.columbia.edu generalized Wronskians multivariate polynomials determinant partial derivatives` | Jacobian and resultant hits, no matching general Wronskian. |
| Local | `clean.tex` | `generalized Wronskian` at 206–225 specifies operators by row, with order bounds in the criterion. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab | N/A | No higher categorical structure is involved. |

Document Hasse normalization. Ordinary mixed derivative rows acquire the product of coordinate factorials, which can vanish in positive characteristic. A row-order restriction belongs in existence results.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ`, `R` | Arbitrary variables with finitely supported orders. The signed determinant uses a commutative ring. |
| `l` | Only equal finite row and column labels are needed. The empty determinant is one. |
| `D`, `φ` | Choose derivatives and polynomial columns independently. A singleton gives the prescribed Hasse derivative. |

**STRICTLY NARROWER** in labels · [Checked finite version and three lemmas](../evidence/ForMathlib/Checks.lean#L107) specialize directly to `Fin l`.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Fintype and DecidableEq supply the determinant indices. |
| 2 Filters | No limits. |
| 3 Universal property | No universal construction. |
| 4 Substructures | No subobject. |
| 5 Scalars | Fixed rows give an alternating map over R. |
| 6 Categories | No categorical input. |
| 7 Index | Replace Fin l by arbitrary finite ι. Only the degree comparison uses the ordinal. |
| 8 Witness | One hasseDeriv occurrence. Abstract its role to linear maps into a commutative algebra for the alternating construction. |
| 9 Guard | Specialize back to those exact Hasse maps. Keep the resulting determinant as the named Wronskian. |

**MODERN-IDIOM** · [Compiled companion](../evidence/ForMathlib/Checks.lean#L894) restricts scalars on `Matrix.detRowAlternating`, composes with `LinearMap.pi` and uses `Matrix.det_transpose` for the application lemma. This exposes `AlternatingMap.map_update_sub` and `map_update_smul` for both Wronskians.

## Definition risks · Phase 4.5

| Risk | Level | [Probe evidence](../evidence/ForMathlib/Risks.lean#L10) |
|---|---|---|
| Diamond | None | Ring synthesis selects AddMonoidAlgebra.commRing. |
| Reducibility | Low | A plain def keeps determinant computation out of reducible unfolding. |
| Noncanonical unfolding | Low | The displayed row convention passes rfl. The alternating companion requires a transpose theorem. |
| Priority | None | No instance is registered. |
| Universes | None | Checks passed at 0, 1 and independent polymorphic levels. |
| Coercion | None | Hasse maps use DFunLike.toCoeFun and the result is a polynomial. |

**LOW** overall. No high risks.

## Strategy · Phase 4.6

| Check | Assessment |
|---|---|
| Topology, analysis, categories | No limits or categorical construction. |
| Algebra | Direct determinant gives the desired unfolding. |
| Helpers | Optional alternating companion, no prerequisite beyond multivariate Hasse derivatives. |

**MATHLIB-IDIOMATIC** · Preserve the direct definition.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `Generalized Wronskian of a family of multivariate polynomials obtained by taking the determinant of a chosen Hasse partial derivative per row` | `Polynomial.wronskian`, `Polynomial.wronskianBilin`, `Polynomial.wronskianBilin_apply`, `Polynomial.isAlt_wronskianBilin` |
| Lean Finder v4.28 | `The alternating multilinear form given by the determinant of a family of linear maps applied to a family of vectors indexed by any finite type` | `Matrix.detRowAlternating`, `Module.Basis.det`, `LinearMap.detAux`, `LinearMap.detAux_def` |
| Loogle | `Matrix.det, MvPolynomial` | `Matrix.det_mvPolynomialX_ne_zero`, `Matrix.eval_det_mvPolynomialX`, `Algebra.SubmersivePresentation.map_jacobianOfHasCoeffs`, `Algebra.SubmersivePresentation.jacobianRelations_spec` |
| LeanSearch | `Generalized Wronskian of a family of multivariate polynomials obtained by taking the determinant of a chosen Hasse partial derivative per row` | `Polynomial.wronskian`, `Polynomial.wronskian_neg_left`, `Polynomial.wronskian_add_right`, `Polynomial.wronskian_add_left` |
| LeanSearch | `The alternating multilinear form given by the determinant of a family of linear maps applied to a family of vectors indexed by any finite type` | `Matrix.detRowAlternating`, `MultilinearMap.alternatization_def`, `exteriorPower.alternatingMapToDual_apply_ιMulti`, `Module.Basis.det` |
| Local source (symbol index warming) | `wronskian` | `Polynomial.wronskian`, `Polynomial.wronskianBilin`, `Polynomial.wronskian_neg_eq`, `Polynomial.wronskian_add_left` |
| Pinned tree `rg` | `[Ww]ronskian\|[Hh]asseDeriv.*[Dd]et\|[Dd]et.*[Hh]asseDeriv\|detRowAlternating\|compLinearMap.*[dD]et` | RingTheory/Polynomial/Wronskian.lean 43 defines a binary univariate operation. LinearAlgebra/Matrix/Determinant/Basic.lean 55 defines row alternation. |



Loogle found nothing for `Matrix.det, MvPolynomial.pderiv`. `AlternatingMap, LinearMap, Matrix.det` found dual pairings. **Phase 5.5** · Canonical row convention, no redundant arguments. **RESTATE-BEFORE-SHIP** for labels.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.map_genWronskian`, `MvPolynomial.rename_genWronskian`, `MvPolynomial.genWronskian_eq_zero_of_not_linearIndependent`, `MvPolynomial.hasseWronskian_kroneckerSubst_eq_sum`, `MvPolynomial.exists_genWronskian_ne_zero_of_finite`, `MvPolynomial.exists_genWronskian_ne_zero`, `MvPolynomial.linearIndependent_iff_exists_genWronskian_ne_zero`.

3 references across 1 other file, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/GenWronskian.lean:18](../../../Roth/GenWronskian.lean#L18) | Export · `export MvPolynomial (genWronskian map_genWronskian rename_genWronskian kroneckerSubst` |
| [Roth/Separation.lean:283](../../../Roth/Separation.lean#L283) | `Roth.det_hasseDeriv_separated` · `rename some (genWronskian D ψ) * (wronskian φ).toMvPolynomial none := by` |
| [Roth/Separation.lean:286](../../../Roth/Separation.lean#L286) | `Roth.det_hasseDeriv_separated` · `rw [rename_genWronskian (Option.some_injective τ), genWronskian, wronskian,` |
| [Roth/Separation.lean:356](../../../Roth/Separation.lean#L356) | `Roth.exists_rat_factors_det_hasseDeriv_aux` · `have hFmap : map (Int.castRingHom ℚ) F = rename some (genWronskian D ψ) *` |

Searching both trees for Wronskian names and matrices of Hasse derivatives found no duplicate. Separation.lean 281 varies the derivative with both indices.

**NOT-COMPOSABLE** · `Matrix.of` and `Matrix.det` still require the local multivariate Hasse operator. Mathlib's `MvPolynomial.pderiv` only supplies first derivatives. For example, the order-p Hasse derivative of Xᵖ is one, while the iterated ordinary derivative in characteristic p is zero.

## Verdict · YES-but-generalise-first

**MODERN-IDIOM · CHEAP** · Use this definition with the map, rename and vanishing lemmas. A separate alternating API can follow independently.

```lean
noncomputable def MvPolynomial.genWronskian {σ R ι : Type*}
    [CommRing R] [Fintype ι] [DecidableEq ι]
    (D : ι → σ →₀ ℕ) (φ : ι → MvPolynomial σ R) : MvPolynomial σ R :=
  (Matrix.of fun i j ↦ MvPolynomial.hasseDeriv (D i) (φ j)).det
```

Run `$mathlib-quality-for-codex:generalise MvPolynomial.genWronskian` before submission.
