# `MvPolynomial.map_genWronskian`

[Inventory M03](../../../PROJECT_OVERVIEW.md#m03) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [General row indices](../evidence/ForMathlib/Checks.lean#L107-L126)

## Baseline · Phase 0

[ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:61](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L61) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Kronecker substitution and a chain rule give a nonzero generalized Wronskian with bounded derivative orders.

## Statement · Phase 1

Applying a coefficient homomorphism to a generalized Wronskian gives the Wronskian of the mapped polynomials. A homomorphism of commutative rings and a finite polynomial family with prescribed derivative rows.

```lean
∀ {σ : Type u_1} {l : ℕ} {R : Type u_2} {S : Type u_3} [CommRing R] [CommRing S] (f : R →+* S) (D : Fin l → σ →₀ ℕ) (φ : Fin l → MvPolynomial σ R), (MvPolynomial.map f) (MvPolynomial.genWronskian D φ) = MvPolynomial.genWronskian D fun ν ↦ (MvPolynomial.map f) (φ ν)
```

Move the homomorphism through the determinant with `RingHom.map_det` and through each entry with `hasseDeriv_map`.

## Preliminary checks · Phase 2

1 body line. The one-line definition test does not apply.

**SMALL** · The simp step uses the project's multivariate derivative transport rule.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `generalized Wronskian Hasse derivatives coefficient rings reduction modulo prime polynomials` | [CCC 2026](https://drops.dagstuhl.de/storage/00lipics/lipics-vol383-ccc2026/html/LIPIcs.CCC.2026.16/LIPIcs.CCC.2026.16.html) defines the Hasse derivative by coefficient extraction. |
| General | `determinant commutes with ring homomorphisms change coefficients matrices base change polynomial determinants` | [Waterloo, ch. 7](https://www.math.uwaterloo.ca/~snew/MATH146/chap7.pdf#page=7) concerns commutative-ring determinants and bases. No exact Wronskian lemma surfaced. |
| Aliases | `Hasse derivatives commute with base change divided power Taylor polynomials Wronskian positive characteristic` | [Nie and Wang](https://math.mit.edu/documents/spur/2013NieWang.pdf#page=10) explain Taylor coefficients without factorial division. |
| nLab | `site:ncatlab.org Wronskian determinant polynomial change coefficients reduction characteristic p Hasse derivatives` | [nLab](https://ncatlab.org/nlab/show/Hasse-Schmidt%2Bderivative) gives the higher derivative context. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) Wronskian determinant polynomial change coefficients reduction characteristic p Hasse derivatives` | Ordinary differential equation and finite-field questions, no matching transport theorem. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 Wronskian determinant polynomial change coefficients reduction characteristic p Hasse derivatives` | Filtered query and a 2024-onward retry on Hasse derivatives returned older papers. [A 2025 treatment](https://arxiv.org/abs/2511.03848) uses multi-index rows without coefficient transport. |
| Stacks | `site:stacks.math.columbia.edu Wronskian determinant polynomial change coefficients reduction characteristic p Hasse derivatives` | [Tag 09HF](https://stacks.math.columbia.edu/tag/09HF) concerns inseparability, outside this identity. |
| Local | `clean.tex` | `coefficients` and `Wronskian` at 128–138, 206–210 give the integral binomial rule and determinant. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab | N/A | No higher categorical structure is involved. |

Coefficient extraction and the signed determinant formula commute with ring maps. No independence or nonvanishing claim is involved.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ`, `D`, `φ` | Arbitrary variables, row orders and columns. The calculation works entrywise. |
| `R`, `S`, `f` | Commutative rings support both determinants. The homomorphism preserves products, sums and integer casts. Reduction modulo a prime is allowed. |
| `l` | Replace the ordinal by any finite label type. |

**STRICTLY NARROWER** · [Compiled proof](../evidence/ForMathlib/Checks.lean#L107) uses the same simp call with arbitrary labels.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Fintype and DecidableEq suffice. |
| 2 Filters | No limits. |
| 3 Universal property | No universal construction. |
| 4 Substructures | No substructure. |
| 5 Scalars | Arbitrary ring maps, including quotient maps. |
| 6 Categories | No categorical dependency. |
| 7 Index | Use ι instead of Fin l, matching Matrix.det. |
| 8 Witness | One genWronskian unfolding. RingHom.map_det treats arbitrary entries and hasseDeriv_map supplies their transport. |
| 9 Guard | Keep row orders and column inputs in the named theorem. A matrix with orders depending on both indices is a separate application. |

**MODERN-IDIOM** · `M03Entries.lean` compiled with orders and inputs depending on both indices. Taking `fun i _ ↦ D i` and `fun _ j ↦ φ j` gives this theorem. A constant input and mixed orders recover the transport equality at Theta.lean 481–485.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Map the determinant and commute the map with each derivative. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | RingHom.map_det and the multivariate hasseDeriv_map. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `Mapping coefficients of the determinant of a multivariate polynomial generalized Wronskian gives the generalized Wronskian of the mapped polynomials` | `Polynomial.wronskianBilin_apply`, `Polynomial.sylvester_map_map`, `Polynomial.wronskianBilin`, `Algebra.SubmersivePresentation.map_jacobianOfHasCoeffs` |
| Lean Finder v4.28 | `Any commutative ring homomorphism preserves determinants of matrices indexed by arbitrary finite types by mapping every entry` | `RingHom.map_det`, `AlgHom.map_det`, `RingEquiv.map_det`, `Matrix.GeneralLinearGroup.map_det` |
| Loogle | `Matrix.det, MvPolynomial.map` | `Algebra.SubmersivePresentation.map_jacobianOfHasCoeffs` |
| LeanSearch | `Mapping coefficients of the determinant of a multivariate polynomial generalized Wronskian gives the generalized Wronskian of the mapped polynomials` | `Polynomial.wronskian`, `Polynomial.wronskianBilin`, `Polynomial.wronskian_neg_left`, `Polynomial.wronskianBilin_apply` |
| LeanSearch | `Any commutative ring homomorphism preserves determinants of matrices indexed by arbitrary finite types by mapping every entry` | `RingHom.map_det`, `AlgEquiv.map_det`, `AlgHom.map_det`, `RingEquiv.map_det` |
| Local source (symbol index warming) | `map_det` | `AlgEquiv.map_det`, `AlgHom.map_det`, `Matrix.GeneralLinearGroup.map_det`, `Matrix._root_.AlgEquiv.map_det` |
| Pinned tree `rg` | `theorem (RingHom\.)?map_det\|lemma (RingHom\.)?map_det\|hasseDeriv_map\|map_wronskian\|wronskian_map\|map_genWronskian\|map_hasseDeriv` | LinearAlgebra/Matrix/Determinant/Basic.lean 318 gives determinant transport. Algebra/Polynomial/HasseDeriv.lean 128 is univariate. RingTheory/Extension/Presentation/Core.lean 305 is a Jacobian analogue. |



Loogle confirmed `RingHom.map_det` for `Matrix.det, RingHom.mapMatrix` and `MvPolynomial.pderiv_map` for `MvPolynomial.map, MvPolynomial.pderiv`.

**Phase 5.5** · Explicit rewrite from a mapped determinant to mapped inputs. No redundant arguments. **RESTATE-BEFORE-SHIP** for labels. Leave this direction untagged since `hasseDeriv_map` moves maps outward after unfolding.

## Call sites · Phase 6

No same-file callers.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/GenWronskian.lean:18](../../../Roth/GenWronskian.lean#L18) | Export · `export MvPolynomial (genWronskian map_genWronskian rename_genWronskian kroneckerSubst` |

Searching both trees for mapped Wronskians, `RingHom.map_det` and `hasseDeriv_map` found related entrywise arguments at Separation.lean 358–362 and Theta.lean 481–485, with orders varying by column. The export has no direct caller.

**NOT-COMPOSABLE** · After unfolding, `RingHom.map_det` and `Matrix.map` leave an equality of mapped derivative entries. `MvPolynomial.pderiv_map` only treats first order, and `Polynomial.hasseDeriv_map` only one variable. The local simp theorem at HasseDeriv.lean 169 supplies the missing step.

## Verdict · YES-but-generalise-first

**MODERN-IDIOM · CHEAP** · Despite zero direct uses, this operation lets callers change coefficients without exposing the matrix and extends the finite-label definition. Group with M02.

```lean
theorem MvPolynomial.map_genWronskian {σ ι R S : Type*}
    [Fintype ι] [DecidableEq ι] [CommRing R] [CommRing S]
    (f : R →+* S) (D : ι → σ →₀ ℕ) (φ : ι → MvPolynomial σ R) :
    MvPolynomial.map f (MvPolynomial.genWronskian D φ) =
      MvPolynomial.genWronskian D fun i ↦ MvPolynomial.map f (φ i)
```

Run `$mathlib-quality-for-codex:generalise MvPolynomial.map_genWronskian` before submission.

### How the two entrywise uses differ

The following test compiled in namespace `MvPolynomial` after importing the Wronskian module. In the second example the order depends on both indices, as in [Theta](../../../Roth/Theta.lean#L481-L485).

```lean
variable {σ ι R S : Type*} [Fintype ι] [DecidableEq ι] [CommRing R] [CommRing S]

theorem map_det_hasseDeriv (f : R →+* S)
    (D : ι → ι → σ →₀ ℕ) (P : ι → ι → MvPolynomial σ R) :
    map f (Matrix.of fun i j ↦ hasseDeriv (D i j) (P i j)).det =
      (Matrix.of fun i j ↦ hasseDeriv (D i j) (map f (P i j))).det := by
  simp [RingHom.map_det, Matrix.map]

example {l : ℕ} (f : R →+* S) (D : Fin l → σ →₀ ℕ) (φ : Fin l → MvPolynomial σ R) :
    map f (genWronskian D φ) = genWronskian D fun ν ↦ map f (φ ν) :=
  map_det_hasseDeriv f (fun i _ ↦ D i) (fun _ j ↦ φ j)

example {τ : Type*} {l : ℕ} (f : R →+* S) (D : Fin l → τ →₀ ℕ)
    (P : MvPolynomial (Option τ) R) :
    map f (Matrix.of fun i j : Fin l ↦ hasseDeriv
      ((D i).mapDomain some + Finsupp.single none (j : ℕ)) P).det =
      (Matrix.of fun i j : Fin l ↦ hasseDeriv
        ((D i).mapDomain some + Finsupp.single none (j : ℕ)) (map f P)).det :=
  map_det_hasseDeriv f (fun i j ↦ (D i).mapDomain some + Finsupp.single none (j : ℕ)) (fun _ _ ↦ P)
```
